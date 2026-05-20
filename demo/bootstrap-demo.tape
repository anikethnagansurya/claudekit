# claudekit — bootstrap-demo.tape
#
# Records the /bootstrap-service flow for the README GIF.
# Uses VHS: https://github.com/charmbracelet/vhs
#
# Install: brew install vhs  (or go install github.com/charmbracelet/vhs@latest)
# Run:     vhs demo/bootstrap-demo.tape
# Output:  demo/bootstrap-demo.gif

Output demo/bootstrap-demo.gif

Set Shell "bash"
Set FontSize 14
Set Width 1200
Set Height 700
Set Theme "Catppuccin Mocha"
Set TypingSpeed 40ms
Set Padding 20

# ── Scene 1: Open the service repo ──────────────────────────────────────────

Type "cd ~/your-service"
Enter
Sleep 500ms

Type "claude"
Enter
Sleep 2s

# ── Scene 2: First run — bootstrap asks one question ─────────────────────────

Type "/bootstrap-service"
Enter
Sleep 1s

# Simulated Claude question
Type "echo '> Where is the platform-docs directory? (e.g. ~/platform-docs)'"
Enter
Sleep 800ms

Type "~/platform-docs"
Enter
Sleep 1s

# ── Scene 3: Phases -1 through 6 run automatically ──────────────────────────
# phase7-scene.sh prints all progress lines then pauses at the Phase 7 banner.

Type "bash demo/phase7-scene.sh"
Enter
Sleep 8s

# ── Scene 4: Phase 7 banner is on screen — pause so viewer can read it ──────

Sleep 4s

# Developer types the approval resume instruction
Type "This has been reviewed and approved. Proceed with Phase 8."
Enter
Sleep 2s

# ── Scene 5: Phase 8 — dynamic skills written ───────────────────────────────

Type "echo '✓  Writing .claude/skills/add-consumer/SKILL.md'"
Enter
Sleep 400ms
Type "echo '✓  Writing .claude/skills/add-handler/SKILL.md'"
Enter
Sleep 400ms
Type "echo '✓  Writing .claude/skills/add-repository/SKILL.md'"
Enter
Sleep 400ms
Type "echo '✓  BOOTSTRAP_MANIFEST.json updated with dynamicSkills'"
Enter
Sleep 1500ms

# ── Scene 6: Phase 11 final verification report ──────────────────────────────

Type "echo ''"
Enter
Type "echo '## Bootstrap complete: example-worker'"
Enter
Sleep 200ms
Type "echo ''"
Enter
Type "echo '✅ CLAUDE.md populated'"
Enter
Type "echo '✅ context/architecture.md'"
Enter
Type "echo '✅ context/tech-stack.md'"
Enter
Type "echo '✅ context/coding-standards.md'"
Enter
Type "echo '✅ Agents deployed: 11'"
Enter
Type "echo '✅ Base skills deployed: 20'"
Enter
Type "echo '✅ Dynamic skills: /add-consumer  /add-handler  /add-repository'"
Enter
Sleep 200ms
Type "echo ''"
Enter
Type "echo 'Next steps:  /dev to start working  ·  /log-lesson after corrections'"
Enter

Sleep 3s
