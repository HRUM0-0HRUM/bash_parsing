#!/bin/sh
header=$(mktemp)
head -n 1 ../4_preprocessing/hh_positions.csv > $header

temp_file=$(mktemp)

for file in $(ls -tr *.csv)
do
tail -n +2 $file >> $temp_file
done

cat $header $temp_file > concatenated.csv
rm -rf $header $temp_file