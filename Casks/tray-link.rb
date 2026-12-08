cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.1.0"
  sha256 "b1890e1f42f46ed7730bf3677ba5e38aac5be92dd40508dbc90b29c54394b924"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.1.0/Tray-Link-macOS-universal.zip"
  name "Tray Link"
  desc "Manage your projects from the system tray"
  homepage "https://github.com/thejoaov/tray-link"
  auto_updates true

  app "Tray Link.app"
  binary "#{appdir}/Tray Link.app/Contents/Resources/tlink-#{arch}", target: "tlink"

  zap trash: [
    "~/Library/Application Support/Tray Link",
    "~/Library/Preferences/com.thejoaov.tray-link.plist",
    "~/Library/Caches/com.thejoaov.tray-link",
    "~/.tray-link",
  ]
end
