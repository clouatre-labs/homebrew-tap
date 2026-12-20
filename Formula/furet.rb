class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.0/furet-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "725121cb7879122ff2cbd97710527feb4d11676253674f01b224bce62636ea38"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.0/furet-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f09441c1f372225ffd97addcdd8fcca9256548b32d98774348f0c9db8f698930"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.0/furet-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84be69e2a226b84510a5515ffae5ee6b4b7c5c073be195b7c17db971006daf49"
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
