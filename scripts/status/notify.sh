#!/bin/sh

# ============================================================
# Dunst Notification Helper
# DWM / Void Linux
# ============================================================

APP_NAME="System"

# Icons
ICON_INFO="dialog-information"
ICON_SUCCESS="dialog-ok"
ICON_WARNING="dialog-warning"
ICON_ERROR="dialog-error"

# Default notification timeout (ms)
TIMEOUT=3000

# Core notification function
_notify() {
    urgency="$1"
    icon="$2"
    title="$3"
    message="$4"
    timeout="${5:-$TIMEOUT}"

    notify-send \
        -a "$APP_NAME" \
        -u "$urgency" \
        -i "$icon" \
        -t "$timeout" \
        -h string:x-dunst-stack-tag:"$title" \
        "$title" \
        "$message" 2>/dev/null
}

# Information
notify_info() {
    _notify low "$ICON_INFO" "${1:-Information}" "${2:-}" "${3:-$TIMEOUT}"
}

# Success
notify_success() {
    _notify normal "$ICON_SUCCESS" "${1:-Success}" "${2:-}" "${3:-$TIMEOUT}"
}

# Warning
notify_warning() {
    _notify normal "$ICON_WARNING" "${1:-Warning}" "${2:-}" "${3:-$TIMEOUT}"
}

# Error
notify_error() {
    _notify critical "$ICON_ERROR" "${1:-Error}" "${2:-}" "${3:-0}"
}
