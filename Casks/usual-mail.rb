cask "usual-mail" do
  version "0.2.0"
  sha256 "1dad4983149bd9228b21602b041252c602949f0fc01c2854b3d2beb2cb0d9fa6"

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
