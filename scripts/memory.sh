#!/bin/bash

set -euo pipefail

mem_total=0
mem_available=0
swap_total=0
swap_free=0

read_meminfo() {
    local key value

    while read -r key value _; do
        case "$key" in
            MemTotal:)     mem_total=$value ;;
            MemAvailable:) mem_available=$value ;;
            SwapTotal:)    swap_total=$value ;;
            SwapFree:)     swap_free=$value ;;
        esac
    done < /proc/meminfo
}

format_size() {
    local kb=$1

    if (( kb <= 0 )); then
        printf "0B"
    elif (( kb >= 1048576 )); then
        printf "%d.%dG" "$((kb / 1048576))" "$(((kb % 1048576) * 10 / 1048576))"
    elif (( kb >= 1024 )); then
        printf "%dM" "$((kb / 1024))"
    else
        printf "%dK" "$kb"
    fi
}

percent() {
    local used=$1
    local total=$2
    local decimals=$3
    local scale=1
    local i

    # Limite para não estourar a aritmética inteira do bash
    if (( decimals > 10 )); then
        decimals=10
    fi

    for ((i = 0; i < decimals; i++)); do
        scale=$((scale * 10))
    done

    if (( total <= 0 )); then
        if (( decimals == 0 )); then
            printf "0"
        else
            printf "0.%0*d" "$decimals" 0
        fi
        return
    fi

    local scaled=$((used * 100 * scale / total))

    if (( decimals == 0 )); then
        printf "%d" "$scaled"
    else
        printf "%d.%0*d" "$((scaled / scale))" "$decimals" "$((scaled % scale))"
    fi
}

memory() {
    local decimals=$1
    local used=$((mem_total - mem_available))

    printf "%s\t%s\t%s\n" \
        "$(percent "$used" "$mem_total" "$decimals")" \
        "$(format_size "$used")" \
        "$(format_size "$mem_total")"
}

swap() {
    local decimals=$1
    local used=$((swap_total - swap_free))

    printf "%s\t%s\t%s\n" \
        "$(percent "$used" "$swap_total" "$decimals")" \
        "$(format_size "$used")" \
        "$(format_size "$swap_total")"
}

status() {
    local decimals=${1:-1}

    printf "%s\t%s\n" "$(memory "$decimals")" "$(swap "$decimals")"
}

read_meminfo

decimals=${2:-0}

if ! [[ "$decimals" =~ ^[0-9]+$ ]] || (( decimals > 10 )); then
    echo "decimals must be an integer between 0 and 10" >&2
    exit 1
fi

case "${1:-}" in
    memory)
        read -r memory_percent _ _ < <(memory "$decimals")
        printf "%s" "$memory_percent"
        ;;

    swap)
        read -r swap_percent _ _ < <(swap "$decimals")
        printf "%s" "$swap_percent"
        ;;

    status)
        status "$decimals"
        ;;

    *)
        echo "Usage: $0 {memory|swap|status} [decimals]" >&2
        exit 1
        ;;
esac
