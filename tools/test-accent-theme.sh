#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT

config_home="$tmp/config"
mkdir -p "$config_home/argvus/data"
printf '%s\n' argvus-dark >"$config_home/argvus/data/.active-theme"

export ARGVUS_CONFIG_HOME="$config_home"
export ARGVUS_SYSTEM_CONFIG="$root/src/usr/share/argvus"
source "$root/src/usr/share/argvus/notifications/sh/theme.sh"

# The theme build of the active theme carries its colours and the accent.
build="$config_home/argvus/data/generated/theme/builds/argvus-dark-sticky-test"
mkdir -p "$build/notifications"
ln -s builds/argvus-dark-sticky-test "$config_home/argvus/data/generated/theme/current"
printf 'theme = "argvus-dark"\nvariant = "sticky"\n' >"$build/build.toml"
cat >"$build/notifications/dunstrc.theme" <<'THEME'
highlight = "#51B2B6"
frame_color = "#333333"
critical_frame_color = "#E06C75"
low_background = "#101010"
low_foreground = "#AAAAAA"
normal_background = "#123456"
normal_foreground = "#EEEEEE"
THEME

dunstrc="$config_home/argvus/data/dunst/dunstrc"
argvus_notifications_apply_theme argvus-dark "$dunstrc"
grep -Fq 'highlight = "#51B2B6"' "$dunstrc"
grep -Fq 'frame_color = "#333333"' "$dunstrc"
grep -Fq 'frame_color = "#E06C75"' "$dunstrc"
# The packaged 10% transparency becomes the alpha of the backgrounds.
grep -Fq 'background = "#123456E5"' "$dunstrc"
# The application name follows the accent; the unnamed sender has no name line.
grep -Fq "format = \"<span size='small' foreground='#51B2B6'>%a</span>" "$dunstrc"
grep -Fxq '    format = "<b>%s</b>\n%b"' "$dunstrc"

# The same theme again changes nothing, so the file is not replaced: the login
# restore must not rewrite dunstrc on every start.
inode_before="$(stat -c %i "$dunstrc")"
argvus_notifications_apply_theme argvus-dark "$dunstrc"
if [ "$(stat -c %i "$dunstrc")" != "$inode_before" ]; then
  printf 'an unchanged theme replaced dunstrc\n' >&2
  exit 1
fi

# Opaque notifications have no alpha, and a custom format is never recolored.
custom="$tmp/custom-dunstrc"
custom_format="    format = \"<span foreground='#ABCDEF'>%s</span>\""
awk -v custom="$custom_format" '
  /^\[/ { section = $0 }
  section == "[global]" && /^    format = / { print custom; next }
  /^    transparency = / { print "    transparency = 0"; next }
  { print }
' "$dunstrc" >"$custom"
argvus_notifications_apply_theme argvus-dark "$custom"
grep -Fq 'background = "#123456"' "$custom"
grep -Fxq "$custom_format" "$custom"

# A build without the critical border uses the common one.
sed -i '/^critical_frame_color/d' "$build/notifications/dunstrc.theme"
argvus_notifications_apply_theme argvus-dark "$custom"
if grep -Fq '#E06C75' "$custom"; then
  printf 'a missing critical border did not fall back to the frame color\n' >&2
  exit 1
fi

# The corners follow the window corners of the layout mode.
assert_corners() {
  for setting in "corner_radius = $1" "icon_corner_radius = $1" "progress_bar_corner_radius = $2"; do
    grep -Fxq "    $setting" "$dunstrc" || {
      printf 'expected %s\n' "$setting" >&2
      exit 1
    }
  done
}
borders="$config_home/argvus/data/.borders"
assert_corners 0 0
printf 'rounded=1\nrounding=8\nthickness=1\n' >"$borders"
argvus_notifications_apply_theme argvus-dark "$dunstrc"
assert_corners 8 3
printf 'rounded=0\nrounding=8\n' >"$borders"
argvus_notifications_apply_theme argvus-dark "$dunstrc"
assert_corners 0 0

# The command writes the file, and reloads a running Dunst only on a change.
mkdir -p "$tmp/bin"
printf '#!/bin/sh\nexit 0\n' >"$tmp/bin/pgrep"
cat >"$tmp/bin/dunstctl" <<'EOF'
#!/bin/sh
case "$1" in
  is-paused) printf 'false\n' ;;
  reload) printf 'reload\n' >>"${RELOAD_LOG:?}" ;;
esac
EOF
chmod 755 "$tmp/bin/pgrep" "$tmp/bin/dunstctl"
corners() {
  ARGVUS_NOTIFICATIONS_HELPER="$root/src/usr/share/argvus/notifications/sh/theme.sh" \
    PATH="$tmp/bin:$PATH" RELOAD_LOG="$tmp/reloads" XDG_STATE_HOME="$tmp/state" \
    bash "$root/src/usr/bin/argvus-notifications" corners "$1" >/dev/null 2>&1
}
corners 4
assert_corners 4 3
corners 4
test "$(wc -l <"$tmp/reloads")" -eq 1
if corners wide; then
  printf 'an invalid corner radius was accepted\n' >&2
  exit 1
fi

# A build of another theme is never used, and the dunstrc is left as it is.
cp -- "$dunstrc" "$tmp/before"
if argvus_notifications_apply_theme argvus-light "$dunstrc"; then
  printf 'a theme build of argvus-dark was used for argvus-light\n' >&2
  exit 1
fi
cmp -s "$dunstrc" "$tmp/before"

printf 'Dunst theme build test passed\n'
