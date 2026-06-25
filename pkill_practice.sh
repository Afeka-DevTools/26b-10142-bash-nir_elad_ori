#!/usr/bin/env bash



echo "$1 , $2 , $3 , $4"
eval 'pkill $1 && $2 && $3 && $4'
