cask "powermate" do
  version "1.8"
  sha256 "07fa620e6de435fdc771d8a48688e8979dd201ad1c030a05952aefbf8a20feed"

  url "https://github.com/perimtr/powermate/releases/download/v#{version}/PowerMate-#{version}.dmg",
      verified: "github.com/perimtr/powermate/"
  name "PowerMate"
  desc "Menu bar app for the Griffin PowerMate USB knob"
  homepage "https://github.com/perimtr/powermate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "PowerMate.app"

  uninstall quit: "io.perimtr.powermate"

  zap trash: [
    "~/Library/Caches/io.perimtr.powermate",
    "~/Library/HTTPStorages/io.perimtr.powermate",
    "~/Library/Preferences/io.perimtr.powermate.plist",
    "~/Library/Saved Application State/io.perimtr.powermate.savedState",
  ]
end
