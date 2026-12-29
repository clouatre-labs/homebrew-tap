class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.8.0/hwo-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "ddb1429036cf5de17f42f20c503d5ad15f8995cafff5bb17a068395ea83633a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.8.0/hwo-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d38ef61aceb3779331d2c674c6ec05e0c8323879a8a4919bb7d3792fc65aae7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.8.0/hwo-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7197375384f5110fb724fe5a06928e28f234b1b80769d91a9aaa7a3514ea72d8"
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
