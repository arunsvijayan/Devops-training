#!/bin/bash
#Created by Arun S Vijayan
read -p "Enter the name of the project folder: " foldername

if [ -d $foldername ];
then
        echo "Folder named $foldername already exist in the current directory"
else
        echo "Creating a new folder named $foldername in the current directory"
        mkdir $foldername
fi

echo "                                                        "
cd $foldername
echo "Contents in $foldername folder"
ls -l
echo "                                                         "

echo "Checking whether the readme.txt file present or not in $foldername"
if [ -f readme.txt ]
then
        echo "readme.txt file already exist in the $foldername folder"
else
        echo "readme.txt file not exist, hence Creating it in the $foldername folder"
        touch readme.txt
fi
chmod +w readme.txt
echo "                                                                "
echo "showing the file permissions of readme.txt file"
ls -l readme.txt | awk '{print $1,$9}'
echo "                                  "
echo "Welcome to readme.txt file in the $foldername" > readme.txt
echo "Contents of the readme.txt file"
cat readme.txt
cd ..

