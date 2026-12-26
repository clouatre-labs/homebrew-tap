class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.4.0/hwo-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "b524330d543a69cfbe46e9434d5ede37d732e084068bad904498bde1524f57ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.4.0/hwo-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da8fc87eff1ed28d67f8436b72772fea305d95e6bd5df440d80f415545a0a368"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.4.0/hwo-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa3998688a0be9d7d700e372e10b6b89c944b45a0419efae133cf0feb4ee04ec"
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
