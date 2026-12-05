#!/bin/bash

API_KEY=$(cat ~/.config/bb-tracker/.env)

curl -s 'https://bbservers.dev/v2/query' -H 'Accept-Encoding: gzip, deflate, br' -H 'Content-Type: application/json' -H 'Accept: application/json' -H 'Connection: keep-alive' -H 'DNT: 1' -H 'Origin: https://bbservers.dev' -H "apiKey: $API_KEY" --data-binary '{"query":"query{\n    playerName(account_id:ACCOUNT-ID) {\n        name\n    }\n}"}' --compressed | jq '.' > /tmp/bb-tracker/raw/login.json

jq -r '.data.playerName.name' /tmp/bb-tracker/raw/login.json > ~/.config/bb-tracker/username.txt

if grep -w -q "null" "~/.config/bb-tracker/username.txt"; then
echo " " > ~/.config/bb-tracker/username.txt
fi
