# This script is used to automatically back up old application log files into a ZIP file and delete the original files after creating the backup. It helps reduce disk space consumption and maintain log retention on Linux servers.


#!/bin/bash

R="\e[31m" # Red color - Failure
G="\e[32m" # Green color - Success
Y="\e[33m" # Yellow color - Warning
N="\e[0m"  # Reset to normal color

SOURCE_DIR=$1 # $1 = first argument - source directory
DEST_DIR=$2   # $2 = second argument - backup destination directory
DAYS=${3:-14} # if user is not providing number of days, we are taking 14 as default

LOGS_FOLDER="/home/ec2-user/shellscript-logs" # Directory to store execution logs

LOG_FILE=$(echo $0 | awk -F "/" '{print $NF}' | cut -d "." -f1 ) # Extract script name without path and extension

TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S) # Generate current date and time

LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP.log" # Generate log filename with timestamp

USAGE(){ # Function to display correct script usage
    #echo -e "$R USAGE:: $N sh 18-backup.sh <SOURCE_DIR> <DEST_DIR> <DAYS(Optional)>"
    echo -e "$R USAGE:: $N backup <SOURCE_DIR> <DEST_DIR> <DAYS(Optional)>"
    exit 1 # Terminate script with failure
}

mkdir -p /home/ec2-user/shellscript-logs # -p creates directories if required

if [ $# -lt 2 ] # $# = total arguments; -lt = less than
then
    USAGE # Call USAGE function if fewer than 2 arguments are provided
fi

if [ ! -d "$SOURCE_DIR" ] # ! = NOT; -d = check whether directory exists
then
    echo -e "$SOURCE_DIR Does not exist...Please check"
    exit 1
fi

if [ ! -d "$DEST_DIR" ] # Check whether destination directory does not exist
then
    echo -e "$DEST_DIR Does not exist...Please check"
    exit 1
fi

echo "Script started executing at: $TIMESTAMP" &>>$LOG_FILE_NAME # &>> appends output and errors

FILES=$(find $SOURCE_DIR -name "*.log" -mtime +$DAYS) # Find old log files based on modification time

if [ -n "$FILES" ] # true if there are files to zip
then
    echo "Files are: $FILES" # Display matching files

    ZIP_FILE="$DEST_DIR/app-logs-$TIMESTAMP.zip" # Generate backup ZIP filename

    find $SOURCE_DIR -name "*.log" -mtime +$DAYS | zip -@ "$ZIP_FILE" # | = pipe; zip -@ reads filenames from standard input

    if [ -f "$ZIP_FILE" ] # -f checks whether a regular file exists
    then
        echo -e "Successfully created zip file for files older than $DAYS"

        while read -r filepath # here filepath is the variable name, you can give any name
        do
            echo "Deleting file: $filepath" &>>$LOG_FILE_NAME # Record deletion attempt in log file

            rm -rf $filepath # rm = remove; -r = recursive; -f = force

            echo "Deleted file: $filepath"

        done <<< $FILES # <<< = here-string; passes filenames to while loop

    else
        echo -e "$R Error:: $N Failed to create ZIP file "
        exit 1
    fi

else
    echo "No files found older than $DAYS"
fi


# ==========================================
# HOW TO EXECUTE
# ==========================================

# bash 18-backup.sh /home/ec2-user/app-logs /home/ec2-user/backup 14

# $1 = /home/ec2-user/app-logs
# $2 = /home/ec2-user/backup
# $3 = 14

# ==========================================
# EXPECTED OUTPUT - SUCCESS (EXAMPLE)
# ==========================================

# Files are: /home/ec2-user/app-logs/app1.log
# /home/ec2-user/app-logs/app2.log

# Successfully created zip file for files older than 14

# Deleted file: /home/ec2-user/app-logs/app1.log
# Deleted file: /home/ec2-user/app-logs/app2.log

# ==========================================
# EXPECTED OUTPUT - NO OLD FILES
# ==========================================

# No files found older than 14

# ==========================================
# EXPECTED OUTPUT - MISSING ARGUMENTS
# ==========================================

# USAGE:: backup <SOURCE_DIR> <DEST_DIR> <DAYS(Optional)>

# ==========================================
# EXPECTED OUTPUT - BACKUP FAILURE
# ==========================================

# Error:: Failed to create ZIP file