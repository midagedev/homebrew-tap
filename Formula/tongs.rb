# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.6 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.6 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.6/tongs-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "2f6d7301d28076128511b3dcc294bbb9a9585d3745251ab0b3569ea28576eaa6"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.6/tongs-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "47d44d8934ee8370e6610973e8dfc7949cc7aef954e9d3ace0272a330174a561"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.6/tongs-0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32d789fa1529a6e5876d08ebfe7081368fd07bc9caa266be7be5a2af52b4728b"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.6/tongs-0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbac1aba17ff56ebc376f67650002be9e7361f165cdf79a11d2b80f5c9907438"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
