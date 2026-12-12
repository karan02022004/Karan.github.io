#!/bin/bash

# Project: Student Grade Calculator

cd "$(dirname "$0")" || exit 1

source feature-1.sh
source feature2.sh
source kiet-feature1.sh
source kiet-feature2.sh

studentInfo
enterGrades
displayFinalResult
