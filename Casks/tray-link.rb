cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.1.1"
  sha256 "63044a13183da030b88be85934c6ef59ea9ae30467206c852d3fceb55b008c3b"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.1.1/Tray-Link-macOS-universal.zip"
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
