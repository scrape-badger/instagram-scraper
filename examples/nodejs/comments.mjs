// Get comments on a post with the ScrapeBadger Instagram Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/comments.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/instagram/media-comments

const code = 'Dbqyg11kVWo';
const params = new URLSearchParams({
  amount: '5',
});

const response = await fetch(`https://scrapebadger.com/v1/instagram/media/${encodeURIComponent(code)}/comments?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
