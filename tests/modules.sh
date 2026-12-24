#!/usr/bin/env bash
# tests/modules.sh: `make kernel` and `make manifest` with a stand-in docker, which refuses to build
# one package. A release builds for hours, so what it does with a package that fails is tried here.
set -uo pipefail
cd "$(dirname "$0")/.."

fail=0
# check <description> <want> <got>
check() {
  if [ "$2" = "$3" ]; then echo "ok   $1"
  else printf 'FAIL %s\n     want: %s\n     got:  %s\n' "$1" "$2" "$3"; fail=1; fi
}

work=$(mktemp -d)
trap 'rm -rf "$work" build/images*' EXIT
cat > "$work/docker" <<'STUB'
#!/usr/bin/env bash
echo "$*" >> "$LOG"
[[ -z "$REFUSED" || " $* " != *" --target=$REFUSED "* ]]
STUB
chmod +x "$work/docker"

# build <arch> <refused package>: runs make kernel; prints its exit code.
build() {
  LOG=$work/log-$1 REFUSED=$2 PATH="$work:$PATH" \
    make -s kernel TARGET_ARCH="$1" TAG=test >"$work/out-$1" 2>&1
  echo $?
}
# built <package>: how many times the amd64 build tried it.
built() { grep -c -- "--target=$1 " "$work/log-amd64"; }

check "a refused amneziawg-pkg fails the build" "yes" \
  "$([ "$(build amd64 amneziawg-pkg)" != 0 ] && echo yes || echo no)"
: > "$work/log-amd64"

check "a refused px-fuse-pkg does not" "0" "$(build amd64 px-fuse-pkg)"
check "it is tried three times" "3" "$(built px-fuse-pkg)"
check "the kernel is built once" "1" "$(built kernel)"
check "zfs-pkg is built" "1" "$(built zfs-pkg)"
check "the non-free NVIDIA modules are not" "0" "$(built nonfree-kmod-nvidia-production-pkg)"
check "the refusal is a warning" "1" "$(grep -c '^::warning::px-fuse-pkg' "$work/out-amd64")"

check "the other arch builds" "0" "$(build arm64 "")"
LOG=$work/log-manifest REFUSED="" PATH="$work:$PATH" make -s manifest TAG=test >/dev/null 2>&1
names=$(jq -r '.[]' build/images.json)
check "a package missing on one arch is not published" "0" "$(grep -cx px-fuse-pkg <<<"$names")"
check "the others are" "kernel zfs-pkg" "$(grep -xE 'kernel|zfs-pkg' <<<"$names" | sort | xargs)"
exit $fail
