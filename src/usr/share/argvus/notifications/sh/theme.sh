#!/usr/bin/env bash

# Shared Dunst theme application used by the notification backend and the
# appearance theme switcher. The colours come from the theme build; the
# existing dunstrc remains the source of all unrelated Dunst behaviour, and
# only theme-owned color keys are updated here.

argvus_notifications_theme_value() {
  local file="$1"
  local name="$2"
  local fallback="$3"
  local value

  if [ -f "$file" ]; then
    value="$(sed -n "s|^${name}[[:space:]]*=[[:space:]]*\"\{0,1\}\([^\" ]*\)\"\{0,1\}.*|\1|p" "$file" | head -n1)"
    [ -n "$value" ] && {
      printf '%s\n' "$value"
      return 0
    }
  fi

  printf '%s\n' "$fallback"
}

argvus_notifications_set_dunst_value() {
  local file="$1"
  local section="$2"
  local key="$3"
  local value="$4"
  local temporary="${file}.theme.$$"

  awk -v section="[$section]" -v key="$key" -v value="    $key = \"$value\"" '
    /^\[/ { in_section = ($0 == section) }
    in_section && $0 ~ "^[[:space:]]*" key "[[:space:]]*=" {
      print value
      next
    }
    { print }
  ' "$file" >"$temporary" && mv -- "$temporary" "$file"
}

# The notification colours of the theme build (`argvus theme`), printed only
# when the build behind `generated/theme/current` was rendered for theme $1.
argvus_notifications_build_theme_file() {
  local config_home="${ARGVUS_CONFIG_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}}"
  local build="${ARGVUS_DATA_HOME:-$config_home/argvus/data}/generated/theme/current"
  local built_theme="" is_float="" line
  [ -r "$build/build.toml" ] || return 1
  # Read with shell builtins: this runs on every login before Dunst starts.
  # The first `theme = "<id>"` line names the build; `variant = "spaced"` adds
  # the Spaced suffix, as `argvus theme` names its builds.
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      'theme = "'*'"')
        if [ -z "$built_theme" ]; then
          built_theme="${line#theme = \"}"
          built_theme="${built_theme%\"}"
        fi
        ;;
      'variant = "spaced"'|'variant = "float"') is_float=1 ;;
    esac
  done <"$build/build.toml"
  if [ -n "$is_float" ]; then
    built_theme="${built_theme}-spaced"
  fi
  local requested_theme="$1"
  case "$requested_theme" in *-float) requested_theme="${requested_theme%-float}-spaced" ;; esac
  [ -n "$built_theme" ] && [ "$built_theme" = "$requested_theme" ] && [ -f "$build/notifications/dunstrc.theme" ] || return 1
  printf '%s\n' "$build/notifications/dunstrc.theme"
}

