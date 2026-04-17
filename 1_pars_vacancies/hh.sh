#!/bin/sh
VACANCY_NAME=$(echo "$1" | sed 's/ /%20/g')
curl -s "https://api.hh.ru/vacancies?text=$VACANCY_NAME&per_page=20" | jq '.' > hh.json