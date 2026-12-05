cask "usual-mail" do
  version "0.3.0"
  sha256 "cd16175367e55420d72270ec36560f2813108aa9cfe4b44130334078fb6e0b46"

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
