---
name: Use x-ruby gem for Twitter API
description: When implementing Twitter API integration, use the x-ruby gem instead of manually implementing OAuth 1.0a
type: feedback
---

Use the `x-ruby` gem (https://github.com/sferik/x-ruby) for Twitter API integration instead of manually implementing OAuth 1.0a signing with stdlib.

**Why:** User preference — don't reinvent OAuth when a maintained gem exists for it.

**How to apply:** Add `x` gem to gemspec and use `X::Client` for Twitter API calls.
