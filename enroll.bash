#!/bin/bash

#user input before checking if file exist
read -p "Enter a course department code and number:" dept_code course_num
read -p "Enter an enrollment change amount:" change_amount

#create filename using case modification for dept code
filename="data/${dept_code^^}${course_num}.crs"

#check if course exist
if [ ! -f "$filename" ]; then
    echo "ERROR: course not found"
    exit 1
fi

#read all 5 lines from file stream then input redirection
{
    read file_dept file_dept_name 
    read file_course_name
    read file_sched file_start file_end
    read file_hours
    read file_size
} < "$filename"

#calculate new enrollment
new_size=$((file_size + change_amount))

#write updated calues back out to the file

{
    echo "$file_dept $file_dept_name"
    echo "$file_course_name"
    echo "${file_sched^^} $file_start $file_end"
    echo "$file_hours"
    echo "$new_size"
    } > "$filename"

#log the chance
echo "$(date) ENROLLMENT: ${dept_code^^} $course_num $file_course_name changed by $change_amt" >> data/queries.log
