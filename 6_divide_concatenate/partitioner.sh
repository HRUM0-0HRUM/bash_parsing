#!/bin/sh
header=$(mktemp)
head -n 1 ../4_preprocessing/hh_positions.csv > $header

file_without_header=$(mktemp)
tail -n +2 ../4_preprocessing/hh_positions.csv > $file_without_header

first_string=$(mktemp)
head -n 1 $file_without_header > $first_string

file_without_first_strings=$(mktemp)
tail -n +2 $file_without_header > $file_without_first_strings

prev_date=$(cat $first_string | cut -d',' -f 2 | sed 's/"//g' | awk -F 'T' '{print $1}')
cat $header > ${prev_date}.csv
cat $first_string >> ${prev_date}.csv

while IFS= read -r line
do
current_date=$(echo $line | cut -d',' -f 2 | sed 's/"//g' | awk -F 'T' '{print $1}')
if [ "$prev_date" != "$current_date" ]
then
cat $header > ${current_date}.csv
fi
echo $line >> ${current_date}.csv
prev_date=$current_date
done < $file_without_first_strings

rm -rf $file_without_header $file_without_first_strings $header $first_string