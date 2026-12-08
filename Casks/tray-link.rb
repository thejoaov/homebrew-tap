cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.1.2"
  sha256 "7a615580569fedc819df0b149179b3280ff109ba323e32cba3552be69a3386ce"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.1.2/Tray-Link-macOS-universal.zip"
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
