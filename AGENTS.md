# homebrew-tap

`Formula/bardo.rb` installs the npm package `@bardo-ttrpg/cli` with Homebrew's Node.js. Code, issues and releases: [bardo-cli](https://github.com/bardo-ttrpg/bardo-cli).

- bardo-cli's `homebrew.yml` sets `url` and `sha256` after each release; never hand-edit them. Hand edits are for `install`, `test`, `depends_on` and `desc`.
- Check a hand edit with `brew audit --strict --online --formula Formula/bardo.rb`, `brew install --formula ./Formula/bardo.rb` and `brew test bardo`.
- PRs only; the owner merges. Never push to `main` or force-push.
- Skills: plugin `bardo-dev` ([agent-skills](https://github.com/bardo-ttrpg/agent-skills)), named in `.claude/settings.json`. None of its own.
