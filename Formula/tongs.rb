# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.10 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.10 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.10/tongs-0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "890b2cb832bdb59ee17c63440c12a12e509236126278e7797c3aa02475328917"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.10/tongs-0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "c2817ff53bd17f4172fd48d846cad013cee81f7b7edb0830a786ccc157bec385"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.10/tongs-0.1.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bfce53af97a435100a6935522f769a9523cfc358769fc50eb5acbf51e7e5d81"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.10/tongs-0.1.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ced2026669bef21bde33f881331e25d1d464e3b0a49410e8df8043aef5ff87db"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
