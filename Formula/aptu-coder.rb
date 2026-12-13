class AptuCoder < Formula
  desc "MCP server for code structure analysis using tree-sitter"
  homepage "https://github.com/clouatre-labs/aptu-coder"
  license "Apache-2.0"
  deprecate! date: "2026-12-13", because: :repo_archived

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/clouatre-labs/aptu-coder/releases/download/v0.49.0/aptu-coder-0.49.0-aarch64-apple-darwin.tar.gz"
    sha256 "855d2a5d49f7d9ecd8ed7249b342ea90f06874159841bc45bb57dd44190266c2"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/clouatre-labs/aptu-coder/releases/download/v0.49.0/aptu-coder-0.49.0-aarch64-unknown-linux-musl.tar.gz"
    sha256 "3c1d1706ef1785093d0e5d5cb6af4f32602d28e734cd7534e55af91e32be1c34"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/clouatre-labs/aptu-coder/releases/download/v0.49.0/aptu-coder-0.49.0-x86_64-unknown-linux-musl.tar.gz"
    sha256 "75db0654e2da184e85aba3275ca34bce2cd31cd93c05c800bb5b353cf208e590"
  end

  service do
    run [opt_bin/"aptu-coder", "--port", "49200"]
    keep_alive false
    log_path var/"log/aptu-coder.log"
    error_log_path var/"log/aptu-coder.log"
  end

  def install
    bin.install "aptu-coder"
  end

  def caveats
    <<~EOS
      aptu-coder defaults to stdio mode: your MCP client (e.g. Claude, goose)
      launches and manages the process directly. This is the recommended mode
      for single-client use and requires no background service.

      To share a single server instance across multiple MCP clients, run it as
      a persistent HTTP service on port 49200:
        brew services start clouatre-labs/tap/aptu-coder
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aptu-coder --version")
  end
end
