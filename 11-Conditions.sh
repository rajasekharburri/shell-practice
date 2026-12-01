#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# $1 means first command-line argument
# = means assigning a value to a variable
# NUMBER stores the value passed during script execution

NUMBER=$1

# if means check the first condition
# [ ] means test a condition
# $NUMBER means retrieve the value stored in NUMBER
# -lt means less than
# ; means command separator
# then means execute the command if the condition is true

if [ "$NUMBER" -lt 10 ]; then

    echo "Given number $NUMBER is less than 10"

# elif means else if - check another condition
# -eq means equal to
# This condition is checked only if the first condition is false

elif [ "$NUMBER" -eq 10 ]; then

    echo "Given number $NUMBER is equal to 10"

# else means execute this block if all previous conditions are false

else

    echo "Given number $NUMBER is greater than 10"

# fi means end of the if condition

fi


# ==========================================
# HOW TO EXECUTE AND EXPECTED OUTPUT
# ==========================================

# bash 11-Conditions.sh 5
# Given number 5 is less than 10

# bash 11-Conditions.sh 10
# Given number 10 is equal to 10

# bash 11-Conditions.sh 55
# Given number 55 is greater than 10
