#!/bin/bash
# Created by Arun S Vijayan
if [ -d employees ];
then
        echo "employees folder already exist in the current directory"
else
        echo "Creating employees folder"
        mkdir employees
fi

cd employees
echo "Listing files in the folder"
ls -l
echo "                                  "

if [ -f employee_list.txt ]
then
        echo "employee_list file exist"
else
        echo "Creating employee_list file"
        touch employee_list.txt
        echo "NAME | ID | DEPARTMENT" > employee_list.txt
fi
chmod u+w employee_list.txt
echo "Write permissiond granted to employee_list file"


echo "Enter employee details:"
read -p "Name: " NAME
read -p "ID: " ID
read -p "Department: " DEPT
echo "$NAME | $ID | $DEPT" >> employee_list.txt
echo "Employee record added."


cd ~
echo "Returned to home directory."

