cask "imp-rec" do
  version "0.0.32"
  sha256 "837d8f91a32035db378126b9761e84cdc56ca92cf24e8657ed2fad640de5e9fa"

  url "https://github.com/rxliuli/imp-rec/releases/download/v#{version}/ImpRec-macos.dmg"
  name "ImpRec"
  desc "Lightweight, open-source screen recorder"
  homepage "https://github.com/rxliuli/imp-rec"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ImpRec.app"

  zap trash: [
    "~/Library/Preferences/com.rxliuli.imp-rec.plist",
    "~/Library/Saved Application State/com.rxliuli.imp-rec.savedState",
  ]
end
