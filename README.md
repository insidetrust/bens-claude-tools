# bens-claude-tools

A small collection of tools and configuration for [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

## Status line

[`statusline.sh`](statusline.sh) is a custom Claude Code status line. It reads
the session JSON Claude Code pipes to it on stdin and prints a compact one-line
status:

```
Claude Opus 4.8 │ master │ ▓▓▓░░░░░░░ 34% │ $1.27
```

From left to right:

- **Model** — the active model's display name (cyan)
- **Branch** — the current git branch
- **Context bar** — a 10-segment bar of context-window usage, coloured
  green below 40%, yellow from 40%, red from 60%
- **Cost** — the session's running cost in USD

### Requirements

- [`jq`](https://stedolan.github.io/jq/) (used to parse the input JSON)
- `git` (for the branch segment)
- A terminal with ANSI colour support

### Install

1. Copy the script into your Claude Code config directory and make it executable:

   ```bash
   cp statusline.sh ~/.claude/statusline.sh
   chmod +x ~/.claude/statusline.sh
   ```

2. Add the following `statusLine` section to `~/.claude/settings.json`:

   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "~/.claude/statusline.sh"
     }
   }
   ```

   If `settings.json` already has other keys, just merge the `statusLine` key
   in alongside them. A minimal complete example is provided in
   [`settings.example.json`](settings.example.json).

3. Restart Claude Code (or start a new session) — the status line appears at the
   bottom of the prompt.

### Customising

The script is plain bash. Tweak the colour thresholds, the bar width (currently
10 segments), or the fields shown by editing `statusline.sh`. Claude Code
re-runs it on each render, so changes take effect on the next update.

## License

Released under the [MIT License](LICENSE).
