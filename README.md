# OpenClaw RSS Reader

An OpenClaw skill that reads RSS/Atom feeds from OPML files. Parse feeds, browse articles, filter by keyword, and summarize content — all from within OpenClaw.

## Installation

### 1. Clone this repo

```bash
git clone https://github.com/sediamembantu/openclaw-rss-reader.git
cd openclaw-rss-reader
```

### 2. Install dependencies

```bash
pip install feedparser
# or using uv
uv pip install feedparser
```

### 3. Add to OpenClaw

Run the setup script:

```bash
bash setup.sh
```

This creates a symlink from OpenClaw's skills directory to this project, allowing the skill to be used in OpenClaw.

### 4. Persistence Note

⚠️ **Important:** The symlink created by the setup script does **NOT** persist across container updates or restarts.

After any OpenClaw container update, simply re-run:
```bash
bash /data/Projects/openclaw-rss-reader/setup.sh
```

The source files in `/data/Projects/openclaw-rss-reader/` are safe and persist across updates (mounted on the `/data` volume). Only the symlink needs to be recreated.

Or configure OpenClaw to use a custom skills directory that includes this repo.

## Usage

Once installed, use natural language in OpenClaw:

```
Check my RSS feeds
Show me articles about Python
What's new on simonwillison.net?
List all RSS feeds
Fetch news about AI
```

### Direct script usage

You can also run the script directly:

```bash
cd /data/Projects/openclaw-rss-reader
python3 skills/rss-reader/rss_reader.py --help
```

### Available options

| Option | Description | Example |
|--------|-------------|---------|
| `--list-feeds` | List all feeds in the OPML | `--list-feeds` |
| `--limit N` | Max articles to return (default: 20) | `--limit 10` |
| `--keyword TERM` | Filter articles by keyword | `--keyword "rust"` |
| `--feed NAME` | Articles from specific feed | `--feed simonwillison.net` |
| `--opml URL_OR_PATH` | Custom OPML source | `--opml ./my-feeds.opml` |

## Default Feed Source

By default, the skill reads from the [HN Popular Blogs 2025](https://gist.github.com/emschwartz/e6d2bf860ccc367fe37ff953ba6de66b) OPML — a curated list of ~92 popular blogs from the Hacker News community.

You can override this with any OPML file via the `--opml` flag.

## Features

- **Concurrent fetching**: Fetches multiple feeds in parallel
- **Smart filtering**: Filter by keyword or specific feed
- **OPML support**: Works with any OPML file (URL or local path)
- **Clean output**: JSON output easy to parse and format
- **Error handling**: Gracefully handles failed feeds and network issues

## Example Output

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
```

## Project Structure

```
openclaw-rss-reader/
├── README.md
├── requirements.txt
└── skills/
    └── rss-reader/
        ├── SKILL.md          # OpenClaw skill definition
        └── rss_reader.py     # Core RSS/Atom logic
```

## Requirements

- Python 3.8+
- feedparser (Python library)

## License

MIT

## Credits

Original skill concept adapted from [peterho-codes/claude-rss-reader](https://github.com/peterho-codes/claude-rss-reader), converted for OpenClaw.
