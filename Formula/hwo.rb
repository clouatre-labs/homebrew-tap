class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.3/hwo-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "112733634648618b66e8c4f0015422d0912ed6f9133bdac08201b037d5f0bc57"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.3/hwo-0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d46850e086e22fcbfa618fa058f1a91bed6ce851a0561d2296504df2f0ea8cd7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.3.3/hwo-0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2a31ea0b5ffa43c562ac8cb377a9590c834a98498342dcd2e2036d2dedc0879"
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
