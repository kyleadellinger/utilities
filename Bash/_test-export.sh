#!/usr/bin/env bash

export WHATKEY=whatvalue
unset _TARGET_ENV

function printusage() {
    cat <<EOF
This script uses switches to set environment variables.

Usage:
    \$script-name -d
    \$script-name -t
    \$script-name -p

    \$script-name -h
EOF
    exit 0
}

while getopts ':dtph' ARG ; do
    case "$ARG" in
        h ) printusage  ;;
        d ) _TARGET_ENV=dev ;;
        t ) _TARGET_ENV=test ;;
        p ) _TARGET_ENV=prod ;;
        * )
            echo "Error: args expected"
            printusage
            ;;
    esac
done

[[ -z "$_TARGET_ENV" ]] && printusage
echo ''
echo "Env: $_TARGET_ENV"
echo 'end script'
