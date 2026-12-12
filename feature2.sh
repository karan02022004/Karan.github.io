#Feature2:  grade input by karan
#!/bin/bash

# Author: Karan Jain
# Feature 2: Grade Input

grades=()

function enterGrades() {
    read -p "Enter number of subjects: " count

    if [[ ! "$count" =~ ^[1-9][0-9]*$ ]]
    then
        echo "Please enter a valid number of subjects."
        return
    fi

    grades=()

    for ((i=1; i<=count; i++))
    do
        read -p "Enter grade for subject $i: " grade

        while [[ ! "$grade" =~ ^[0-9]{1,3}$ ]] || ((10#$grade > 100))
        do
            echo "Invalid grade."
            read -p "Enter grade again: " grade
        done

        grades+=("$((10#$grade))")
    done

    echo "Entered Grades: ${grades[@]}"
}