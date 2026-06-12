# bens-claude-tools

A small collection of tools and configuration for [Claude Code](https://docs.anthropic.com/en/docs/claude-code) and the terminal.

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

## tmux 2×2 grid

A lightweight way to run **four terminals side by side in one window** — handy
for driving several Claude Code sessions / agents at once (e.g. one coding, one
reviewing, one tailing logs, one free for ad-hoc commands) and watching them all
without tab-switching.

Two pieces work together:

### `grid.sh` — create or reattach a 2×2 session

[`grid.sh`](grid.sh) starts a [tmux](https://github.com/tmux/tmux) session named
`grid` laid out as an even 2×2 tiled grid, and drops you in the top-left pane:

```
┌──────────┬──────────┐
│  pane 1  │  pane 3  │
├──────────┼──────────┤
│  pane 2  │  pane 4  │
└──────────┴──────────┘
```

Run it again and it simply **reattaches** to the existing session instead of
creating a new one, so your panes (and whatever is running in them) survive
disconnects and terminal restarts:

```bash
./grid.sh
```

### `tmux.conf` — the configuration that makes it pleasant

[`tmux.conf`](tmux.conf) installs to `~/.tmux.conf`. It is short and does the
following:

| Setting | What it does |
|---------|--------------|
| `mouse on` | Click to focus a pane, drag borders to resize, scroll to read back |
| `history-limit 50000` | Deep scrollback so long agent output isn't lost |
| `base-index 1` / `pane-base-index 1` | Windows and panes count from **1**, matching the keyboard number row (also what `grid.sh` relies on when it targets pane `.1`) |
| `default-terminal "tmux-256color"` + `terminal-overrides … :Tc` | Full 256-colour and **truecolor (24-bit)**, so Claude Code's colours render correctly |
| `bind Up/Down/Left/Right select-pane` | Move between panes with **prefix + arrow key** |
| `bind g select-layout tiled` | **prefix + g** re-tiles the panes back into an even grid after resizing |

> The tmux **prefix** is the default `Ctrl-b`. So "prefix + arrow" means press
> `Ctrl-b`, release, then an arrow key; "prefix + g" is `Ctrl-b` then `g`.

### Install & use

1. Install tmux if needed (`sudo apt install tmux` on Debian/Ubuntu).
2. Put the config in place:

   ```bash
   cp tmux.conf ~/.tmux.conf
   ```

   If you already have a `~/.tmux.conf`, merge these lines in rather than
   overwriting. Reload inside a running tmux with `prefix` + `:` then
   `source-file ~/.tmux.conf`.
3. Put the launcher somewhere on your `PATH` (or run it in place) and make it
   executable:

   ```bash
   cp grid.sh ~/grid.sh && chmod +x ~/grid.sh
   ~/grid.sh
   ```

4. Detach any time with **prefix + d**; come back with `~/grid.sh` (or
   `tmux attach -t grid`).

## License

Released under the [MIT License](LICENSE).
