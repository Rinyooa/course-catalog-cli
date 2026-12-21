#!/bin/bash

#read user input for course to delete
read -p "Enter a course department code and number:" dept_code course_num

filename="data/${dept_code^^}${course_num}.crs"

#check if course file exist, print error message if not
if [ ! -f "$filename" ]; then
    echo "ERROR: course not found"
    exit 1
fi

#read course name to log in entry

{
    read file_dept_code file_dept_name
    read file_course_name
 } < "$filename"

#delete the course file
rm "$filename"

#update data/queries.log
echo "$(date) DELETED: ${dept_code^^} $course_num $file_course_name" >> data/queries.log

#print success message into stdout
echo "$course_num was successfully deleted."
