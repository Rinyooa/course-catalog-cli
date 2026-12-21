#!/bin/bash

mkdir -p data

while true; do
echo ""
echo "Enter your choice or CTRL-D to Exit" 
echo "C - create a new course record"
echo "R - read an existing course record"
echo "U - update an existing course record"
echo "D - delete an existing course record"
echo "E - update enrolled student count of existing course"
echo "T - show total course count"
if ! read selection; then
    # got EOF
    break
fi
case "$selection" in
    C|c) ./create.bash
        ;;
    R|r) ./read.bash
        ;;
    U|u) ./update.bash
        ;;
    D|d) ./delete.bash
        ;;
    E|e) ./enroll.bash
        ;;
    T|t) ./total.bash
        ;;
    *)
        echo "Error: Invalid Option"
    esac
done
