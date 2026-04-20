# API Keys Setup

Porthole requires credentials for two services: Anthropic (Claude) and Twitter/X.

## Quick setup

Run the interactive login command once:

```sh
porthole auth login
```

This prompts for each key and saves them to `~/.config/porthole/credentials.yml` (mode `0600`). After that, no environment variables are needed.

Check what is set and where each value came from:

```sh
porthole auth status
```

Remove stored credentials:

```sh
porthole auth logout
```

Environment variables override stored credentials when both are set, so CI and scripts continue to work without modification.

---

## Anthropic API key

**Credential name:** `ANTHROPIC_API_KEY`

1. Go to [console.anthropic.com](https://console.anthropic.com) and sign in.
2. Navigate to **API Keys** in the left sidebar.
3. Click **Create Key**, give it a name (e.g. `porthole`), and copy the value.

The key starts with `sk-ant-`.

---

## Twitter / X API keys

Porthole uses OAuth 1.0a User Context, which requires four values. You need a Twitter Developer account and an app with **Read and Write** permissions.

### 1. Create a developer app

1. Go to [console.x.com](https://console.x.com) and sign in.
2. Open the **Developer Portal** and create a new project and app if you don't have one.
3. In the app settings, set **User authentication settings**:
   - App permissions: **Read and Write**
   - Type of app: **Web App, Automated App or Bot**
   - Callback URI: any valid URL (e.g. `https://localhost`)

### 2. Get API key and secret

In the app's **Keys and Tokens** tab:

- Copy **API Key** → `TWITTER_API_KEY`
- Copy **API Key Secret** → `TWITTER_API_SECRET`

These identify your app.

### 3. Get access token and secret

Still on the **Keys and Tokens** tab, under **Authentication Tokens**:

- Click **Generate** next to **Access Token and Secret**.
- Copy **Access Token** → `TWITTER_ACCESS_TOKEN`
- Copy **Access Token Secret** → `TWITTER_ACCESS_SECRET`

These authorize Porthole to post on behalf of your account. Make sure the token was generated **after** you set Read and Write permissions; tokens generated with Read-only permissions cannot post.

---

## Setting credentials manually

Instead of `porthole auth login`, you can set environment variables directly:

```sh
export ANTHROPIC_API_KEY=sk-ant-...
export TWITTER_API_KEY=...
export TWITTER_API_SECRET=...
export TWITTER_ACCESS_TOKEN=...
export TWITTER_ACCESS_SECRET=...
```

Or write the credentials file yourself at `~/.config/porthole/credentials.yml`:

```yaml
ANTHROPIC_API_KEY: sk-ant-...
TWITTER_API_KEY: ...
TWITTER_API_SECRET: ...
TWITTER_ACCESS_TOKEN: ...
TWITTER_ACCESS_SECRET: ...
```

Set the file to mode `0600` so only your user can read it:

```sh
chmod 600 ~/.config/porthole/credentials.yml
```
