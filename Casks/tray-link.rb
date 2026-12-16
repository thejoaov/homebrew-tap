cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.3.0"
  sha256 "2888b9086a5945834ec1e505dbee8bd0c46f482c22382db8fb091090dd6b5271"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.3.0/Tray-Link-macOS-universal.zip"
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
