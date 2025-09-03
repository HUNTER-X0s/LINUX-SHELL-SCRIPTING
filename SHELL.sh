# What is linux shell

-> A linux shell provides an environment to the user to excute commands and interact with the kernel


# What is my shell type 

-> You can check using : echo $0    -> BASH


# What is Shell Scripting

-> shell script consist of set of commands to perform a task.

-> All the commands execute sequentially

-> some task like file manipulation,  program execution, user interaction, automation of task can be done


# First Basic Script

 ->#!/bin/bash
echo "Hello World"


# What is SHEBANG

->#!/bin/bash


# Sending output to Terminal

echo "Hello World"


# How to run a script

-> Make sure script has execute permission rwx

=>Run using :-
->./script.sh
->/path/script.sh
->sh script.sh

->ctrl + C to terminate
->ctrl + Z to stop


# cat filename.sh    ->cat = concatenate

-> The command cat filename.sh is used in Unix-like operating systems, such as Linux, to display the content of a file named filename.sh to the standard output, which is typically the terminal.

-> ls -l filename.sh 


# COMMENTS

-> using #
#This is a comment

-> Multi line comment
<<comment
your comment here
comment


# what are variables ?

my_variable="Hello World"
another_variable=123
var_name=value
host=$(hostname)

echo $var_name
echo $my_variable
echo "The value is: $another_variable"

num1=10
num2=5
sum=$((num1 + num2))
echo "The sum is: $sum"


# CONSTANT VARIABLE

-> ONCE YOU DEFINED A VARIABLE AND DONT WANT TO CHANGE IT UNTIL THE END OF THE SCRIPT.

readonly var_name="Hi"


# Taking Input from the User

read <var_name>
read -p "your name" NAME


# IF-ELSE

if [ $age -eq 18 ]
then
        echo "You are eligible to vote"
else
        echo "sorry you are not eligible to vote"
fi


# ELIF

if [ $country="INDIA" ]
then
        echo "You are INDIAN"
elif [ $country="NEPAL" ]
then
        echo "You are from NEPAL"
else
        echo "You are from earth"
fi


# OPERATORS

Equal                        -eq/==  
Greaterthanorequalto         -ge
lessthanorequalto            -le
NotEqual                     -ne/!=
GreaterThan                  -gt
LessThan                     -lt


# CHECK IF FILE / DIR EXIST

if [ -d folder_name ] If Folder exists
if [ ! -d folder_name ] If Folder not exists

if [ -f file_name ] If File exists
if [ ! -f file_name ] If File not exists


# SWITCH

echo "Hey Choose an option"
echo "a = To see the current date"
echo "b = list all the files in current dir"

read choice

case $choice in 
        a)date;;
        b)ls;;
        *)echo "Not a valid input"
esac


# FOR LOOP

for i in 1 2 3 4 5
do
        echo "Number is $i"
done

other ways to write for loop

for j in Raju Sam baburao
for p in {1..20}


# ITERATE VALUES FROM FILE..

items="/home/paul/file.txt"

for item in $(cat $items)
do
        echo $item
done


# WHILE LOOP

count=0
num=10

while [ $count -le $num ]
do
        echo "Numbers are $count"
        let count++
done


# UNTIL LOOP

a=10
until [ $a -eq 1 ] 
do
    echo $a 
    a=`expr $a - 1`
done


# INFINITE LOOP

while true
do 
    echo "Hi"
    sleep 2s
done


# USEFUL CONCEPTS

break - to stop the loop

continue - to stop current iteration of the loop and start next iteration

# HOW TO USE EXPRESSIONS

using let command

Example:

let a++
let a=5*10


# PRINT NAME ON THE SCRIPT

echo "The name of the script is: ${0}"


# WHAT ARE FUNCTIONS

->Block of code that performs some task and run when it is called.

->can be reuse many times in our program which lessen our lines of code.

->we can pass arguments to the method


# HOW TO MAKE FUNCTIONS

function myfun {
    echo "Hi"
}
myfun() {
    echo "Hello"
}
---------------------------
To call the function
myfun


# HOW TO USE ARGUMENTS IN FUNCTIONS?

addition() {
        local num1=$1
        local num2=$2
        let sum=$num1+$num2
echo "Sum of $num1 and $num2 is $sum"
}
----------------------------
myfun 12 13


# ARGUMENTS IN SCRIPT

#myscript.sh arg1 arg2..

How to access these arguments inside our script?

To get no. of arguments : $#
To display all arguments : $@
To use or display a argument : $1 $2 ..


# BASH VARIABLES

RANDOM - A random integer between 0 and 32767 is generated

UID - ser ID of the user logged in


# WHAT IS /DEV/NULL

In case if you dont wanna print the output of a command on terminal or write in a file.

We can redirect the output to /dev/null

Example:
#cd /root &> /dv/null


# USEFUL CONCEPTS

sleep - To create delay between two executions ex: sleep 1s/1m

exit - To stop script at a point

exit status $? - gives you status of previous command if that was successful


# LOG MESSAGES

If you want to maintain the logging for your script, You can use logger in your script.

You can find the logs under
/var/logs/messages

Example: #logger "Hey Buddy"


# DEBUGGING SCRIPTS

If we can enable the debugging of the script using below in the script

set -x