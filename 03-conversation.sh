#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# person1 and person2 are variable names
# = means assigning a value to a variable
# Do not use spaces before or after the = symbol

person1="JOHN"
person2="RAHEEM"

# $ means getting the value stored in a variable
# $person1 returns JOHN
# $person2 returns RAHEEM

# echo means print a message on the screen
# " " means double quotes - allows variable expansion
# :: is used as a separator between name and message

echo "$person1:: Hi $person2, how are you?"

echo "$person2:: Hello $person1, I am fine. How are you?"

echo "$person1:: What are you learning recently?"

echo "$person2:: I am learning Shell Scripting, $person1."

# Advantage of using variables:
# If we change the variable value at the beginning,
# it automatically changes the name wherever the variable is used.
# We do not need to change every echo statement.


# ==========================================
# EXPECTED OUTPUT
# ==========================================
# JOHN:: Hi RAHEEM, how are you?
# RAHEEM:: Hello JOHN, I am fine. How are you?
# JOHN:: What are you learning recently?
# RAHEEM:: I am learning Shell Scripting, JOHN.
