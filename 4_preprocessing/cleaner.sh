#!/bin/sh
temp_file=$(mktemp)
tail -n +2 ../3_sort/hh_sorted.csv | cut -d',' -f 3 | while IFS= read -r line
do
if echo $line | grep -q -E "\b(Junior|Middle|Senior)\b"
then 
echo "\"$(echo "$line" | grep -o -E "\b(Junior|Middle|Senior)\b" | paste -sd '/')\""
else
echo "\"-\""
fi
done > $temp_file

temp_col12=$(mktemp)
temp_col45=$(mktemp)
ready_file=$(mktemp)

tail -n +2 ../3_sort/hh_sorted.csv | cut -d',' -f 1,2 > $temp_col12
tail -n +2 ../3_sort/hh_sorted.csv | cut -d',' -f 4,5 > $temp_col45

paste -d ',' $temp_col12 $temp_file $temp_col45 > $ready_file

head -n 1 ../3_sort/hh_sorted.csv > hh_positions.csv
cat $ready_file >> hh_positions.csv

rm -f $temp_file $temp_col12 $temp_col45 $ready_file