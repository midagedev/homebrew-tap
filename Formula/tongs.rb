# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.12 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.12 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.12/tongs-0.1.12-aarch64-apple-darwin.tar.gz"
      sha256 "7d3514e65393cf27607229a6538cb9d814e0edeb8f24b65cb6fbc261707785fa"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.12/tongs-0.1.12-x86_64-apple-darwin.tar.gz"
      sha256 "a5f41667405808e9b3398e9439b12e7e7ce1e5aae6d03e0dfb0739a720999de6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.12/tongs-0.1.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b07a01413d339abdd0049bebfda780379ac8aea43bfc0cc1a1d731c45b226e72"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.12/tongs-0.1.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25dda5f4cf2298260612d87f7bb518fad1a4ad50f5f254239cf4d557b751ef0b"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
