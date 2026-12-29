class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.3/furet-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "6728a32ce65e3c369061c8da5c02d18eb172285354d2afaafc2f771f9667ad48"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.3/furet-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "135cbbff70266eb7bfbdec2c0223d50b25b69ebd0ad4ee65c6fe49aaf7d193b6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.6.3/furet-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b39e9a64cf71fb585a2e47c9b25bc4604b030a5eab54effc3bf622125f641d4"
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
