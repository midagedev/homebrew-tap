# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.15 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.15 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.15/tongs-0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "3fb12ce1a71fb8fc4df6cc8bef9b43cbd0abd8d500954870d03319cd004cdc4b"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.15/tongs-0.1.15-x86_64-apple-darwin.tar.gz"
      sha256 "7a61f79f4e418ff796cfc545729c30f0e2538bc0b14714e95f69818fb1889c84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.15/tongs-0.1.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4893cae4a1edd67273bbddbde1f0271f7f5c2c68b7a725786e3f3bece19529af"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.15/tongs-0.1.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b4d8074e0fe98d12562b477bf36a5a3ccf25d6f89dff2ec5d36baa37f8344cd"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
