#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# echo means display a message on the screen

echo "Please enter your PIN number"

# read means accept input from the user
# -s means silent mode - hides the input while typing
# pin_number is a variable used to store the entered value

read -s pin_number

# echo without any value prints an empty line

echo

# $ means getting the value stored in a variable
# $pin_number returns the PIN entered by the user

echo "PIN entered is: $pin_number"


# ==========================================
# EXPECTED OUTPUT
# ==========================================
# Please enter your PIN number
# (User enters 1234 - input is not visible)
# PIN entered is: 1234
