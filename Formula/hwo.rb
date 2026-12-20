class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.0/hwo-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "975674421f97dc4ec5f678144169034007d88155c912c73d061d13a6b526c461"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.0/hwo-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb950969e9bccf6fc59106ae86703cd51432eea395d9d1f759fea51f9c44cd3c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.2.0/hwo-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c374cf1e2c46f076c5d4bf27111d59cc670a329a4dde3b7128f946673af3a2e"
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
