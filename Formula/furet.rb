class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  url "https://github.com/clouatre-labs/furet.sh/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "99d3a095dc68bb9f54560c4463dc738c584c72a02e390d4bc9ff0c1e0e7ff536"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/furet --version")
  end
end
