class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.2/hwo-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "b61984fc8f2981e01606254746a8ad9bfa772875960445c2ab0eb0756c9eced5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.2/hwo-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e999cce68642885b46e0f1539d6d78bfd175398f0dc06511cfb59ca23d0cebc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.9.2/hwo-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c0ad20e75ddb8f65ffdcb4d0c8655e6cecd00c245f883e0128e45efca3b477d"
    end
  end

  def install
    # Release archives unpack to hwo-<target>/hwo, but Homebrew strips a
    # single top-level archive directory, leaving the binary at the stage
    # root; handle both layouts.
    target = if OS.mac?
      "aarch64-apple-darwin"
    elsif Hardware::CPU.intel?
      "x86_64-unknown-linux-gnu"
    else
      "aarch64-unknown-linux-gnu"
    end
    exe = %W[hwo-#{target}/hwo hwo].find { |p| (buildpath/p).exist? }
    odie "hwo binary not found in the release archive" unless exe
    bin.install exe
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hwo --version")
  end
end
