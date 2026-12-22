#!/usr/bin/env bash
set -euo pipefail

input="$(dirname "$0")/wallet-input.txt"
output=$("$@" < "$input")
printf '%s\n' "$output"
grep -Fq 'Баланс: 1650.00' <<< "$output"
