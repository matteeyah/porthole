# Contributing to Porthole

## Setup

```sh
git clone https://github.com/matteeyah/porthole
cd porthole
bundle install
```

## Running tests

```sh
bundle exec rake test
```

Tests use [Minitest](https://github.com/minitest/minitest) and [WebMock](https://github.com/bblimke/webmock) for HTTP mocking. All HTTP interactions must be stubbed with `stub_request` — no live API calls in tests.

## Making changes

- Keep changes focused. One bug fix or feature per PR.
- Add tests for any new behavior.
- Run the full test suite before opening a PR.

## Credentials for manual testing

Run `porthole auth login` to store credentials locally. See the README for the full list of required keys.

## Submitting a PR

Open a pull request against `master`. Describe what changed and why. If it fixes a bug, include a reproduction case.
