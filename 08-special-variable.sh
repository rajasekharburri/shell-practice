#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# Special variables in Bash

# $ means getting the value of a variable
# @ means all arguments passed to the script
# "$@" treats each argument as a separate value

echo "All arguments passed to the script: $@"

# * means all arguments combined into a single string
# "$*" combines all arguments when used inside double quotes

echo "All arguments passed to the script: $*"

# $0 means the name or invocation path of the current script

echo "Script name: $0"

# PWD means Present Working Directory
# $PWD returns the current working directory

echo "Current directory: $PWD"

# $USER returns the username stored in the USER variable

echo "Who is running this: $USER"

# $HOME returns the home directory of the user

echo "Home directory of user: $HOME"

# PID means Process ID
# $$ returns the process ID of the current shell

echo "PID of this script: $$"

# sleep means pause execution for a specified time
# 50 means 50 seconds
# & means run the command in the background
# The script continues without waiting for 50 seconds

sleep 50 &

# $! returns the PID of the most recently started background process

echo "PID of last command in background: $!"


# ==========================================
# HOW TO EXECUTE
# ==========================================

# bash 09-special-variable.sh Rajasekhar modi pk

# $0 = 09-special-variable.sh
# $1 = Rajasekhar
# $2 = modi
# $3 = pk
# $@ = All arguments separately when quoted
# $* = All arguments combined when quoted


# ==========================================
# EXPECTED OUTPUT (EXAMPLE)
# ==========================================

# All arguments passed to the script: Rajasekhar modi pk
# All arguments passed to the script: Rajasekhar modi pk
# Script name: 09-special-variable.sh
# Current directory: /home/ec2-user/shell-practice
# Who is running this: ec2-user
# Home directory of user: /home/ec2-user
# PID of this script: 2828
# PID of last command in background: 2829
