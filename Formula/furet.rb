class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.0/furet-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "398e21847127e14493e1f920dec9353e4831dd5cb8398c4d4db122684ccc97f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.0/furet-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f505a23c70276704fcf9b7b2f5a0b65f4b897847cc8929570263be727814996b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.0/furet-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fcd337ef76dbef0850f5d4c0b06a88666d7dd73f0b088bd5fce390722a068bff"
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
