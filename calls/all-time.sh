#!/bin/bash

API_KEY=$(cat ~/.config/bb-tracker/.env)

mkdir /tmp/bb-tracker/raw/at/ 2> /dev/null
mkdir /tmp/bb-tracker/raw/at/player/ 2> /dev/null
mkdir /tmp/bb-tracker/refined/at/ 2> /dev/null
mkdir /tmp/bb-tracker/refined/at/record/ 2> /dev/null
mkdir /tmp/bb-tracker/refined/at/player/ 2> /dev/null
> /tmp/bb-tracker/raw/at/player/all.txt

fetch_all_time () {
curl -s 'https://bbservers.dev/v2/query' -H 'Accept-Encoding: gzip, deflate, br' -H 'Content-Type: application/json' -H 'Accept: application/json' -H 'Connection: keep-alive' -H 'DNT: 1' -H 'Origin: https://bbservers.dev' -H "apiKey: $API_KEY" --data-binary '{"query":"query {\ntimetrial(record_type:ALLTIME,map_id:MAP-ID){\nplayerID\nrecord\n}\n}"}' --compressed | jq '.' > /tmp/bb-tracker/raw/at/MAP-ID.json

jq -r '.data.timetrial[].record' /tmp/bb-tracker/raw/at/MAP-ID.json | head -n 10 > /tmp/bb-tracker/refined/at/record/MAP-ID.txt
jq -r '.data.timetrial[].playerID' /tmp/bb-tracker/raw/at/MAP-ID.json | head -n 10 > /tmp/bb-tracker/refined/at/player/MAP-ID.txt
jq -r '.data.timetrial[].playerID' /tmp/bb-tracker/raw/at/MAP-ID.json | head -n 10 >> /tmp/bb-tracker/raw/at/player/all.txt
}
fetch_all_time
