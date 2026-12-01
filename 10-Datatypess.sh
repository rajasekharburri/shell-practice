#!/bin/bash

#!/bin/bash

# # means comment - Bash ignores this line
# = means assigning a value

NUMBER1=100
NUMBER2=200
NAME="DEVOPS"

# $ means getting the variable value
# $(( )) means mathematical calculation
# + means addition

SUM=$(($NUMBER1 + $NUMBER2))

# echo means print on the screen
# ${SUM} means get the value of SUM

echo "SUM is: ${SUM}"
echo "Name is: ${NAME}"

# ( ) means array declaration in this context
# " " groups each name as a single value

LEADERS=("modi" "putin" "trudo card" "trump")

# $ means get the value
# @ means all array elements separately

echo "All leaders: ${LEADERS[@]}"

# [0] means first element
echo "First leader: ${LEADERS[0]}"

# [1] means second element
echo "Second leader: ${LEADERS[1]}"

# [2] means third element
echo "Third leader: ${LEADERS[2]}"

# [3] means fourth element
echo "Fourth leader: ${LEADERS[3]}"

# * means combine all elements into one string
echo "All leaders: ${LEADERS[*]}"

# # inside ${} means count in this context
echo "Total leaders: ${#LEADERS[@]}"

# ! means get array indexes in this context
echo "Array indexes: ${!LEADERS[@]}"



SUM is: 300
Name is: DEVOPS
All leaders: modi putin trudo card trump
First leader: modi
Second leader: putin
Third leader: trudo card
Fourth leader: trump
All leaders: modi putin trudo card trump
Total leaders: 4
Array indexes: 0 1 2 3
