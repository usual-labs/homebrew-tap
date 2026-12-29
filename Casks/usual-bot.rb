cask "usual-bot" do
  version :latest
  sha256 :no_check

  url "https://github.com/usual-labs/usual-bot/releases/latest/download/Usual-Bot.dmg"
  name "Usual Bot"
  desc "Messenger for Hermes Agent bots"
  homepage "https://usual.dev/bot"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Usual Bot.app"

  uninstall quit: "labs.usual.UsualBot.desktop"

  zap trash: [
    "~/Library/Application Scripts/G6WL4CPNV3.usualbotdesktop",
    "~/Library/Application Scripts/labs.usual.UsualBot.desktop.share",
    "~/Library/Application Scripts/labs.usual.UsualBot.desktop.widget",
    "~/Library/Application Support/Usual Bot",
    "~/Library/Caches/labs.usual.UsualBot.desktop",
    "~/Library/Caches/labs.usual.UsualBot.desktop.ShipIt",
    "~/Library/Containers/labs.usual.UsualBot.desktop.share",
    "~/Library/Containers/labs.usual.UsualBot.desktop.widget",
    "~/Library/Group Containers/G6WL4CPNV3.usualbotdesktop",
    "~/Library/HTTPStorages/labs.usual.UsualBot.desktop",
    "~/Library/Preferences/labs.usual.UsualBot.desktop.plist",
  ]
end
