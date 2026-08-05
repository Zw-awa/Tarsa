#!/usr/bin/env sh

set -u

required_commands='git make qemu-system-aarch64 aarch64-linux-gnu-gcc cpio gzip'
missing=0

for command_name in $required_commands; do
    if command -v "$command_name" >/dev/null 2>&1; then
        printf 'ok   %s -> %s\n' "$command_name" "$(command -v "$command_name")"
    else
        printf 'miss %s\n' "$command_name" >&2
        missing=1
    fi
done

if [ "$missing" -ne 0 ]; then
    printf '\nEnvironment is missing required commands.\n' >&2
    exit 1
fi

printf '\nEnvironment is ready for the first QEMU build.\n'
