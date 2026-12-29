# frozen_string_literal: true

# The prebuilt archives of one tongs release, one for each OS and CPU: the files of the GitHub release v0.1.11 of the
# same repository. The macOS binaries are Developer ID signed and notarized. This file is written by
# `tools/release/formula.sh 0.1.11 SHA256SUMS` in the tongs repository from that release's own checksum file, never by
# hand: a new release is a new file.
class Tongs < Formula
  desc "Agent harness for OpenAI-compatible servers: a terminal chat and scripted runs"
  homepage "https://github.com/midagedev/tongs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.11/tongs-0.1.11-aarch64-apple-darwin.tar.gz"
      sha256 "7163b4793c5d8fcf06749cee9f97ae8320ce90c0e2d38274f62a655d4bdf9b79"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.11/tongs-0.1.11-x86_64-apple-darwin.tar.gz"
      sha256 "496ae4cf4201b4f223111ea9cb3acd0283b0bfad9e41ce31712ffd5156590eaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.11/tongs-0.1.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c900445f0ced8253e2836bb01ee1ee146b5beb77d14fa23df3e39b6eac462ad6"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.11/tongs-0.1.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "683d3da9b71e7249b434c6467a5948c6d656cdd4c352ff550b170d61f08642c0"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
