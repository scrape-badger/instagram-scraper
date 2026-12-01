#!/usr/bin/env bash
# Get a user's reels with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user-reels.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/users/nasa/reels" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'amount=6'
