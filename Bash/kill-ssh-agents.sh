#!/usr/bin/env bash

counter=0

if [ -n "$1" ] && [ "$1" == '-l' ] || [ "$1" == 'list' ] || [ "$1" == '--list' ]; then
    for a in $(pgrep ssh-agent)
    do
        ((counter=counter+1))
    done
    echo "ssh-agents: $counter"
else
    for a in $(pgrep ssh-agent)
    do
        kill -9 "$a"
        ((counter=counter+1))
    done
    echo "Total killed: $counter"
fi

