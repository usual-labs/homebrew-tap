cask "usual-mail" do
  version "0.5.0"
  sha256 "5c91bf981f21b556f393b96fc0a0a208f15baa0ed2021dd23d6ec8c7b29472f5"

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
