"""Get a user's posts with the ScrapeBadger Instagram Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/user-posts.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/user-posts
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

username = "nike"

response = requests.get(
    f"https://scrapebadger.com/v1/instagram/users/{username}/posts",
    headers={"X-API-Key": API_KEY},
    params={
        "amount": 6,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
