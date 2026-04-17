#!/bin/sh
uniq_data=$(mktemp)
tail -n +2 ../4_preprocessing/hh_positions.csv | cut -d ',' -f 3 | sort | uniq -c | sed 's/^ *//'> $uniq_data

count_column=$(mktemp)
cat $uniq_data | cut -d' ' -f 1 > $count_column

name_column=$(mktemp)
cat $uniq_data | cut -d' ' -f 2 > $name_column

ready_table=$(mktemp)
temp_ready_table=$(mktemp)
paste -d ',' $name_column $count_column > $temp_ready_table
cat $temp_ready_table | sort -t ',' -nr -k 2 > $ready_table

echo '"name","count"' > hh_uniq_positions.csv
cat $ready_table >> hh_uniq_positions.csv

rm -f $count_column $name_column $ready_table $uniq_data $temp_ready_table