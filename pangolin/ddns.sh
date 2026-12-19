#!/bin/bash

# --- Configuration ---
DOMAIN="domain.duckdns.org"
API_URL="http://x.x.x.x:3003/v1/resource/XX/rule/XX"
TOKEN="xxx"  # <--- Replace with your actual Bearer token

# 1. Fetch the IP address
# dig +short returns the IP, tail -n 1 ensures we grab the last one
ip=$(dig +short "$DOMAIN" A | tail -n 1)

# 2. Validation: Check if we actually got an IP
if [ -z "$ip" ]; then
    echo "Error: Could not retrieve IP for $DOMAIN"
    exit 1
fi

echo "Detected IP: $ip"

# 3. Construct the JSON payload
# Using a "Heredoc" (cat <<EOF) is the best way to keep JSON readable
# while still allowing the shell to swap out the $ip variable.
json_payload=$(cat <<EOF
{
  "action": "ACCEPT",
  "match": "IP",
  "value": "$ip",
  "priority": 1,
  "enabled": true
}
EOF
)

# 4. Execute the curl command
curl -X POST "$API_URL" \
     -H "accept: application/json" \
     -H "Authorization: Bearer $TOKEN" \
     -H "Content-Type: application/json" \
     -d "$json_payload"

echo "Update command sent."
