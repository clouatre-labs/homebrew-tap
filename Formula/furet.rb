class Furet < Formula
  desc "Local-first deterministic code review CLI"
  homepage "https://github.com/clouatre-labs/furet.sh"
  url "https://github.com/clouatre-labs/furet.sh/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "2ef8e66d414a86959d8f6bf5139b858fd61f9477ed58c88743ebd1c391e6ce35"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/furet --version")
  end
end
