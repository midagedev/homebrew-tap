# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.9 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.9 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.9/tongs-0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "d6f45c6fc753f1dbd953e7877a6270a7688267fe0ad9bbfea0761e8c309ca7a9"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.9/tongs-0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "3f6306e5927879db0ecbd53890ab9f5b3cff41b6085e1d8248885324248c5a55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.9/tongs-0.1.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "205ef462fc4a326866d2dbc9cc38c26aa69fdd946e4b69788ce73d4d88a150b3"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.9/tongs-0.1.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b730ce212a47660137e3de62a0d5dff9fd063606ec817c197fca1cfe5dc4d99b"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
