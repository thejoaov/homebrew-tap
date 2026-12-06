cask "tray-link" do
  arch arm: "arm64", intel: "x64"

  version "3.0.2"
  sha256 "464369bc40ad9031d0b26eddd2d7e0f432049b0acf16f48e6bed0429bd5c92db"

  url "https://github.com/thejoaov/tray-link/releases/download/v3.0.2/Tray-Link-macOS-universal.zip"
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
