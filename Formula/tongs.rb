# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.0 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.0 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.0/tongs-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2264aea27fce0c6e315615f7c63774aacc5f2cb58f96f9ee94b961f33c04c5a5"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.0/tongs-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "8ab60deedde850feb77b70ebec616df8ae3435af6317a8b03e6652638950c030"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.0/tongs-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13da1e791bb4038486832c03c61758018dedbddd777ebc1d6ad80bfe69e9152d"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.0/tongs-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "092872d5036d7d7f9b694b45e4df58073f826ba7cb0ff119c8184fc9a24888d7"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
