class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.5/hwo-0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "faf6fda6abc40b1fac0b33ff41fe3861c8143907838e7bb26c431dab9909f9a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.5/hwo-0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11617a4c525dc3434fcd8b88427f9f8b8f7581c17d94c7f5d717000f3c2ccc34"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.5/hwo-0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6adc6f2c1caaf43dbdc20b7f2720c97f78b4e4122084dc6c804bbd83a70d7cd"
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
