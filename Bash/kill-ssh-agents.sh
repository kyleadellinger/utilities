#!/usr/bin/env bash

for a in $(pgrep ssh-agent)
do
    kill -9 "$a"
done
