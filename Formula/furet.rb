class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.6/furet-0.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "c0fe5618749f50a5aecc98cc8679e550fb773c0dd1e46d08f4b287b46a676612"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.6/furet-0.4.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "070e2b1036ffc43569fc57bc1b696f072abf424d60033d20438c2542205f482b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.6/furet-0.4.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9967fbe85c53e6866b845e62f33e61fb34c9c136b592486da5bc32ce27fb2a4d"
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
