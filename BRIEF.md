# Porthole

> Automatically market your project as you build it. Every commit tells a story — Porthole tells it for you.

## What it does

ShipLoud watches your development activity and posts on Twitter/X on your behalf. When you push code, it reads what changed, understands the context, and writes a tweet that sounds like a real "build in public" update — not a bot.

## The problem

Developers ship constantly but market rarely. Writing tweets about what you're building takes time and breaks flow. Most just skip it. ShipLoud removes the friction entirely.

## How it works

1. **Connect** your GitHub repo (or other trigger source)
2. **ShipLoud reads** the diff, commit message, and surrounding context
3. **AI writes** a tweet in your voice — what changed, why it matters, what's next
4. **Posts automatically** (or lands in a review queue if you prefer)

## Differentiators

| | Porthole | OpenTweet | GitHub Actions | Buffer/Typefully |
|---|---|---|---|---|
| Dev-context aware | ✅ | Partial | ❌ | ❌ |
| AI-written tweets | ✅ | ✅ | ❌ | ✅ |
| Zero manual input | ✅ | ✅ | ✅ | ❌ |
| Built for build-in-public | ✅ | ❌ | ❌ | ❌ |

## Target users

- Indie hackers and solo devs building in public
- Early-stage founders who need traction but not a marketing hire
- Open source maintainers who want visibility with no overhead

## Core tech

- GitHub webhooks / GitHub Actions trigger
- Diff + commit parsing
- LLM (Claude) to generate contextual tweet copy
- Twitter/X API v2 for posting

## MVP scope

- [ ] GitHub webhook integration
- [ ] Diff summarisation prompt
- [ ] Tweet generation with tone customisation
- [ ] Auto-post or review queue toggle
- [ ] Simple web dashboard

## Project structure

```
porthole/
├── lib/
│   ├── porthole.rb          # main entry, exposes the public API
│   └── porthole/
│       ├── agent.rb         # core agent loop
│       ├── github.rb        # repo/webhook parsing
│       ├── twitter.rb       # X API wrapper
│       ├── generator.rb     # LLM tweet generation
│       └── config.rb        # porthole.yml loader
├── exe/
│   └── porthole            # CLI entry point, thin wrapper over lib/
├── porthole.gemspec
```

## Tagline options

- *A window into what you're building.*
- *Your commits, made public.*
- *Code ships. Porthole talks.*
