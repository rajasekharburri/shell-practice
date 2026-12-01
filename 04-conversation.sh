#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# Arguments are values passed to the script during execution
# $1 means first command-line argument
# $2 means second command-line argument
# = means assigning a value to a variable
# $ means getting the value of a variable

person1=$1
person2=$2

# echo means print a message on the screen
# " " means double quotes - allows variable expansion
# :: is used as a separator between name and message

echo "$person1:: Hi $person2, how are you?"

echo "$person2:: Hello $person1, I am fine. How are you?"

echo "$person1:: What are you learning recently?"

echo "$person2:: I am learning Shell Scripting, $person1."

# Here we are not hardcoding the names inside the script.
# We are passing the names dynamically during execution.


# ==========================================
# HOW TO EXECUTE
# ==========================================
# bash 04-conversation.sh JOHN RAHEEM

# $0 = 04-conversation.sh (script name)
# $1 = JOHN   (first argument)
# $2 = RAHEEM (second argument)


# ==========================================
# EXPECTED OUTPUT
# ==========================================
# JOHN:: Hi RAHEEM, how are you?
# RAHEEM:: Hello JOHN, I am fine. How are you?
# JOHN:: What are you learning recently?
# RAHEEM:: I am learning Shell Scripting, JOHN.
