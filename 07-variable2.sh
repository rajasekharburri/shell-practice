#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# date means display the current date and time
# + means specify the date output format
# %s means time in seconds since January 1, 1970 (Unix Epoch)
# $( ) means execute a command and capture its output
# = means assigning a value to a variable

# Store the script starting time in seconds

START_TIME=$(date +%s)

# sleep means pause the script execution
# 5 means wait for 5 seconds

sleep 5

# Store the script ending time in seconds

END_TIME=$(date +%s)

# $ means getting the value of a variable
# $(( )) means mathematical calculation
# - means subtraction
# TOTAL_TIME stores the difference between end and start time

TOTAL_TIME=$(($END_TIME - $START_TIME))

# echo means print a message on the screen
# $TOTAL_TIME retrieves the total execution time

echo "Script executed in: $TOTAL_TIME seconds"


# ==========================================
# EXPECTED OUTPUT
# ==========================================
# Script executed in: 5 seconds




