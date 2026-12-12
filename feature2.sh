#!/bin/bash

#Author: Anh Kiet Trinh
#Feature 2: Display the final result

function displayFinalResult() {
    calculateClassification || return 1

    highest=${grades[0]}
    lowest=${grades[0]}

    for grade in "${grades[@]}"; do
    if test "$grade" -gt "$highest"; then
    highest=$grade
    fi

    if test "$grade" -lt "$lowest"; then
    lowest=$grade
    fi

    done

    echo ""
    echo "===== FINAL STUDENT RESULT ====="
    echo "Student Name: $studentName"
    echo "Student ID: $studentId"
    echo "Grades: ${grades[*]}"
    echo "Average Grade: $finalAverage%"
    echo "Highest Grade: $highest%"
    echo "Lowest Grade: $lowest%"
    echo "Letter Grade: $letter"
    echo "Final Result: $result"
    echo "================================"
}