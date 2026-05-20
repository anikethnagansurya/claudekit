# Recording the demo GIF

The README uses `demo/bootstrap-demo.gif`. This file is not committed — generate it locally using [VHS](https://github.com/charmbracelet/vhs).

---

## What the demo shows

1. Opening a service repo and running `/bootstrap-service`
2. Answering the one first-run question (platform-docs path)
3. Phases -1 through 6 running automatically
4. **Phase 7 topology analysis** — bold yellow banner with the pattern table, pausing for review
5. Developer approves → three dynamic skills written
6. Final verification report

The key scene is Phase 7: `demo/phase7-scene.sh` renders it with ANSI colour so it reads clearly in any terminal theme.

Total runtime: ~45 seconds at 1× speed.

---

## Prerequisites

```bash
# macOS
brew install vhs

# or via Go
go install github.com/charmbracelet/vhs@latest
```

VHS also requires `ffmpeg` and `ttyd`:

```bash
brew install ffmpeg
brew install ttyd
```

---

## Recording

**Option A — record a scripted playback (no live Claude session):**

The tape file drives `phase7-scene.sh`, which prints all phase progress lines and the Phase 7 banner with real ANSI colour. This is the easiest way to produce a clean, repeatable GIF:

```bash
# Preview the Phase 7 scene in your terminal first
bash demo/phase7-scene.sh

# Then record the full tape
vhs demo/bootstrap-demo.tape
```

Output: `demo/bootstrap-demo.gif`

**Option B — record a live Claude session:**

1. Start a real Claude Code session in a service repo
2. Use [asciinema](https://asciinema.org) to record:
   ```bash
   asciinema rec demo/bootstrap-session.cast
   # ... run /bootstrap-service, approve at Phase 7 ...
   # Ctrl+D to stop recording
   ```
3. Convert to GIF:
   ```bash
   # using agg (asciinema gif generator)
   agg demo/bootstrap-session.cast demo/bootstrap-demo.gif
   ```

---

## Editing the tape

The tape file is annotated with scene markers. Key timings to adjust:

| Scene | Where | What to tune |
|-------|-------|-------------|
| Phase 7 pattern table | `phase7-scene.sh` lines 54–63 | Edit service name, pattern names, counts, rationale |
| Phase 7 pause | `Sleep 4s` after `bash phase7-scene.sh` in tape | Increase if reading time is short |
| Typing speed | `Set TypingSpeed 40ms` in tape | Decrease for snappier feel |
| Theme | `Set Theme "Catppuccin Mocha"` in tape | Any VHS-supported theme |

---

## Adding to README

Once generated, the GIF is referenced in README.md as:

```markdown
![claudekit bootstrap demo](demo/bootstrap-demo.gif)
```

The placeholder comment in the README marks exactly where to put this line.

---

## Keeping the GIF current

Re-record whenever:
- The Phase 7 output format changes
- A new major phase is added to bootstrap
- The final verification report format changes
