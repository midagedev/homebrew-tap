# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.2 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.2 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.2/tongs-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "d22adf67a6a8f5662c22247517035e0a6ba573653545e40fdcf34ee55103fc1d"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.2/tongs-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "f3b99e4fcfbe5626c7488ee2f8ce4620009e24afe014a9827253548d708bfb6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.2/tongs-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28c655e33a597965a05bb3f3c91b3b4fda76354a9ff9d955be1d9bae083a2c27"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.2/tongs-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc0a021111e59e483ab211c649d196b0cb0a810289ac708eb6e0aafff4979ee2"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
