#!/bin/bash

API_KEY=$(cat ~/.config/bb-tracker/.env)

curl -s 'https://bbservers.dev/v2/query' -H 'Accept-Encoding: gzip, deflate, br' -H 'Content-Type: application/json' -H 'Accept: application/json' -H 'Connection: keep-alive' -H 'DNT: 1' -H 'Origin: https://bbservers.dev' -H "apiKey: $API_KEY" --data-binary '{"query":"query PLAYER{\ntimetrial(record_type:PLAYER,account_id:ACCOUNT-ID,map_id:MAP-ID){\nrecord\n}\n}"}' --compressed | jq '.' > /tmp/bb-tracker/raw/pb/MAP-ID.json

jq -r '.data.timetrial[].record' /tmp/bb-tracker/raw/pb/MAP-ID.json > /tmp/bb-tracker/refined/pb/MAP-ID.txt

if [[ ! -z $(cat /tmp/bb-tracker/refined/pb/MAP-ID.txt) ]] ; then
jq -r '.data.timetrial[].record' /tmp/bb-tracker/raw/pb/MAP-ID.json >> ~/.config/bb-tracker/pb.txt
else
echo >> ~/.config/bb-tracker/pb.txt
fi
