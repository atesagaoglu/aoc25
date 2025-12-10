#!/usr/bin/env bash
sum=0
in=$(cat input | tr "," "\n")

for line in $in; do
    IFS=- read -r range_start range_end <<< "$line"
    for ((s=$range_start; s<=range_end; ++s)); do
        l="${#s}"
        half=$((l/2))
        pre="${s:0:half}"
        rest="${s:half}"
        if [[ $pre = $rest ]]; then
            sum=$((sum+s))
        fi
    done
done

echo $sum
