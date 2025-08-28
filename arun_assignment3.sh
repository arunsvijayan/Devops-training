#!/bin/bash
# Created by Arun S Vijayan
FOLDER=daily_reports
if [ -d $FOLDER ];
then
        echo "$FOLDER exist"
else
        echo "Creating $FOLDER folder"
        mkdir $FOLDER
fi

cd $FOLDER
echo "Listing the contents in $FOLDER folder"
ls -l

TODAY=$(date +%F)
FILENAME="report_$TODAY.txt"

if [ -f $FILENAME ];
then
        echo "File already exist, hence exiting"
        cd ..
        exit
else
        echo "Creating today's report"
        touch $FILENAME
fi

if [ ! -w $FILENAME ];
then
        echo "Giving write permissions to $FILENAME"
        chmod u+w $FILENAME
fi

echo "Creating today's report in $FILENAME"
echo "Report generated on $TODAY" >> $FILENAME

cd ..
echo "Returned to parent directory"

