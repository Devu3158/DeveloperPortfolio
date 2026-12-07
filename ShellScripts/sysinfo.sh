#!/bin/bash

# Name: Dev Anand
# Roll Number: 2601730247
# Date: $(date)

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="
echo "Name: Dev Anand"
echo "Roll Number: 2601730247"

echo "Date: $(date)"
echo ""

echo "CPU Information:"
lscpu | grep "Model name" | head -1
lscpu | grep "^CPU(s):"

echo ""
echo "Memory Information:"
free -h | awk 'NR==2 {print "Total Memory: " $2 "\nUsed Memory: " $3}'

echo ""
echo "Top 3 CPU Processes:"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
