# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.17 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.17 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.17/tongs-0.1.17-aarch64-apple-darwin.tar.gz"
      sha256 "bad6f56fc8a5d3630ea1e214ba2b7656ea51d4e70a9b76abf371690262359491"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.17/tongs-0.1.17-x86_64-apple-darwin.tar.gz"
      sha256 "4af87ec142cc00b820774463a09b437c493b8e079433b0ca7797f80f7b8dd5ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.17/tongs-0.1.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75fe718b499d8ace24f3d3ce52461a8694fed0bc7fb90ceaa0825dfdc37613b2"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.17/tongs-0.1.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e7e91d2358395513796ed598c5098bb60aaa64dbf754486f9fdb3292e71367a"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
