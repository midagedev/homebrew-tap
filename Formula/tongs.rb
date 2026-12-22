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
      sha256 "da7b950aebed56cd70a47a63327a166581fd620db6aa2aa4e4ef5cc1af0b483c"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.7/tongs-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "07539285095103d281557dbf7ae350cac592a7333c4d3c20ddf208750d2c2294"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.7/tongs-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e200466a095d5cfee1844f8ca65389109558937c547fe3dc6c08d74809c32d9"
    end
    on_intel do
      url "https://github.com/midagedev/tongs/releases/download/v0.1.7/tongs-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52c9d72a7ddb8d0c81f65a0168f88712bcfbe3dc3f085e5b23431967e679058b"
    end
  end

  def install
    bin.install "tongs"
  end

  test do
    assert_match "tongs #{version}", shell_output("#{bin}/tongs --version")
  end
end
