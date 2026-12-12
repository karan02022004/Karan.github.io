#!/bin/bash

# Author: Anh Kiet Trinh
#Feature 1: Student Classification

function calculateClassification() {
    if test "${#grades[@]}" -eq 0 ; then
    echo "No grades entered."
    return 1
    fi

local total=0
local grade

for grade in "${grades[@]}"; do
total=$((total + grade))
done

finalAverage=$((total / ${#grades[@]}))

if test "$finalAverage" -ge 80; then
letter="A"

elif test "$finalAverage" -ge 70; then
letter="B"

elif test "$finalAverage" -ge 60; then
letter="C"

elif test "$finalAverage" -ge 50; then
letter="D"

else
letter="F"
fi


if test "$finalAverage" -ge 50; then
result="Pass"

else
result="Fail"
fi

return 0
}

function displayClassification() {
calculateClassification || return 1

echo "Letter Grade: $letter"
echo "Result: $result"
}