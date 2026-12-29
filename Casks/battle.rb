cask "battle" do
  version "0.4.2"
  sha256 "d9b7eb8fa10f7de837f6184af2b3f2c8b1f6b289c36bc87ddb938db96bc58887"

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
