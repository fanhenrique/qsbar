#!/bin/bash

memory() {
    free | awk '/Mem:/ { printf( "%.1f" , $3 / $2 * 100)}'
}

case "${1:-}" in
    memory)
        memory
        ;;

    *)
        echo "Usage: $0 {memory}" >&2
        exit 1
        ;;
esac
