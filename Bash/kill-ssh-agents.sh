#!/usr/bin/env bash

counter=0

for a in $(pgrep ssh-agent)
do
    kill -9 "$a"
    ((counter=counter+1))
done
echo "Total killed: $counter"
