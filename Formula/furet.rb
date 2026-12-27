class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.1/furet-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "85be04add812be8e4801af8b43d8fe72184e02d8c0f9356d69e90652a3ea132f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.1/furet-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c29c6563db28880bc2243c72f772f28a2b501e972ba1ca1a071aee7f537a100"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.1/furet-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c87104186153f99861e155fe57e905b868fed541908ecfc5a10c460bd302087b"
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
