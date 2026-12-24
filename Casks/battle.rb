cask "battle" do
  version "0.2.0"
  sha256 "0762aaf27e14e01862330499c7134b83e2ea0a1d6d71e287c429506ff206f43e"

  url "https://github.com/midagedev/battle/releases/download/v#{version}/battle-#{version}-arm64.zip"
  name "battle"
  desc "Several coding agents at once, each in a real terminal"
  homepage "https://github.com/midagedev/battle"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "battle.app"

  # ~/.tarae has the sessions, which run on without the app: end them first, see docs/INSTALL.md.
  zap trash: [
    "~/Library/Application Support/battle",
    "~/Library/Caches/battle",
    "~/Library/Preferences/dev.midagedev.battle.plist",
    "~/Library/Saved Application State/dev.midagedev.battle.savedState",
  ]
end
