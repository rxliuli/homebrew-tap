cask "imp-rec" do
  version "0.0.26"
  sha256 "2623384559bedeebe9bc3827665e921c9111f4d8c8e7559b5a8f0f864621afc5"

  url "https://github.com/rxliuli/imp-rec/releases/download/v#{version}/ImpRec-macos.dmg"
  name "ImpRec"
  desc "Lightweight, open-source screen recorder"
  homepage "https://github.com/rxliuli/imp-rec"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "ImpRec.app"

  zap trash: [
    "~/Library/Preferences/com.rxliuli.imp-rec.plist",
    "~/Library/Saved Application State/com.rxliuli.imp-rec.savedState",
  ]
end
