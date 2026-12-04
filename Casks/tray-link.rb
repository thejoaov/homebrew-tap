cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.0.0"
  sha256 "abe77de37b6212b3883c3d9995b60f88f802a52bbaea3ecb12d1b91812218ce5"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.0.0/Tray-Link-macOS-universal.zip"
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
