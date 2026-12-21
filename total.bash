#!/bin/bash
# Counts and displays the toal number of .crs files in the data directory
total=$(ls data/*.crs | wc -l)
echo "Total course records: $total"
