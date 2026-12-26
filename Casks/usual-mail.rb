cask "usual-mail" do
  version "0.4.0"
  sha256 "3f84ab4a9f002d4649f356610565a339478c61e5e39c761fc0570651607491fd"

  url "https://github.com/usual-labs/usual-mail/releases/download/v#{version}/UsualMail-#{version}.zip"
  name "Usual Mail"
  desc "Mail app for many inboxes, sorted on a server of your own"
  homepage "https://mail.usual.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "UsualMail.app"

  zap trash: [
    "~/Library/Application Scripts/labs.usual.UsualMail",
    "~/Library/Containers/labs.usual.UsualMail",
  ]
end
