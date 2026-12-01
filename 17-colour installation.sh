#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# id means display user identity
# -u means get the user ID
# $( ) means execute a command and capture its output
# = means assigning a value to a variable

USERID=$(id -u)

# ==========================================
# COLOR DECLARATION
# ==========================================

# \e means escape character
# 31 means Red color - Failure
# 32 means Green color - Success
# 33 means Yellow color - Warning or Skipping
# 0 means reset to default color
# m means apply text formatting

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

# ==========================================
# ROOT USER VALIDATION
# ==========================================

# if means check a condition
# [ ] means test a condition
# $ means getting the variable value
# -ne means not equal to
# 0 represents the root user ID

if [ "$USERID" -ne 0 ]; then

    echo "ERROR:: Please run this script with root privileges"

    # exit 1 means terminate the script with failure status

    exit 1

# fi means end of the if condition

fi

# ==========================================
# FUNCTION DECLARATION
# ==========================================

# VALIDATE is the function name
# () means function declaration in this context
# { } contains the commands inside the function
# $1 means first argument - installation exit status
# $2 means second argument - package name

VALIDATE(){

    # Check whether the installation failed
    # 0 means success
    # Non-zero means failure

    if [ "$1" -ne 0 ]; then

        # -e means enable escape character interpretation
        # $R means Red color
        # $N means reset to normal color

        echo -e "Installing $2 ... $R FAILURE $N"

        exit 1

    else

        # $G means Green color

        echo -e "Installing $2 ... $G SUCCESS $N"

    fi
}

# ==========================================
# MYSQL INSTALLATION
# ==========================================

# dnf means package manager
# list installed means check installed packages
# mysql is the package name

dnf list installed mysql

# $? means exit status of the previous command
# -ne means not equal to
# If the package check returns a non-zero status,
# attempt to install the package

if [ $? -ne 0 ]; then

    # install means install the package
    # -y means automatically confirm YES

    dnf install mysql -y

    # Call the VALIDATE function
    # $? is passed as the first argument
    # MySQL is passed as the second argument

    VALIDATE $? "MySQL"

else

    # $Y means Yellow color
    # Skip installation if MySQL is already installed

    echo -e "MySQL already exists ... $Y SKIPPING $N"

fi

# ==========================================
# NGINX INSTALLATION
# ==========================================

# Check whether Nginx is already installed

dnf list installed nginx

if [ $? -ne 0 ]; then

    dnf install nginx -y

    VALIDATE $? "Nginx"

else

    echo -e "Nginx already exists ... $Y SKIPPING $N"

fi

# ==========================================
# PYTHON3 INSTALLATION
# ==========================================

# Check whether Python3 is already installed

dnf list installed python3

if [ $? -ne 0 ]; then

    dnf install python3 -y

    VALIDATE $? "Python3"

else

    echo -e "Python3 already exists ... $Y SKIPPING $N"

fi


# ==========================================
# HOW TO EXECUTE
# ==========================================

# sudo bash "17-colour installation.sh"


# ==========================================
# EXPECTED OUTPUT - FIRST EXECUTION
# ==========================================

# Installing MySQL ... SUCCESS
# Installing Nginx ... SUCCESS
# Installing Python3 ... SUCCESS


# ==========================================
# EXPECTED OUTPUT - SECOND EXECUTION
# ==========================================

# MySQL already exists ... SKIPPING
# Nginx already exists ... SKIPPING
# Python3 already exists ... SKIPPING


# ==========================================
# EXPECTED OUTPUT - INSTALLATION FAILURE
# ==========================================

# Installing MySQL ... SUCCESS
# Installing Nginx ... FAILURE

# Python3 installation will not start
# because exit 1 terminates the script.
