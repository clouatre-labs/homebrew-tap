class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.2/hwo-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "4b4a3939df2f7bccde660fe965fdc8830de957725bb8e0878fcc3379b3430226"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.2/hwo-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48863ac5fe02c7279b9bb7c8805bf4d5f28b62d4d75773242826d0e1ed924480"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.2/hwo-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "538648c14bdcff740f2c99521b4c82400158e937133d6f1d1e56780286e7d4ad"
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
