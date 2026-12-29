class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.6.0/hwo-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "885b753de08860bb6744fa3b6e231722c3013f9dc9b07c04d297652566f5f620"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.6.0/hwo-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0f5b02654aedc60f072f5d0c8e9a461848592c435deaf8c131d35ce2fff3b30"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.6.0/hwo-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c755d11a93befaaff942464a4ec5766c5ea2bb9ffcc7805116adffcd6a22bd64"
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
