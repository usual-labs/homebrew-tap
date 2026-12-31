cask "usual-mail" do
  version "0.6.0"
  sha256 "4c298417938318dcd2bfa7f0b88c3051dad51e6b1aa5ae8cf5e1a7c4560c365e"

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
