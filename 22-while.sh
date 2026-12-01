#!/bin/bash

while read -r line # while = loop; read = read input line by line; -r = preserve backslashes; line = variable name
do # Start the loop body

    echo $line # echo = display output; $ = retrieve variable value

done < 16-delete-old-logs.sh # done = end of loop; < = input redirection


# ==========================================
# EXPECTED OUTPUT
# ==========================================

# Displays the contents of 16-delete-old-logs.sh
# line by line until the end of the file.