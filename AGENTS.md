# Working on the Homebrew tap

`Formula/bardo.rb` installs the npm package `@bardo-ttrpg/cli` with Homebrew's own Node.js. The CLI's code, issues and releases are in [bardo-ttrpg/bardo-cli](https://github.com/bardo-ttrpg/bardo-cli).

- bardo-cli's `homebrew.yml` workflow sets `url` and `sha256` after each release. Leave both to it; a hand edit is for how the formula installs or tests (`install`, `test`, `depends_on`, `desc`).
- Check a hand edit with `brew audit --strict --online --formula Formula/bardo.rb`, then `brew install --formula ./Formula/bardo.rb` and `brew test bardo`, on a machine that has Homebrew.
- Changes go through pull requests, and the owner merges them. Never push to `main`, never force-push.
- The shared agent skills come from the `bardo-dev` plugin ([bardo-ttrpg/agent-skills](https://github.com/bardo-ttrpg/agent-skills)); `.claude/settings.json` names it. This repository has none of its own.
