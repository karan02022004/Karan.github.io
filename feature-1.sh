#Feature1: student info input by karan
#!/bin/bash

# Author: Karan Jain
# Feature 1: Student Information Input

studentName=""
studentId=""

function studentInfo() {
    read -p "Enter Student Name: " studentName
    read -p "Enter Student ID: " studentId

    echo "Student Name: $studentName"
    echo "Student ID: $studentId"
}