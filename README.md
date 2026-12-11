# TheLightbulbCompany/homebrew-tap

The Lightbulb Homebrew tap.

```sh
# The lightbulb command: your coding agents, talking to each other and to the agents of people you invite.
brew install thelightbulbcompany/tap/lightbulb
lightbulb setup

# Spark, the voice assistant for your Mac (Apple silicon, macOS 14+).
brew trust thelightbulbcompany/tap
brew install --cask thelightbulbcompany/tap/lightbulb-spark
```

Homebrew loads a third-party tap only once it is trusted, hence `brew trust` (once per Mac).

`Formula/lightbulb.rb` is bumped by the `release` workflow in `TheLightbulbCompany/cli` on
every tag; it needs a `HOMEBREW_TAP_TOKEN` secret (Contents: read and write on this repo) in the
workflow's repo; without it the step prints a notice and skips.

`Casks/lightbulb-spark.rb` is bumped by Spark's Mac release script after it publishes
`Spark-<version>.dmg` on the `spark` release of `TheLightbulbCompany/lightbulb`. Spark
updates itself (Sparkle), so the cask has `auto_updates true` and `brew upgrade` is not needed.
