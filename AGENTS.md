# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```sh
bundle exec rake test          # run all tests
bundle exec ruby -Ilib:test test/porthole/agent_test.rb  # run a single test file
```

## Architecture

Porthole is a Ruby gem that turns GitHub events into tweets via Claude.

**Pipeline** (orchestrated by `Agent`):
1. `GitHub.parse(payload, format:)` — normalizes a raw payload into a struct with `repo`, `commit_message`, `diff_url`, `sha`, and optionally `body`. Three formats: `:webhook` (GitHub push event), `:pr` (output of `gh pr view --json`), `:commit` (output of `gh api .../commits/SHA`).
2. `Generator#generate(event)` — sends a prompt to Claude (`claude-sonnet-4-6`) and returns tweet text. Prompt tone comes from `Config`.
3. `Twitter#post(text)` — posts via the `x` gem (Twitter/X API v2). Skipped when `auto_post: false`; `Agent#enqueue` is not yet implemented.

**Credentials** (`Credentials`) — reads from env vars first, then `~/.config/porthole/credentials.yml` (XDG-aware). `Credentials.get(key)` raises `KeyError` when a credential is missing. Tests redirect credentials to a tmpdir via `XDG_CONFIG_HOME` and use `CredentialsHelper` from `test/test_helper.rb`.

**Config** (`Config`) — merges `porthole.yml` over defaults (`auto_post: true`, `tone: "casual"`). Missing file is silently ignored.

## Testing conventions

- All HTTP is stubbed with WebMock (`stub_request`). No live API calls.
- Tests that need credentials include `CredentialsHelper`, which writes dummy credentials to a tmpdir and cleans up after.
