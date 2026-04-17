#!/bin/sh
head -n 1 ../2_make_csv/hh.csv > hh_sorted.csv
tail -n +2 ../2_make_csv/hh.csv | sort -t ',' -k2,2 -k1,1 >> hh_sorted.csv