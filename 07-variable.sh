#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# date is a Linux command that displays the current date and time
# $( ) means command substitution
# $(date) executes the date command and captures its output
# = means assigning a value to a variable
# DATE is a variable used to store the command output

DATE=$(date)

# echo means print a message on the screen
# $ means getting the value stored in a variable
# $DATE retrieves the stored date and time
# " " means double quotes - allows variable expansion

echo "Timestamp executed: $DATE"


# ==========================================
# EXPECTED OUTPUT (EXAMPLE)
# ==========================================
# Timestamp executed: Tue Dec 1 19:45:00 IST 2026
