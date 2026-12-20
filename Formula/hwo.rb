class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.6/hwo-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "f3a122174aeeea144df2304ca85326c8c6f9658bcfb918b9ab82eddba2ac3a3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.6/hwo-0.2.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e873367e432227f8c92373027e05785b0b6b3cbfdb5557387339a0fe2afeb4d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.6/hwo-0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19538a95de9ae83ce458ee1023f1b95c537b30a966beb49d61d3b9dfc054a046"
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
