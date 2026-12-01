#!/usr/bin/env bash
# Get comments on a post with the ScrapeBadger Instagram Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/comments.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/media-comments

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/instagram/media/Dbqyg11kVWo/comments" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'amount=5'
