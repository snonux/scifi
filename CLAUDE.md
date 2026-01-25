# Claude Instructions

This is a static sci-fi book showcase website. All assets (covers, summaries) are stored locally for offline use.

## Quick Reference

- **Book data**: `data/books.json` (54 books)
- **Summaries**: `summaries/{id}.md` (one file per book, easy to edit)
- **Covers**: `images/covers/{id}.jpg`
- **Adding books**: See `AGENTS.md` for detailed instructions

## Key Points

- Summaries are markdown files in `summaries/` - edit directly, then run `node build.js`
- Always search by title+author first when looking for covers (not just ISBN)
- German books (Brandhorst, Reimer) often need alternative ISBN lookups
- Verify covers are real images (>10KB, JPEG format, not placeholders)
- After any changes, run `node build.js` to regenerate the site
