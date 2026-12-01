#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# for means repeat a set of commands
# i is a variable that stores each number during the loop
# in means take values from the given list
# { } means brace expansion in this context
# .. means range between starting and ending values
# {1..20} generates numbers from 1 to 20

for i in {1..20}
do
    # do means start the loop body
    # echo means display output on the screen
    # $ means getting the value of a variable
    # $i returns the current value of i

    echo "$i"

# done means end of the loop

done


# ==========================================
# HOW TO EXECUTE
# ==========================================

# bash 19-Loop.sh


# ==========================================
# EXPECTED OUTPUT
# ==========================================

# 1
# 2
# 3
# 4
# 5
# 6
# 7
# 8
# 9
# 10
# 11
# 12
# 13
# 14
# 15
# 16
# 17
# 18
# 19
# 20
