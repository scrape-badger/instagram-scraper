#!/usr/bin/env bash
# Get a profile with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/profile.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/get-user

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/users/nasa" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
