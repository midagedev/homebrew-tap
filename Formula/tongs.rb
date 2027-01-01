# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.14 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.14 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.14/tongs-0.1.14-aarch64-apple-darwin.tar.gz"
      sha256 "dbc90576c3b23788c8ff374e2e7049a1b91285484abd6781e6c261f928c45589"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.14/tongs-0.1.14-x86_64-apple-darwin.tar.gz"
      sha256 "736de8b43c34c1f2a225c7bcbd896c31be152b077c30829f04abc10e7ec48a9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.14/tongs-0.1.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fa6551b49fefbb4cff932cf3894ec5aee887f968ac92e50e888b8217a9eee93"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.14/tongs-0.1.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5664c30a3e25b58875424b05d408db95cf43c4bef23ca5b5ee99cf644c5fc06e"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
