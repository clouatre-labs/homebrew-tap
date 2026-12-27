class Hwo < Formula
  desc "Agent sessions, JSON handoffs and Clef decision gates for coding agents"
  homepage "https://github.com/clouatre-labs/hwo"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.0/hwo-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "fcdf695263a81df6d706bbeddaa6dab19a11beea9f6a9aa60918ce873d265e24"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.0/hwo-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4519da0096062442902e2b14d4b25bb83c8fdea6b288564d1fd317a4486ab054"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/hwo/releases/download/v0.5.0/hwo-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c5cabf6148f1677ac1eded33aaf73d870e0595a062a862a130d3e98e6191881e"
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
