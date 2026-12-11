#!/bin/bash

# Check if URL is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <application-url>"
    exit 1
fi

URL="$1"

echo "================================"
echo "    APPLICATION HEALTH CHECK"
echo "================================"

echo "Date: $(date)"
echo "Application URL: $URL"

# Check HTTP status code
HTTP_CODE=$(curl -L -s -o /dev/null \
    --connect-timeout 5 \
    --max-time 10 \
    -w "%{http_code}" "$URL")

CURL_STATUS=$?

echo "HTTP Status Code: $HTTP_CODE"

# Check application status
if [ "$CURL_STATUS" -eq 0 ] &&
   [[ "$HTTP_CODE" == 2[0-9][0-9] ]]; then
    echo "STATUS: Application is UP"
    exit 0
else
    echo "STATUS: Application is DOWN"
    exit 1
fi