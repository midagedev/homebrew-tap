cask "tuk" do
  version "0.2.0"
  sha256 "a3b74591f217bc472b375aa208dbb44ff690f7fda069371f65bb8d7a583356a2"

  url "https://github.com/midagedev/tuk/releases/download/v#{version}/Tuk-arm64.zip"
  name "tuk"
  desc "Sci-fi HUD launcher: apps, clipboard history, windows, and a CRT terminal"
  homepage "https://github.com/midagedev/tuk"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tuk.app"

  uninstall quit: "dev.midagedev.tuk"

  zap trash: [
    "~/Library/Application Support/dev.midagedev.tuk",
    "~/Library/Preferences/dev.midagedev.tuk.plist",
  ]
end
