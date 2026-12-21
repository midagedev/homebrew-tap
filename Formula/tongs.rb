# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.7 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.7 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.7/tongs-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "53b3745da7118428e0b7f4200177ff4dd0cf3816300c6f664eb64152cee936b1"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.7/tongs-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "a44545bf3da54e921a474028401ae20ede9d90cc1ae40b39839da4a8a231b8d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.7/tongs-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c326fe674cbf70368c914b55826a4cc54f9b7cabab79a84d6bff3cf5c4ba0975"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.7/tongs-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3d145e81b2b747aa071761fefdf39534a82bc3c9da6e97d0a6ce88552547a2f"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
