cask "framelog" do
  version "0.18.0"
  sha256 "5fabca51dc6fdef6bec9f8afca5740c9cbb2124709c83672e2899545ea9e928c"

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
