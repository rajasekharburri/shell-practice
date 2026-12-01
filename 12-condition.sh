#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# echo means display a message on the screen

echo "Please enter the number:"

# read means accept input from the user
# NUMBER is a variable used to store the entered number

read NUMBER

# if means check whether a condition is true or false
# [ ] means test a condition
# $ means getting the value of a variable
# $(( )) means mathematical calculation
# % means modulus - returns the remainder after division
# -eq means equal to
# ; means end of the command
# then means execute the following command if condition is true

if [ $(($NUMBER % 2)) -eq 0 ]; then

    # If the remainder is 0, the number is EVEN

    echo "Given Number $NUMBER is EVEN"

# else means execute the following command if condition is false

else

    # If the remainder is not 0, the number is ODD

    echo "Given Number $NUMBER is ODD"

# fi means end of the if condition

fi


# ==========================================
# EXPECTED OUTPUT - EXAMPLE 1
# ==========================================
# Please enter the number:
# 10
# Given Number 10 is EVEN

# ==========================================
# EXPECTED OUTPUT - EXAMPLE 2
# ==========================================
# Please enter the number:
# 15
# Given Number 15 is ODD
