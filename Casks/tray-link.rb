cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.2.0"
  sha256 "dca6ecb9b1967fd234c469df99b9fc9937aac5b918f6c24850a6f213643f6f1f"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.2.0/Tray-Link-macOS-universal.zip"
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
