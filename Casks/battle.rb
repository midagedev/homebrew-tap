cask "battle" do
  version "0.3.2"
  sha256 "7b68b85dc0bc81f19d1d6f3f98ecc77023afd3d611e76dbc9386e7f32fe0ff82"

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
