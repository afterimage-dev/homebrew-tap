cask "scootch" do
  version "2.2.1"
  sha256 "9e2412704c3a768773607010858b175cd5b63a19687c6f56d8cbab808ac2c0e1"

  url "https://getscootch.com/download/mac/#{version}"
  name "Scootch"
  desc "One keyboard and mouse for every computer on your desk"
  homepage "https://getscootch.com/"

  # What the download page shows as the latest version.
  livecheck do
    url "https://getscootch.com/api/release"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Scootch.app"

  uninstall quit: "app.scootch.desktop"

  # Its settings and pairings, and start at login (here, not under uninstall: an upgrade runs those).
  zap trash: [
    "~/Library/Application Support/scootch",
    "~/Library/Caches/app.scootch.desktop",
    "~/Library/HTTPStorages/app.scootch.desktop",
    "~/Library/LaunchAgents/Scootch.plist",
    "~/Library/Preferences/app.scootch.desktop.plist",
    "~/Library/Saved Application State/app.scootch.desktop.savedState",
    "~/Library/WebKit/app.scootch.desktop",
  ]
end
