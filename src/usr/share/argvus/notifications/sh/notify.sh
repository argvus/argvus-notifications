# shellcheck shell=sh
# shellcheck disable=SC1091
. /usr/share/argvus/lib/i18n.sh

# -- Notification abstraction (notify-send wrapper) ---------------------------

# notify_send SUMMARY BODY [ICON]
notify_send() {
  summary="$1"
  body="$2"
  icon="${3:-dialog-information}"
  notify-send -a ARGVUS -i "${icon}" "${summary}" "${body}"
}

# notify_error SUMMARY BODY [ICON]
notify_error() {
  notify_send "$(argvus_tr notifications error_title): $1" "$2" "${3:-dialog-error}"
}
