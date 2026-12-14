class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  url "https://github.com/clouatre-labs/furet.sh/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "d59f78b02c6a573535a525ea43a8e2b9d71f7c42b606a2c383fc737ec76f2d83"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/furet --version")
  end
end