argvus_notifications_apply_theme() {
  local theme="$1"
  local dunstrc="${2:-${ARGVUS_CONFIG_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}}/argvus/data/dunst/dunstrc}"
  local system_config="${ARGVUS_SYSTEM_CONFIG:-/usr/share/argvus}"
  local theme_file
  local highlight frame critical_frame alpha low_bg low_fg normal_bg normal_fg critical_bg critical_fg app_bg app_fg

  # The theme build has the notification colours of the theme and its accent.
  theme_file="$(argvus_notifications_build_theme_file "$theme")" || return 1

  if [ ! -f "$dunstrc" ]; then
    mkdir -p "${dunstrc%/*}"
    cp -- "$system_config/notifications/config/dunstrc" "$dunstrc"
  fi

  local -A theme_values=()
  argvus_notifications_read_theme_values "$theme_file" theme_values

  # An empty or missing key falls back, as the per-key lookup did.
  highlight="${theme_values[highlight]:-#3590bd}"
  frame="${theme_values[frame_color]:-$highlight}"
  # A build made before this key existed keeps one border color.
  critical_frame="${theme_values[critical_frame_color]:-$frame}"
  low_bg="${theme_values[low_background]:-#101010}"
  low_fg="${theme_values[low_foreground]:-#aaaaaa}"
  normal_bg="${theme_values[normal_background]:-$low_bg}"
  normal_fg="${theme_values[normal_foreground]:-$low_fg}"
  critical_bg="${theme_values[critical_background]:-$normal_bg}"
  critical_fg="${theme_values[critical_foreground]:-$normal_fg}"
  app_bg="${theme_values[app_background]:-$normal_bg}"
  app_fg="${theme_values[app_foreground]:-$normal_fg}"

  alpha="$(argvus_notifications_background_alpha "$dunstrc")"
  low_bg="$(argvus_notifications_translucent "$low_bg" "$alpha")"
  normal_bg="$(argvus_notifications_translucent "$normal_bg" "$alpha")"
  critical_bg="$(argvus_notifications_translucent "$critical_bg" "$alpha")"
  app_bg="$(argvus_notifications_translucent "$app_bg" "$alpha")"

  local tab=$'\t'
  local assignments="global${tab}highlight${tab}${highlight}
global${tab}frame_color${tab}${frame}
urgency_low${tab}background${tab}${low_bg}
urgency_low${tab}foreground${tab}${low_fg}
urgency_low${tab}frame_color${tab}${frame}
urgency_normal${tab}background${tab}${normal_bg}
urgency_normal${tab}foreground${tab}${normal_fg}
urgency_normal${tab}frame_color${tab}${frame}
urgency_critical${tab}background${tab}${critical_bg}
urgency_critical${tab}foreground${tab}${critical_fg}
urgency_critical${tab}frame_color${tab}${critical_frame}
urgency_critical${tab}highlight${tab}${highlight}"
  # hyprshot and gpu-screen-recorder remain in user files from earlier versions.
  for section in argvus-capture hyprshot volume gpu-screen-recorder network spotify discord; do
    assignments+="
${section}${tab}background${tab}${app_bg}
${section}${tab}foreground${tab}${app_fg}
${section}${tab}frame_color${tab}${frame}
${section}${tab}highlight${tab}${highlight}"
  done

  local radius
  radius="$(argvus_notifications_corner_radius)"
  if [ -n "$radius" ]; then
    assignments+="
$(argvus_notifications_corner_assignments "$radius")"
  fi

  argvus_notifications_set_dunst_values "$dunstrc" "$assignments" "$highlight"
}

# Prints the effective window corner radius from the `.borders` state, which
# ARGVUS projects from /layout/window. Nothing is printed when there is no state
# yet; the caller then keeps the current corners.
argvus_notifications_corner_radius() {
  local config_home="${ARGVUS_CONFIG_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}}"
  local key value rounded="" rounding=""
  [ -r "$config_home/argvus/data/.borders" ] || return 0
  while IFS='=' read -r key value || [ -n "$key" ]; do
    case "$key" in
      rounded) rounded="$value" ;;
      rounding) rounding="$value" ;;
    esac
  done <"$config_home/argvus/data/.borders"
  case "$rounded" in
    0) printf '0\n' ;;
    1) [[ "$rounding" =~ ^[0-9]+$ ]] && printf '%s\n' "$rounding" ;;
  esac
  return 0
}

# Prints the dunstrc assignments that give the card and its content radius $1.
argvus_notifications_corner_assignments() {
  local radius="$1"
  local bar_radius="$radius"
  # Half of the 6 px progress bar: a larger radius cannot be drawn.
  [ "$bar_radius" -le 3 ] || bar_radius=3
  printf 'global\tcorner_radius\t%s\n' "$radius"
  printf 'global\ticon_corner_radius\t%s\n' "$radius"
  printf 'global\tprogress_bar_corner_radius\t%s\n' "$bar_radius"
}

