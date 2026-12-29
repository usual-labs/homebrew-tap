# usual-labs/homebrew-tap

The Homebrew tap for Usual Labs apps. It holds two casks:

- `Casks/usual-mail.rb` (since 2026-12-03, Usual Mail 0.2.0): installs `UsualMail.app` from the
  `UsualMail-<version>.zip` asset of a [usual-labs/usual-mail](https://github.com/usual-labs/usual-mail)
  release (`brew install --cask usual-labs/tap/usual-mail`). usual-mail's `apps/scripts/mac-download.sh`
  makes the zip: signed with the team's Developer ID, notarized and stapled. The app is sandboxed
  (bundle id `labs.usual.UsualMail`), so `zap` removes only its container and application scripts.
  macOS 26 (`:tahoe`) or later, as the app's deployment target.
- `Casks/usual-bot.rb` (back since 2026-12-29, Usual Bot 0.24): installs `Usual Bot.app` from the `Usual-Bot.dmg`
  asset of the newest [usual-labs/usual-bot](https://github.com/usual-labs/usual-bot) release. It names no
  version and no checksum, so a Usual Bot release needs nothing here: the app updates itself, and is
  signed with the team's Developer ID and notarized, which macOS checks when it first opens. A release
  has to keep the asset's name. 0.3.0 and before was another app (`UsualBot.app`, `labs.usual.UsualBot`).

With each Usual Mail release, set `version` and `sha256` (from the zip's `.sha256` file on the release)
and push: nothing updates that cask automatically.

Homebrew 7 loads casks from third-party taps only once they're trusted. Installing by the full
name (`usual-labs/tap/usual-mail`) trusts that one cask, which is why the READMEs use it; a short
`usual-mail` after a plain `brew tap` stops with an "untrusted tap" error.
