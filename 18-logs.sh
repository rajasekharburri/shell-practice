#!/bin/bash

# #! means shebang - tells Linux to use the Bash interpreter
# # means comment - Bash does not execute this line

# id means display user identity
# -u means get the user ID
# $( ) means execute a command and capture its output

USERID=$(id -u)

# ==========================================
# COLOR DECLARATION
# ==========================================

# \e means escape character
# 31 means Red - Failure
# 32 means Green - Success
# 33 means Yellow - Warning or Skipping
# 0 means reset to normal color

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

# ==========================================
# ROOT USER VALIDATION
# ==========================================

# -ne means not equal to
# 0 represents the root user ID
# exit 1 means terminate the script with failure

if [ "$USERID" -ne 0 ]; then
    echo "ERROR:: Please run this script with root privileges"
    exit 1
fi

# ==========================================
# LOG FILE CONFIGURATION
# ==========================================

# LOGS_FOLDER stores the location of the log directory

LOGS_FOLDER="/var/log/shell-script"

# $0 means current script name or path
# basename means extract the filename from a path
# $( ) means capture the command output

SCRIPT_NAME=$(basename "$0" .sh)

# $ means get the variable value
# / means directory separator
# .log means log file extension

LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME.log"

# Example:
# /var/log/shell-script/18-logs.log

# mkdir means create a directory
# -p means create parent directories if required
# -p also avoids an error if the directory already exists

mkdir -p "$LOGS_FOLDER"

# date means display the current date and time
# | means pipe - pass output from one command to another
# tee means display output and write it to a file
# -a means append data without deleting existing content

echo "Script execution started at: $(date)" | tee -a "$LOG_FILE"

# ==========================================
# FUNCTION DECLARATION
# ==========================================

# VALIDATE is the function name
# () means function declaration
# { } means function body
# $1 means first argument - exit status
# $2 means second argument - package name

VALIDATE(){

    # 0 means success
    # Non-zero means failure

    if [ "$1" -ne 0 ]; then

        # -e means enable escape character interpretation
        # $R means Red color
        # $N means reset the color
        # tee -a displays and appends output to the log file

        echo -e "Installing $2 ... $R FAILURE $N" | tee -a "$LOG_FILE"

        exit 1

    else

        # $G means Green color

        echo -e "Installing $2 ... $G SUCCESS $N" | tee -a "$LOG_FILE"

    fi
}

# ==========================================
# MYSQL INSTALLATION
# ==========================================

# dnf means package manager
# list installed means check installed packages
# &>> means append both standard output and errors to a file
# $LOG_FILE means destination log file

dnf list installed mysql &>> "$LOG_FILE"

# $? means exit status of the previous command
# -ne means not equal to
# If the package check fails, attempt installation

if [ $? -ne 0 ]; then

    # -y means automatically confirm YES
    # &>> redirects installation output and errors to the log file

    dnf install mysql -y &>> "$LOG_FILE"

    # $? is passed as the first argument
    # MySQL is passed as the second argument

    VALIDATE $? "MySQL"

else

    # $Y means Yellow color
    # Skip installation if the package is already installed

    echo -e "MySQL already exists ... $Y SKIPPING $N" | tee -a "$LOG_FILE"

fi

# ==========================================
# NGINX INSTALLATION
# ==========================================

dnf list installed nginx &>> "$LOG_FILE"

if [ $? -ne 0 ]; then

    dnf install nginx -y &>> "$LOG_FILE"

    VALIDATE $? "Nginx"

else

    echo -e "Nginx already exists ... $Y SKIPPING $N" | tee -a "$LOG_FILE"

fi

# ==========================================
# PYTHON3 INSTALLATION
# ==========================================

dnf list installed python3 &>> "$LOG_FILE"

if [ $? -ne 0 ]; then

    dnf install python3 -y &>> "$LOG_FILE"

    VALIDATE $? "Python3"

else

    echo -e "Python3 already exists ... $Y SKIPPING $N" | tee -a "$LOG_FILE"

fi

# ==========================================
# SCRIPT COMPLETION
# ==========================================

echo "Script execution completed at: $(date)" | tee -a "$LOG_FILE"


# ==========================================
# HOW TO EXECUTE
# ==========================================

# sudo bash 18-logs.sh


# ==========================================
# EXPECTED OUTPUT - FIRST EXECUTION
# ==========================================

# Script execution started at: Tue Dec 1 20:50:00 IST 2026
# Installing MySQL ... SUCCESS
# Installing Nginx ... SUCCESS
# Installing Python3 ... SUCCESS
# Script execution completed at: Tue Dec 1 20:51:00 IST 2026


# ==========================================
# EXPECTED OUTPUT - SECOND EXECUTION
# ==========================================

# Script execution started at: Tue Dec 1 20:55:00 IST 2026
# MySQL already exists ... SKIPPING
# Nginx already exists ... SKIPPING
# Python3 already exists ... SKIPPING
# Script execution completed at: Tue Dec 1 20:55:02 IST 2026
