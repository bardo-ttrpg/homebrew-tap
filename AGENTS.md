# homebrew-tap

`Formula/bardo.rb` installs the npm package `@bardo-ttrpg/cli` with Homebrew's Node.js. Code, issues and releases: [bardo-cli](https://github.com/bardo-ttrpg/bardo-cli).

- bardo-cli's `homebrew.yml` sets `url` and `sha256` after each release; never hand-edit them. Hand edits are for `install`, `test`, `depends_on` and `desc`.
- Check a hand edit by tap name (Homebrew rejects formula paths). Link the checkout as the tap, as `.github/workflows/tests.yml` does . If `$(brew --repository)/Library/Taps/bardo-ttrpg/homebrew-tap` already exists, move it outside `Taps` and put it back afterwards (not `brew untap`, which deletes the clone): `mkdir -p "$(brew --repository)/Library/Taps/bardo-ttrpg"` and `ln -s "$PWD" "$(brew --repository)/Library/Taps/bardo-ttrpg/homebrew-tap"`. Then run `brew install --build-from-source bardo-ttrpg/tap/bardo` (`reinstall` if it is installed), `brew test bardo-ttrpg/tap/bardo` and `brew audit --strict --online bardo-ttrpg/tap/bardo`, and remove the link.
- PRs only; the owner merges. Never push to `main` or force-push.
- Skills: plugin `bardo-dev` ([agent-skills](https://github.com/bardo-ttrpg/agent-skills)), named in `.claude/settings.json`. None of its own.
