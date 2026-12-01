"""Get hashtag info with the ScrapeBadger Instagram Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/hashtag.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/get-hashtag
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

tag = "travel"

response = requests.get(
    f"https://scrapebadger.com/v1/instagram/hashtags/{tag}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
