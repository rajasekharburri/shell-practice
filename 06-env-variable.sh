#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# echo means print a message on the screen
# $ means getting the value of a variable
# COURSE is an environment variable
# $COURSE retrieves the value stored in the COURSE variable
# " " means double quotes - allows variable expansion

echo "Course name is: $COURSE"

# Here we are not declaring the COURSE variable inside the script.
# We are passing the variable from outside the script.


# ==========================================
# HOW TO EXECUTE
# ==========================================

# export COURSE="DEVOPS"
# bash 06-env-variable.sh

# export makes the variable available to child processes.
# bash executes the shell script.


# ==========================================
# EXPECTED OUTPUT
# ==========================================
# Course name is: DEVOPS
