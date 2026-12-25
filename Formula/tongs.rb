# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.8 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.8 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.8/tongs-0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "18e00f4255f2e266fd5ebaad58e8052d98db7710df1073d4fbb4a392e49966f0"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.8/tongs-0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "95843fdd766ac7bab9e32c1a93554cbb304009b983939b80f1d9204cbafd6ecf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.8/tongs-0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ba37f249c6adaad7e7ab19f58ca852d69f8d530ed4145a9f5fd5ea25ef3014f"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.8/tongs-0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3a1f35b604f223e73b00e44c3d88c249e0a16be1ec30720d60ca34dfa83cf00"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
