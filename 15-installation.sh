#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# id means display user identity
# -u means display user ID
# $( ) means execute a command and capture its output
# = means assigning a value to a variable

USERID=$(id -u)

# if means check a condition
# [ ] means test a condition
# $ means getting the value of a variable
# -ne means not equal to
# 0 represents the root user ID

if [ "$USERID" -ne 0 ]; then

    echo "ERROR:: Please run this script with root privileges"

    # exit 1 means terminate the script with failure status

    exit 1

fi

# ==========================================
# FUNCTION DECLARATION
# ==========================================

# VALIDATE is the function name
# () represents function declaration
# { } contains the commands inside the function
# Functions are used to reuse the same code multiple times

VALIDATE(){

    # $1 means first argument passed to the function
    # $2 means second argument passed to the function
    # $1 contains the command exit status
    # $2 contains the package name
    # -ne means not equal to

    if [ "$1" -ne 0 ]; then

        echo "ERROR:: Installing $2 is FAILURE"

        # Stop the script if installation fails

        exit 1

    else

        echo "Installing $2 is SUCCESS"

    fi
}

# ==========================================
# MYSQL INSTALLATION
# ==========================================

# dnf means package manager
# install means install the package
# -y means automatically confirm YES

dnf install mysql -y

# VALIDATE means calling the function
# $? means exit status of the previous command
# "MySQL" is the second argument passed to the function
# $1 receives the exit status
# $2 receives MySQL

VALIDATE $? "MySQL"

# ==========================================
# NGINX INSTALLATION
# ==========================================

dnf install nginx -y

VALIDATE $? "Nginx"

# ==========================================
# PYTHON INSTALLATION
# ==========================================

dnf install python3 -y

VALIDATE $? "Python3"


# ==========================================
# HOW TO EXECUTE
# ==========================================

# sudo bash 15-functions.sh


# ==========================================
# EXPECTED OUTPUT - SUCCESS
# ==========================================

# Installing MySQL is SUCCESS
# Installing Nginx is SUCCESS
# Installing Python3 is SUCCESS


# ==========================================
# EXPECTED OUTPUT - FAILURE
# ==========================================

# Installing MySQL is SUCCESS
# ERROR:: Installing Nginx is FAILURE

# Python3 installation will not start because
# exit 1 terminates the entire script.
