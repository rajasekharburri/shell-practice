#!/bin/bash

START_TIME=$(date +%s)

sleep 5

END_TIME=$(date +%s)

TOTAL_TIME=$(($END_TIME-$START_TIME))

echo "Script excuted in : $TOTAL_TIME Seconds"





