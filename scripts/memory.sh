#!/bin/bash

memory() {
    free | awk '/Mem:/ { printf( "%.1f" , $3 / $2 * 100)}'
}

swap() {
    free | awk '/Swap:/ { printf "%.1f", ($2 > 0) ? $3 / $2 * 100 : 0 }'
}

case "${1:-}" in
    memory)
        memory
        ;;

    swap)
        swap
        ;;
    *)
        echo "Usage: $0 {memory|swap}" >&2
        exit 1
        ;;
esac
