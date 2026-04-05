---
name: rss-reader
description: Read RSS/Atom feeds from OPML files. Use when user asks to check blogs, read RSS feeds, get news summaries, fetch articles, browse feeds, or mentions OPML.
metadata:
  openclaw:
    emoji: "📰"
    requires:
      bins: ["python3"]
      python: ["feedparser"]
---

# RSS Reader for OpenClaw

Read RSS/Atom feeds from OPML files. Parse feeds, browse articles, filter by keyword, and summarize content.

## Installation

Install the required Python dependency:

```bash
pip install feedparser
# or
uv pip install feedparser
```

## When to Use This Skill

Use when the user asks for:
- "Check my RSS feeds" / "Read my feeds"
- "What's new on the blogs?" / "Latest blog posts"
- "Show me articles about [topic]" / "News about [keyword]"
- "Fetch RSS from [URL]" / "Import OPML file"
- "List RSS feeds" / "Show all feeds"

## How It Works

The core logic is in `rss_reader.py` in this skill directory. It:
1. Parses OPML files (URL or local path)
2. Fetches RSS/Atom feeds concurrently
3. Filters by keyword or feed name
4. Returns JSON output

## Default Feed Source

If no OPML is specified, uses the HN Popular Blogs 2025 OPML (~92 curated blogs):
`https://gist.githubusercontent.com/emschwartz/e6d2bf860ccc367fe37ff953ba6de66b/raw/hn-popular-blogs-2025.opml`

## Running the Script

```bash
cd /data/Projects/openclaw-rss-reader
python3 skills/rss-reader/rss_reader.py [OPTIONS]
```

### Available Options

| Option | Description | Example |
|--------|-------------|---------|
| `--list-feeds` | List all feeds in the OPML | `--list-feeds` |
| `--limit N` | Max articles to return (default: 20) | `--limit 10` |
| `--keyword TERM` | Filter articles by keyword | `--keyword "rust"` |
| `--feed NAME` | Articles from specific feed (partial match) | `--feed simonwillison.net` |
| `--opml URL_OR_PATH` | Custom OPML source | `--opml ./my-feeds.opml` |

## User Intent Detection

Parse natural language requests and build appropriate command:

### Example Mappings

| User Request | Command |
|--------------|---------|
| "Check my RSS feeds" | `python3 skills/rss-reader/rss_reader.py --limit 10` |
| "Show me articles about Python" | `python3 skills/rss-reader/rss_reader.py --keyword "python" --limit 15` |
| "What's on simonwillison.net?" | `python3 skills/rss-reader/rss_reader.py --feed simonwillison.net --limit 10` |
| "List all feeds" | `python3 skills/rss-reader/rss_reader.py --list-feeds` |
| "Use my-feeds.opml and show latest" | `python3 skills/rss-reader/rss_reader.py --opml my-feeds.opml --limit 20` |
| "Any news about AI lately?" | `python3 skills/rss-reader/rss_reader.py --keyword "AI" --limit 15` |

### Priority of Arguments

1. **Keyword** → If user mentions a topic (Python, AI, rust), add `--keyword "topic"`
2. **Feed name** → If user mentions a specific blog/site, add `--feed "name"`
3. **OPML source** → If user specifies a file/URL, add `--opml "source"`
4. **List mode** → If user asks for feed list, add `--list-feeds`
5. **Limit** → Default to 10-20 unless user specifies a number

## Presenting Results

The script outputs JSON. Parse and format nicely:

### For `--list-feeds`:
```
Found 92 feeds:

1. Simon Willison's Weblog
   https://simonwillison.net/feed/

2. Paul Graham's Essays
   http://www.aaronsw.com/2002/feeds/pgessays.rss

...
```

### For articles:
```
📰 Recent Articles (10 results)

Simon Willison's Weblog
  • Building LLM applications with structured output
    Published: 2026-04-04
    https://simonwillison.net/2026/Apr/4/structured-output/
    Summary: Explains how to use JSON schema for reliable...

Paul Graham's Essays
  • How to Do Great Work
    Published: 2026-04-03
    http://www.paulgraham.com/greatwork.html
    Summary: The way to get a big idea is to become obsessed...

...
```

### If user wants to read more:
- Use `web_fetch` to retrieve the full article
- Summarize key points
- Return link for reference

## Error Handling

- **OPML load fails**: "Failed to load OPML. Check the URL/path and try again."
- **No articles match filter**: "No articles found for [keyword]. Try a different keyword or remove the filter."
- **feedparser not installed**: Install it: `pip install feedparser`
- **All feeds fail**: "Unable to fetch feeds. Check your internet connection or OPML source."

## Tips

- Use `--limit` to control token usage (more articles = more tokens)
- Keyword filtering is case-insensitive
- Feed name matching is partial (e.g., `--feed simon` matches "Simon Willison's Weblog")
- The script handles HTTP errors gracefully — failed feeds are skipped
