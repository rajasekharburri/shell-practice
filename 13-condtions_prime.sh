#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# $1 means first command-line argument
# = means assigning a value to a variable
# num stores the number passed during script execution

num=$1

# if means check a condition
# [ ] means test a condition
# -le means less than or equal to
# then means execute the command if the condition is true

if [ "$num" -le 1 ]; then

    echo "Not Prime"

    # exit means terminate the script immediately
    exit

# fi means end of the if condition

fi

# for means repeat a set of commands
# (( )) means arithmetic evaluation
# i=2 means start the loop from number 2
# * means multiplication
# <= means less than or equal to
# i++ means increase the value of i by 1
# do means start the loop body

for (( i=2; i*i<=num; i++ )); do

    # % means modulus - returns the remainder
    # == means compare whether two values are equal
    # If the remainder is 0, the number is divisible by i
    # Therefore, the number is not a prime number

    if (( num % i == 0 )); then

        echo "Not Prime"

        # Stop the script immediately
        exit

    fi

# done means end of the for loop

done

# If no divisor is found, the number is prime

echo "Prime"


# ==========================================
# HOW TO EXECUTE AND EXPECTED OUTPUT
# ==========================================

# bash 13-condtions_prime.sh 7
# Prime

# bash 13-condtions_prime.sh 10
# Not Prime

# bash 13-condtions_prime.sh 1
# Not Prime

# bash 13-condtions_prime.sh 17
# Prime

# bash 13-condtions_prime.sh 25
# Not Prime
