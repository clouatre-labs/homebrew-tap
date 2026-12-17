class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.4/furet-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "cf119f588f4f863ad11254ae36d28081f721f7252a7397e2b8a7161024f6ad17"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.4/furet-0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b0f68d5672c730acf43a2484b75773a99e7c40dc184cfd577671ba81b4287d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.4/furet-0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9f7c00fde36a38d4f410489b17d2f20b6b1f81f8c9820445e562d3ee7655a70"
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
