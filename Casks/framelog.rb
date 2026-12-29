cask "framelog" do
  version "1.2.1"
  sha256 "a58d8847e3d0ec405c7b1ab1632a2f074662d28a21d4bb1174e5359116a94f44"

  url "https://github.com/thevedantmodi/framelog/releases/download/v#{version}/Framelog-#{version}.dmg"
  name "Framelog"
  desc "Automated photo pipeline with SD card import, verified backups and safe-to-format checks"
  homepage "https://github.com/thevedantmodi/framelog"

  depends_on formula: "exiftool"
  depends_on formula: "git"
  depends_on formula: "rclone"

  app "Framelog.app"

  caveats <<~EOS
    xattr -dr com.apple.quarantine /Applications/Framelog.app
    open /Applications/Framelog.app
  EOS

  zap trash: [
    "~/Library/Application Support/Framelog",
    "~/Library/Logs/Framelog",
    "~/Library/LaunchAgents/com.framelog.core.plist",
  ]
end
