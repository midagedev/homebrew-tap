cask "battle" do
  version "0.3.0"
  sha256 "3834edf1c58aa208d5711675129b4bbdfec16b089ba71b43425356758ba1e309"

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
