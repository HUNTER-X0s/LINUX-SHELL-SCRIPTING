# What is my shell type

echo $0


# First Basic Script

#!/bin/bash
echo "Hello World"


# Basic script

cat basic.sh
#!/bin/bash
echo "Hello World"
ls -l  basic.sh //// chmod +x basic.sh
./basic.sh


# COMMENTS

cat comments_demo.sh
#!/bin/bash
#Example of single line comment
<<comment-multi
your Text
your food
comment-multi
./comments_demo.sh


# what are variables ?

cat varname.sh
#!/bin/bash
name="anurag"
age=19
host=$(hostname)
echo "Name is $name and age is $age"
echo "hostname is $host"
./varname.sh


# CONSTANT VARIABLE

cat var_readonly.sh
#!/bin/bash
readonly country="INDIA"
echo "I love $country"
country="US"
./var_readonly.sh


# Taking Input from the User

cat user_input.sh
#!/bin/bash
echo "What is your name/"
read name
read -p "What is your age" age
echo "Name is $name and age is $age"
./user_input.sh


# IF-ELSE

cat if-else.sh
#!/bin/bash
read -p "Enter your age: " age
if [ $age -eq 18 ]
then
        echo "You are eligible to vote"
else
        echo "sorry you are not eligible to vote"
fi
./if-else.sh


# ELIF

cat elif.sh
#!/bin/bash
read -p "Enter your Country: " country
if [ $country="INDIA" ]
then
        echo "You are INDIAN"
elif [ $country="NEPAL" ]
then
        echo "You are from NEPAL"
else
        echo "You are from earth"
fi
./elif.sh


# SWITCH

cat switch_demo.sh
#!/bin/bash
echo "Hey Choose an option"
echo "a = To see the current date"
echo "b = list all the files in current dir"
read choice
case $choice in 
        a)date;;
        b)ls;;
        *)echo "Not a valid input"
esac
./switch_demo.sh


# FOR LOOP

cat for_demo.sh
#!/bin/bash
for i in 1 2 3 4 5
do
        echo "Number is $i"
done
echo
echo "Second way to write for loop"
for j in Raju Sam baburao
do 
        echo "Name is $j"
done
echo
echo "Third way to write for loop"
for p in {1..20}
do
        echo "Number is $p"
done
./for_demo.sh


# ITERATE VALUES FROM FILE..

cat iterate_from_file.sh
#!/bin/bash
items="/home/paul/tutorials/scripts/file.txt"
for item in $(cat $items)
do
        echo $item
done
./iterate_from_file.sh


# WHILE LOOP

cat while_demo.sh
#!/bin/bash
count=0
num=10
while [ $count -le $num ]
do
        echo "Numbers are $count"
        let count++
done
./while_demo.sh


# UNTIL LOOP

cat until_demo.sh
#!/bin/bash
a=10
until [ $a -eq 1 ] 
do
    echo $a 
    a=`expr $a - 1`
done
./until_demo.sh


# INFINITE LOOP

cat infinite_loop.sh
#!/bin/bash
while true
do 
    echo "Hi"
    sleep 2s
done
./infinite_loop.sh


# BREAK_CONTINUE

cat break-cont_demo.sh
#!/bin/bash
for i in 1 2 3 4 5
do
        echo "Number is $i"
        continue
        echo "Remaining steps"
done
echo
while true
do 
    echo "breaking while loop now"
    break
done
./break-cont_demo.sh


# HOW TO USE EXPRESSIONS

cat expression_demo.sh
#!/bin/bash
a=10
# if we want to perform some math on the variable 'a'
let a++
let a=a+10
echo $a
./expression_demo.sh


# PRINT NAME ON THE SCRIPT

cat script_name.sh
#!/bin/bash
echo "The name of the script is: ${0}"
./script_name.sh


# FUNCTIONS

cat function_demo.sh
#!/bin/bash
function myfun {
        echo "Hi, this is myfun"
}
myfun1() {
        echo "Hello, this is myfun1"
}
myfun
myfun1
./function_demo.sh


# HOW TO USE ARGUMENTS IN FUNCTIONS

cat function_args.sh
#!/bin/bash
addition() {
        local num1=$1
        local num2=$2
        let sum=$num1+$num2
echo "Sum of $num1 and $num2 is $sum"
}
addition 12 13
./function_args.sh


# ARGUMENTS IN SCRIPT

cat args_demo.sh
#!/bin/bash
echo "kndly provide 2 arguments"
echo
echo "No. of arguments passed - $#"
echo "All the arguments are - $@"
echo
echo "first argument is $1"
echo "second argument is $2"
./args_demo.sh Raju Sham


# BASH VARIABLES

echo $RANDOM

echo $RANDOM

echo $UID


# DEBUGGING SCRIPTS

cat while_demo_x.sh
#!/bin/bash
set -x
count=0
num=10
while [ $count -le $num ]
do
        echo "Numbers are $count"
        let count++
done