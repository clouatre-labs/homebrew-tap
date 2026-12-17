class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.3/furet-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "aaab20fe2f7c76ff32fb8583b6184d73a4ae0801534e813e254b271115f387d0  furet-0.4.3-aarch64-apple-darwin.tar.gz"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.3/furet-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f9ec37a8b05220caddfca52e8dd4ca3915790537525d9fbd3a92a86ba508c0a  furet-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.3/furet-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1b33912ec08053d8729a5853dd5ac5ebd7646f1037596ede341030af0327f8e  furet-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
    end
  end

  def install
    # Release archives unpack to furet-<target>/furet, but Homebrew strips a
    # single top-level archive directory, leaving the binary at the stage
    # root; handle both layouts.
    target = if OS.mac?
      "aarch64-apple-darwin"
    elsif Hardware::CPU.intel?
      "x86_64-unknown-linux-gnu"
    else
      "aarch64-unknown-linux-gnu"
    end
    exe = %W[furet-#{target}/furet furet].find { |p| (buildpath/p).exist? }
    odie "furet binary not found in the release archive" unless exe
    bin.install exe
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/furet --version")
  end
end
