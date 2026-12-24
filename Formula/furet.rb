class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.3/furet-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "9dc5dd147e4955b195612219ef1578806cb3e1ca40be43089a6f1a9badad9cca"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.3/furet-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c78d584b377d04256f54642443aef7873704179fa8c7a10fb68f9df968c329e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.5.3/furet-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69bc06355b09628555d57697e33c6d9aab52adf637d6cb61e48eed6b24a8c7a5"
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
