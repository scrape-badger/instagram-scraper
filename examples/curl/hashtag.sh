#!/usr/bin/env bash
# Get hashtag info with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/hashtag.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/get-hashtag

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/hashtags/travel" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
