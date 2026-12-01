#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# R, G, Y and N are variable names
# = means assigning a value to a variable
# \e means escape character
# [ means start of the ANSI control sequence (after \e)
# m means apply text formatting or color

# 31 means Red color
# 32 means Green color
# 33 means Yellow color
# 0 means reset to default formatting

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

# echo means display a message on the screen
# -e means enable interpretation of escape characters
# $ means getting the value stored in a variable
# $G means apply Green color
# $N means reset the color to normal

echo -e "$G Hello world $N"

# This message is printed in the default terminal color
# Because $N resets the color in the previous command

echo "check this color"


# ==========================================
# HOW TO EXECUTE
# ==========================================

# bash 16-colour.sh


# ==========================================
# EXPECTED OUTPUT
# ==========================================

# Hello world       (Green color)
# check this color  (Default color)
