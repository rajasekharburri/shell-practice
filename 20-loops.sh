#!/bin/bash

USERID=$(id -u) # id -u gets user ID; $() captures command output

R="\e[31m" # Red color - Failure
G="\e[32m" # Green color - Success
Y="\e[33m" # Yellow color - Skipping
N="\e[0m"  # Reset to normal color

LOGS_FOLDER="/var/log/shell-script" # Log directory path

SCRIPT_NAME=$( echo $0 | cut -d "." -f1 ) # $0 = script name; | = pipe; -d = delimiter; -f1 = first field; "." means use dot as the separator

LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME.log" # Combine folder and script name

mkdir -p $LOGS_FOLDER # -p creates directories if required

echo "Script started executed at: $(date)" | tee -a $LOG_FILE # tee -a displays and appends output to log file

# Root user validation
if [ $USERID -ne 0 ]; then # -ne = not equal to; 0 = root user ID
    echo "ERROR:: Please run this script with root privelege"
    exit 1 # Stop script with failure status
fi # End of if condition

# Function declaration
VALIDATE(){ # () declares function; {} contains function commands
    if [ $1 -ne 0 ]; then # $1 = exit status; $2 = package name
        echo -e "Installing $2 ... $R FAILURE $N" | tee -a $LOG_FILE # -e enables color codes
        exit 1 # Stop script if installation fails
    else # Execute when condition is false
        echo -e "Installing $2 ... $G SUCCESS $N" | tee -a $LOG_FILE
    fi
}

# Package installation using for loop
for package in $@ # $@ = all arguments; for = repeat commands
do # Start loop body

    dnf list installed $package &>>$LOG_FILE # Check package; &>> appends output and errors

    if [ $? -ne 0 ]; then # $? = previous command exit status; 0 = success
        dnf install $package -y &>>$LOG_FILE # -y automatically confirms YES
        VALIDATE $? "$package" # Pass exit status and package name to function
    else
        echo -e "$package already installed ... $Y SKIPPING $N"
    fi

done # End of loop


# ==========================================
# HOW TO EXECUTE
# ==========================================
# sudo bash 20-loops.sh mysql nginx python3

# ==========================================
# EXPECTED OUTPUT - FIRST EXECUTION
# ==========================================
# Script started executed at: Tue Dec 1 21:00:00 IST 2026
# Installing mysql ... SUCCESS
# Installing nginx ... SUCCESS
# Installing python3 ... SUCCESS

# ==========================================
# EXPECTED OUTPUT - SECOND EXECUTION
# ==========================================
# Script started executed at: Tue Dec 1 21:05:00 IST 2026
# mysql already installed ... SKIPPING
# nginx already installed ... SKIPPING
# python3 already installed ... SKIPPING
