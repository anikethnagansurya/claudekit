#!/usr/bin/env bash
# Simulates /bootstrap-service output through Phase 7 for demo recording.
# Run directly or via the VHS tape.

BOLD='\033[1m'
DIM='\033[2m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
WHITE='\033[0;37m'
RESET='\033[0m'

tick() { printf "${GREEN}✓${RESET}  $1\n"; }
head() { printf "\n${BOLD}${CYAN}$1${RESET}\n"; }
dim()  { printf "${DIM}$1${RESET}\n"; }

sleep 0.4

head "Phase -1 — First-run scaffolding"
dim  "  Copying session scripts, context stubs, settings…"
sleep 0.6
tick "Scaffolding complete — BOOTSTRAP_MANIFEST.json written"

head "Phase 0 — Branch check"
sleep 0.4
tick "On main  ·  working tree clean"

head "Phase 0.5 — Deploy agents + skills"
dim  "  Copying 11 agents, 20 base skills, output styles…"
sleep 0.8
tick "Agents deployed: 11   Base skills deployed: 20"

head "Phase 1–2 — Codebase scan + stack identification"
dim  "  Scanning 312 source files…"
sleep 1.0
tick "Stack: .NET 8  ·  ASP.NET Core  ·  MassTransit  ·  EF Core  ·  xUnit"

head "Phase 3 — Platform-docs"
dim  "  Reading services-catalog, message-contracts, coding-standards…"
sleep 0.8
tick "Platform-docs read — service entry found: example-worker"

head "Phase 4–5 — CLAUDE.md + context files"
dim  "  Populating CLAUDE.md sections and context/*.md…"
sleep 1.2
tick "CLAUDE.md populated  ·  context/architecture.md  ·  context/tech-stack.md  ·  context/coding-standards.md"

head "Phase 6 — Skill alignment"
dim  "  Verifying platform-docs path is reachable from all live-read skills…"
sleep 0.5
tick "6 skills verified against platform-docs"

printf "\n"
sleep 0.5

# ── Phase 7 ──────────────────────────────────────────────────────────────────

printf "${BOLD}${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "${BOLD}${YELLOW}  Phase 7 — Topology Analysis                               ⏸  WAIT FOR REVIEW${RESET}\n"
printf "${BOLD}${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "\n"
printf "${BOLD}Service type:${RESET} worker\n"
printf "\n"
printf "${BOLD}Recurring patterns found:${RESET}\n"
printf "\n"
printf "  Pattern                               Count  Skill              Rationale\n"
printf "  ───────────────────────────────────── ─────  ─────────────────  ──────────────────────────────────────\n"
printf "  IConsumer<T> — entity consumers         6    ${CYAN}/add-consumer${RESET}      OrderCreated, PaymentReceived + 4 more\n"
printf "  ICommandHandler<T> — CQRS handlers      4    ${CYAN}/add-handler${RESET}       CreateOrder, ProcessPayment + 2 more\n"
printf "  IRepository<T> — EF Core repos          5    ${CYAN}/add-repository${RESET}    Consistent base type + DI wiring\n"
printf "\n"
printf "${BOLD}Dynamic skills to generate:${RESET}\n"
printf "\n"
printf "  ${CYAN}/add-consumer${RESET}    adds a MassTransit consumer, registration in DI, and matching xUnit test\n"
printf "  ${CYAN}/add-handler${RESET}     adds a command/query handler following the CQRS structure in Handlers/\n"
printf "  ${CYAN}/add-repository${RESET}  adds an EF Core repository with interface, implementation, and DI wiring\n"
printf "\n"
printf "${DIM}Each skill will reference real file paths and types from this codebase — not generic templates.${RESET}\n"
printf "\n"
printf "${BOLD}${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "${DIM}Review the list above.  Reply: \"This has been reviewed and approved. Proceed with Phase 8.\"${RESET}\n"
printf "${BOLD}${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
