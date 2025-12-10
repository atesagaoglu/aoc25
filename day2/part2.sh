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
        for ((i=1; i<=half; ++i)); do
            rem=$((l%i))
            if [[ rem -eq 0 ]]; then
                count=$((l/i))
                sub="${s:0:i}"
                newstr=""
                for ((j=0; j<count; ++j)); do
                    newstr+="$sub"
                done

                if [[ $newstr = $s ]]; then
                    sum=$((sum+s))
                    break
                fi
            fi
        done
    done
done

echo $sum
