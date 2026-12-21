#!/bin/bash

#prompt user for all nine inputs one at a time
read -p "Enter department code: " new_dept_code
read -p "Enter department name: " new_dept_name
read -p "Enter course number: " new_course_num
read -p "Enter course name: " new_course_name
read -p "Enter course meeting days (MWF or TR): " new_course_sched
read -p "Enter course start date (MM/DD/YYYY): " new_course_start
read -p "Enter course end date (MM/DD/YYYY): " new_course_end
read -p "Enter course credit hours: " new_course_hours
read -p "Enter course enrollment: " new_course_size

#search for specifiec course
filename="data/${new_dept_code^^}${new_course_num}.crs"

#if course not found print error message
if [ ! -f "$filename" ]; then
    echo "ERROR: course not found"
    exit 1
fi

#retrieving original values from exisiting file
{
read orig_dept_code orig_dept_name 
read orig_course_name
read orig_course_sched orig_course_start orig_course_end
read orig_course_hours
read orig_course_size
} < "$filename"

#update values, if user input is blank keep original value
#department code and name
if [ -z "$new_dept_code" ]; then 
    new_dept_code="$orig_dept_code"; 
        else
            new_dept_code="${new_dept_code^^}"
fi

if [ -z "$new_dept__name" ]; then new_dept_name="$orig_dept_name"; fi

#course number and name
if [ -z "$new_course_num" ]; then new_course_num="$orig_course_num"; fi
if [ -z "$new_course_name" ]; then new_course_name="$orig_course_name"; fi

#course schedule and dates
if [ -z "$new_course_sched" ]; then 
    new_course_sched="$orig_course_sched"
        else
            new_course_sche="${new_course_sched^^}"
fi

if [ -z "$new_course_start" ]; then new_course_start="$orig_course_start"; fi
if [ -z "$new_course_end" ]; then new_course_end="$orig_course_end"; fi

#hours and enrollment
if [ -z "$new_course_hours" ]; then new_course_hours="$orig_course_hours"; fi
if [ -z "$new_course_size" ]; then new_course_size="$orig_course_size"; fi
    
#update or keep original values back to the file
{
    echo "$new_dept_code $new_dept_name"
    echo "$new_course_name"
    echo "$new_course_sched $new_course_start $new_course_end"
    echo "$new_course_hours"
    echo "$new_course_size"
} > "$filename"

#update data/queries.log
echo "$(date) UPDATED: ${new_dept_code^^} $new_course_num $new_course_name" >> data/queries.log

#success message to stdout
echo "Course ${new_course_num} was successfully updated." 
