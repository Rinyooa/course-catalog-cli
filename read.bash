#!/bin/bash

#prompt user for input tokens
read -p  "Enter a department code and course number: " dept_code course_num

#build filename with uppercase department code 
filename="data/${dept_code^^}${course_num}.crs"

#check if file exists and can be read
if [ ! -r "$filename" ];then
    echo "ERROR: course not found"
    exit 1
fi

#read the five lines sequentially from file
{
    read dept_code dept_name
    read course_name
    read course_sched course_start course_end
    read course_hours
    read course_size
    } < "$filename"

#print out using the required format
echo "Course department: ${dept_code^^} $dept_name"
echo "Course number: $course_num"
echo "Course name: $course_name "
echo "Scheduled days: ${course_sched^^}"
echo "Course start: $course_start"
echo "Course end: $course_end"
echo "Course hours: $course_hours"
echo "Enrolled Students: $course_size"
