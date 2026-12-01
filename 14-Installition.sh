#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# id is a Linux command used to display user identity
# -u means display the user ID
# $( ) means execute a command and capture its output
# = means assigning a value to a variable
# Root user ID is always 0

USERID=$(id -u)

# if means check a condition
# [ ] means test a condition
# $ means getting the value of a variable
# -ne means not equal to
# then means execute the commands if the condition is true

if [ "$USERID" -ne 0 ]; then

    echo "ERROR:: Please run this script with root privileges"

    # exit means terminate the script
    # exit 1 means terminate the script with failure status

    exit 1

# fi means end of the if condition

fi

# dnf is a package manager used in RHEL-based Linux systems
# install means install the specified package
# mysql is the package name
# -y means automatically answer YES during installation

dnf install mysql -y

# $? means exit status of the previously executed command
# 0 means command executed successfully
# Non-zero means command failed
# -ne means not equal to

if [ $? -ne 0 ]; then

    echo "ERROR:: Installing MySQL is FAILURE"

    # Stop the script with failure status

    exit 1

# else means execute this block if the condition is false

else

    echo "Installing MySQL is SUCCESS"

fi


# ==========================================
# HOW TO EXECUTE
# ==========================================

# Without root privileges
# bash 14-Installition.sh

# With root privileges
# sudo bash 14-Installition.sh


# ==========================================
# EXPECTED OUTPUT - WITHOUT ROOT
# ==========================================

# ERROR:: Please run this script with root privileges


# ==========================================
# EXPECTED OUTPUT - INSTALLATION SUCCESS
# ==========================================

# Installing MySQL is SUCCESS


# ==========================================
# EXPECTED OUTPUT - INSTALLATION FAILURE
# ==========================================

# ERROR:: Installing MySQL is FAILURE
