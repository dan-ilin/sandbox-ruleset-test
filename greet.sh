#!/bin/sh
if [ "$#" -eq 0 ]; then
    echo 'usage: greet.sh NAME' >&2
    exit 2
fi
printf 'hello, %s\n' "$1"
