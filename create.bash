#!/bin/bash

#read all inputs one at a time fromt the terminal
read -p "Department Code: " dept_code
read -p "Department name: " dept_name
read -p "Course number: " course_num
read -p "Course name: " course_name
read -p "Course schedule: " course_sched
read -p "Course start date: " course_start
read -p "Course end date: " course_end
read -p "Course credit hours: " course_hours
read -p "Initial course enrollment: " course_size

#make the filename using uppercase conversion for department code
filename="data/${dept_code^^}${course_num}.crs"

#check if course already exists
if [ -e "$filename" ]; then
    echo "ERROR: course already exists"
    exit 1
fi

#creating new file in the data folder using 5-line format
{
echo "$dept_code $dept_name"
echo "$course_name"
echo "${course_sched^^} $course_start $course_end"
echo "$course_hours"
echo "$course_size"
} > "$filename"

#update data/queries.log
echo "$(date) CREATED: ${dept_code^^} $course_num $course_name" >> data/queries.log
