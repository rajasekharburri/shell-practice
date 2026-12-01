#!/bin/bash

USERID=$(id -u) # id -u gets user ID; $() captures command output

R="\e[31m" # Red color - Failure
G="\e[32m" # Green color - Success
Y="\e[33m" # Yellow color - Warning
N="\e[0m"  # Reset to normal color

SOURCE_DIR="/home/ec2-user/app-logs" # Directory containing old application logs

LOGS_FOLDER="/var/log/shellscript-logs" # Directory to store script execution logs

LOG_FILE=$(echo $0 | cut -d "." -f1 ) # $0 = script name; | = pipe; -d = separator; -f1 = first field

TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S) # Generate date and time in a specific format

LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP.log" # Combine directory, script name and timestamp

VALIDATE(){ # Function to validate command success or failure

    if [ $1 -ne 0 ] # $1 = exit status; -ne = not equal to; 0 = success
    then
        echo -e "$2 ... $R FAILURE $N" # $2 = operation name; -e enables colors
        exit 1 # Terminate script with failure
    else
        echo -e "$2 ... $G SUCCESS $N" # Display success in green color
    fi # End of if condition
}

CHECK_ROOT(){ # Function to check root user permissions

    if [ $USERID -ne 0 ] # Root user ID is 0
    then
        echo "ERROR:: You must have sudo access to execute this script"
        exit 1 #other than 0
    fi
}

echo "Script started executing at: $TIMESTAMP" &>>$LOG_FILE_NAME # &>> appends output and errors to log file

FILES_TO_DELETE=$(find $SOURCE_DIR -name "*.log" -mtime +14) # Find .log entries modified at least 15 days ago

echo "Files to be deleted: $FILES_TO_DELETE" # Display the identified files

while read -r filepath # here filepath is the variable name, you can give any name
do
    echo "Deleting file: $filepath" &>>$LOG_FILE_NAME # Record deletion attempt in log file

    rm -rf $filepath # rm = remove; -r = recursive; -f = force deletion

    echo "Deleted file: $filepath" # Display the deletion message

done <<< $FILES_TO_DELETE # <<< means here-string; passes variable content as input to the while loop


# ==========================================
# EXPECTED OUTPUT (EXAMPLE)
# ==========================================

# Files to be deleted: /home/ec2-user/app-logs/app1.log
# /home/ec2-user/app-logs/app2.log
# /home/ec2-user/app-logs/app3.log

# Deleted file: /home/ec2-user/app-logs/app1.log
# Deleted file: /home/ec2-user/app-logs/app2.log
# Deleted file: /home/ec2-user/app-logs/app3.log