class AptuCoder < Formula
  desc "MCP server for code structure analysis using tree-sitter"
  homepage "https://github.com/clouatre-labs/aptu-coder"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/clouatre-labs/aptu-coder/releases/download/v0.48.0/aptu-coder-0.48.0-aarch64-apple-darwin.tar.gz"
    sha256 "7b2e4efc2695c95bd33707a9888623d48cd88f9c44b6c2a33e2a6f6571b3b389"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/clouatre-labs/aptu-coder/releases/download/v0.48.0/aptu-coder-0.48.0-aarch64-unknown-linux-musl.tar.gz"
    sha256 "588fda48811d090a943e70bbfdba063339842969d8bab89aa9a2626e48af095f"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/clouatre-labs/aptu-coder/releases/download/v0.48.0/aptu-coder-0.48.0-x86_64-unknown-linux-musl.tar.gz"
    sha256 "94ddaefa20b389ce34ae3ce84a6f0c34707dc599c0f4fac43082247495d47d59"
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
