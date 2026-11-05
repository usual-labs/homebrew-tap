# usual-labs/homebrew-tap

The Homebrew tap for Usual Labs apps (`brew install --cask usual-labs/tap/usual-bot`). It holds one
cask, `Casks/usual-bot.rb`, which installs `UsualBot.app` from the `UsualBot-<version>.dmg` asset
of a [usual-labs/usual-bot](https://github.com/usual-labs/usual-bot) release. The app is signed,
notarized and sandboxed (bundle id `labs.usual.UsualBot`), so `zap` removes only its container.
Nothing updates the cask automatically.

Homebrew 7 loads casks from third-party taps only once they're trusted. Installing by the full
name (`usual-labs/tap/usual-bot`) trusts that one cask, which is why the README uses it; a short
`usual-bot` after a plain `brew tap` stops with an "untrusted tap" error.

## Retired

Usual Bot ships only through TestFlight since 0.3.0, so `usual-bot` is deprecated and isn't bumped.
Homebrew warns on install and upgrade, pointing to the app's README. Once it's been deprecated for a
while, `disable!` (same `because:`) stops new installs; removing the cask would leave existing
installs with no message at all.
