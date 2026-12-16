#!/bin/bash

API_KEY=$(cat ~/.config/bb-tracker/.env)

fetch_username () {
curl -s 'https://bbservers.dev/v2/query' -H 'Accept-Encoding: gzip, deflate, br' -H 'Content-Type: application/json' -H 'Accept: application/json' -H 'Connection: keep-alive' -H 'DNT: 1' -H 'Origin: https://bbservers.dev' -H "apiKey: $API_KEY" --data-binary '{"query":"query{\nplayerName(account_id:ACCOUNT-ID){\nname\n}\n}"}' --compressed | jq '.' > /tmp/bb-tracker/raw/at/player/ACCOUNT-ID.json

jq -r '.data.playerName.name' /tmp/bb-tracker/raw/at/player/ACCOUNT-ID.json >> /tmp/bb-tracker/refined/at/player/all-unique.txt
}
fetch_username
