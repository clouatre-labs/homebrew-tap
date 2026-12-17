class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.2/furet-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "50a18c5c8ba8b8494b9b0307ef1102e29ab256139854c02eb8e6b74c8f9210e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.2/furet-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad186e58e1aa19e2cb5cab4725aa75ddc8f5b6608c995c34ff647d890adeb717"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.2/furet-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17adc824a9f467363456bba81154bca6dd7788daf692e9520977e0b5965839e9"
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
