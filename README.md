# andrewfitz/tap

Homebrew casks for my macOS apps.

```bash
brew tap andrewfitz/tap
brew install --cask backstage   # or: brew install --cask andrewfitz/tap/backstage
brew install --cask redlight    # or: brew install --cask andrewfitz/tap/redlight
```

| Name | Kind | What it is |
|---|---|---|
| [backstage](https://github.com/andrewfitz/backstage) | cask | A hidden display for your Mac: coding agents launch, screenshot and operate apps there without touching your screen, cursor, focus, Dock or speakers, and you can send your own apps there. |
| [redlight](https://github.com/andrewfitz/redlight) | cask | A lightweight blue light screen filter with multi-monitor support. |

Homebrew asks you to trust third-party taps the first time. Both apps are signed and notarized,
and update themselves (Sparkle), so `brew upgrade` leaves them to the apps.

## backstage

Open Backstage once (it lives in the menu bar), then:

```bash
backstage doctor            # asks for Backstage's permissions and checks them
backstage install --hooks   # skill and hook for Claude Code, Codex, Grok, Cursor and OpenCode
```

The cask also puts the `backstage` command in your PATH.

**From the `backstage` formula** (1.4 and earlier): `brew update` replaces it with the cask, or,
if your Homebrew asks you to trust taps, prints the two commands to do it. Then run
`brew uninstall --formula --force backstage` and `backstage stop --all && backstage start`, and
grant Backstage its permissions. If you installed from the old `andrewfitz/backstage` tap,
`brew update` moves you here too.

## Releasing

Bump `version` and `sha256` in the cask in a pull request (or
`brew bump-cask-pr --no-fork andrewfitz/tap/<name> --version X.Y.Z`) and merge it once CI is
green. The daily **brew bump** workflow also opens these PRs when a new release appears.
