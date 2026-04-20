# Porthole

> A window into what you're building.

Porthole watches your GitHub activity and posts build-in-public updates on Twitter/X on your behalf. When you push code, it reads what changed, understands the context, and writes a tweet that sounds like a real developer — not a bot.

## The problem

Developers ship constantly but market rarely. Writing tweets about what you're building takes time and breaks flow. Most just skip it. Porthole removes the friction entirely.

## How it works

1. **Connect** your GitHub repo via webhook
2. **Porthole reads** the diff, commit message, and surrounding context
3. **Claude writes** a tweet in your voice — what changed, why it matters, what's next
4. **Posts automatically** or lands in a review queue if you prefer

## Installation

```sh
gem install porthole
```

Or add to your Gemfile:

```ruby
gem "porthole"
```

## Configuration

Create a `porthole.yml` in your project root:

```yaml
auto_post: false   # true to post immediately, false for review queue
tone: casual       # casual | professional | excited
```

## Usage

### CLI

**Webhook payload (from GitHub push event):**
```sh
porthole --format=webhook payload.json
```

**Pull request via `gh`:**
```sh
gh pr view <number> --json number,title,body,url,headRepository | porthole --format=pr
```

**Commit via `gh`:**
```sh
gh api repos/OWNER/REPO/commits/SHA | porthole --format=commit
```

### Library

```ruby
require "porthole"

# Webhook
payload = JSON.parse(request.body.read)
Porthole.run(payload, format: :webhook)

# PR
payload = JSON.parse(`gh pr view 42 --json number,title,body,url,headRepository`)
Porthole.run(payload, format: :pr)

# Commit
payload = JSON.parse(`gh api repos/acme/myapp/commits/abc123`)
Porthole.run(payload, format: :commit)
```

## Credentials

Run `porthole auth login` once to store your credentials:

```sh
porthole auth login
```

This prompts for each key and saves them to `~/.config/porthole/credentials.yml` (mode `0600`). After that, no environment variables are needed.

| Credential | Description |
|---|---|
| `ANTHROPIC_API_KEY` | Claude API key for tweet generation |
| `TWITTER_API_KEY` | Twitter/X OAuth consumer key |
| `TWITTER_API_SECRET` | Twitter/X OAuth consumer secret |
| `TWITTER_ACCESS_TOKEN` | Twitter/X OAuth access token |
| `TWITTER_ACCESS_SECRET` | Twitter/X OAuth access token secret |

Check what is set and where it came from:

```sh
porthole auth status
```

Remove stored credentials:

```sh
porthole auth logout
```

Environment variables override stored credentials when both are set, so CI and scripts continue to work without change.

## Target users

- Indie hackers and solo devs building in public
- Early-stage founders who need traction without a marketing hire
- Open source maintainers who want visibility with no overhead

## License

MIT