# Prints the alpha of the notification backgrounds as two hex digits, from the
# `transparency` percentage of a dunstrc. Dunst itself honors that key only on
# X11. Nothing is printed when the backgrounds are opaque.
argvus_notifications_background_alpha() {
  local line transparency=0
  while IFS= read -r line || [ -n "$line" ]; do
    if [[ "$line" =~ ^[[:space:]]*transparency[[:space:]]*=[[:space:]]*([0-9]{1,3})([^0-9]|$) ]]; then
      transparency="$((10#${BASH_REMATCH[1]}))"
      break
    fi
  done <"$1"
  if [ "$transparency" -gt 0 ] && [ "$transparency" -le 100 ]; then
    printf '%02X\n' "$(((100 - transparency) * 255 / 100))"
  fi
}

# Adds the alpha $2 to an opaque #RRGGBB color; any other color is unchanged.
argvus_notifications_translucent() {
  if [[ "$1" =~ ^#[0-9A-Fa-f]{6}$ ]]; then
    printf '%s%s\n' "$1" "$2"
  else
    printf '%s\n' "$1"
  fi
}

# Reads the keys of a theme build file into the associative array named by $2,
# in one pass and without subprocesses. A key keeps its first value, which is
# what the sed lookup of argvus_notifications_theme_value returns.
argvus_notifications_read_theme_values() {
  local file="$1"
  local -n values="$2"
  local line key
  [ -f "$file" ] || return 0
  while IFS= read -r line || [ -n "$line" ]; do
    if [[ "$line" =~ ^([A-Za-z0-9_]+)[[:space:]]*=[[:space:]]*\"?([^\"\ ]*) ]]; then
      key="${BASH_REMATCH[1]}"
      if [ -z "${values["$key"]+set}" ]; then
        values["$key"]="${BASH_REMATCH[2]}"
      fi
    fi
  done <"$file"
}

# Applies `section<TAB>key<TAB>value` lines to a dunstrc in one awk pass. The
# rule is the one of argvus_notifications_set_dunst_value: inside the exact
# `[section]` header, a `key =` line becomes `    key = "value"` (a number has no
# quotes), and a later assignment of the same key wins. The file is replaced only when the result
# differs, so an unchanged theme leaves dunstrc as it is.
# The optional accent $3 colors the application name of the packaged format. A
# format written by the user does not start with that markup and is kept.
argvus_notifications_set_dunst_values() {
  local file="$1"
  local assignments="$2"
  local accent="${3:-}"
  local temporary="${file}.theme.$$"

  if ! ARGVUS_DUNST_ASSIGNMENTS="$assignments" ARGVUS_DUNST_ACCENT="$accent" awk '
    BEGIN {
      accent = ENVIRON["ARGVUS_DUNST_ACCENT"]
      # \047 is the single quote, which cannot appear in this program.
      name_markup = "^[[:space:]]*format[[:space:]]*=[[:space:]]*\"<span size=\047small\047 foreground=\047#[0-9A-Fa-f]+\047>%a</span>"
      count = split(ENVIRON["ARGVUS_DUNST_ASSIGNMENTS"], lines, "\n")
      for (i = 1; i <= count; i++) {
        if (split(lines[i], field, "\t") == 3) {
          wanted["[" field[1] "]", field[2]] = field[3]
        }
      }
    }
    /^\[/ { section = $0 }
    accent != "" && section == "[global]" && $0 ~ name_markup {
      sub(/#[0-9A-Fa-f]+/, accent)
    }
    match($0, /^[[:space:]]*[^[:space:]=]+[[:space:]]*=/) {
      key = substr($0, RSTART, RLENGTH)
      sub(/^[[:space:]]*/, "", key)
      sub(/[[:space:]]*=$/, "", key)
      if ((section, key) in wanted) {
        value = wanted[section, key]
        print "    " key " = " (value ~ /^[0-9]+$/ ? value : "\"" value "\"")
        next
      }
    }
    { print }
  ' "$file" >"$temporary"; then
    rm -f -- "$temporary"
    return 1
  fi

  if cmp -s -- "$temporary" "$file"; then
    rm -f -- "$temporary"
  else
    mv -- "$temporary" "$file"
  fi
}
