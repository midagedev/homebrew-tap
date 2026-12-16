# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.5 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.5 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.5/tongs-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "ceae9912f89305a9de2331d6c0404d05f00d650aa8faf03f463b68625f47e6c2"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.5/tongs-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "00ebdd21ae16cf45ff4700d689ceb7baede3e9d66c747e848f90fcea6f69d1ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.5/tongs-0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c921f41ec8d9d4df32ad395249debb44920bc67baca75802fe6da12242e50501"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.5/tongs-0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "358972df1cc761299cfa315611b3846235ccb5e5806734d254480b4b1a698b44"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
