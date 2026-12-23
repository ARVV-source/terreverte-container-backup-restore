#!/usr/bin/env bash
# This is now "cbr restore". The old name still works, with the file cbr next to it.
cbr=$(dirname -- "$(readlink -f -- "$0")")/cbr
if [[ ! -x $cbr ]]; then
    echo "The file cbr is missing: copy it next to ${0##*/}" >&2
    exit 1
fi
exec "$cbr" restore "$@"
