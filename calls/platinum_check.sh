#!/bin/bash

API_KEY=$(cat ~/.config/bb-tracker/.env)

curl -s 'https://bbservers.dev/v2/query' -H 'Accept-Encoding: gzip, deflate, br' -H 'Content-Type: application/json' -H 'Accept: application/json' -H 'Connection: keep-alive' -H 'DNT: 1' -H 'Origin: https://bbservers.dev' -H "apiKey: $API_KEY" --data-binary '{"query":"query{\n    player(account_id:ACCOUNT-ID) {\n    \t\tisPlatinum\n    }\n}"}' --compressed | jq '.' > /tmp/bb-tracker/raw/platinum_check.json

jq -r '.data.player.isPlatinum' /tmp/bb-tracker/raw/platinum_check.json > /tmp/bb-tracker/refined/platinum_status.txt
