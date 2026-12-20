class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.5/furet-0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "8dd1576b3f772713e6ba1149bd90561afe92963c30565a2113a8e60d74318e8d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.5/furet-0.4.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7b9c29bdb34f25d6b262caa5525b6a4802375e6728cb9a4e08d694b70ad527d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/clouatre-labs/furet.sh/releases/download/v0.4.5/furet-0.4.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b53377c20127c63853d293912ca863ff5b99330fa4341343bcdb0fa1857b868e"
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
