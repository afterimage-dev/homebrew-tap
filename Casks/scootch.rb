cask "scootch" do
  version "2.2.2"
  sha256 "010baf7443f4461400d91d6c2363ade8313566ede668b63db2c7859943c79857"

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
