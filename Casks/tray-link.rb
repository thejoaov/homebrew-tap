cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.0.1"
  sha256 "26d0752fe7729799b723c1ba10a6f7cf4188a9e2995909675568d9b454a269be"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.0.1/Tray-Link-macOS-universal.zip"
  name "Tray Link"
  desc "Manage your projects from the system tray"
  homepage "https://github.com/thejoaov/tray-link"

  app "Tray Link.app"
  binary "#{appdir}/Tray Link.app/Contents/Resources/tlink-#{arch}", target: "tlink"

  zap trash: [
    "~/Library/Application Support/Tray Link",
    "~/Library/Preferences/com.thejoaov.tray-link.plist",
    "~/Library/Caches/com.thejoaov.tray-link",
    "~/.tray-link",
  ]
end
