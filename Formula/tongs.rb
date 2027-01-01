# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.16 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.16 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.16/tongs-0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "3fcc2700b3a1e48b1d87fc0f3c16db714b70a89540f75ff3edd8b932c1e5fba8"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.16/tongs-0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "771fb25beed7657b54cc318b78371260a6c01bb8e62a3c793c801860e12a23ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.16/tongs-0.1.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6099634c76777468a80e9a9dd82cd58c839ccb0a78ab1077bc8f86506dcbb7f"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.16/tongs-0.1.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "699769ab0f28582d5e7da51f498ec36d873b3a4fc81c15baee5d61147b7b1d3c"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
