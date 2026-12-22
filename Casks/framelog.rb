cask "framelog" do
  version "0.21.1"
  sha256 "a4e19b8013f16cc161fb17e5a62e2d7013441e7d68082d19acb6759fe3e7aaa6"

  url "https://github.com/thevedantmodi/framelog/releases/download/v#{version}/Framelog-#{version}.dmg"
  name "Framelog"
  desc "Automated photo pipeline with SD card import, verified backups and safe-to-format checks"
  homepage "https://github.com/thevedantmodi/framelog"

  depends_on formula: "exiftool"
  depends_on formula: "git"
  depends_on formula: "rclone"

  app "Framelog.app"

  caveats <<~EOS
    Open Framelog from Applications, then click "Install Core…" in its menu
    bar menu to start the background daemon.
  EOS

  zap trash: [
    "~/Library/Application Support/Framelog",
    "~/Library/Logs/Framelog",
    "~/Library/LaunchAgents/com.framelog.core.plist",
  ]
end
