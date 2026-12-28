class CrowMemoryMcp < Formula
  desc "Persistent memory MCP server for AI agents (Free edition)"
  homepage "https://crowmemory.ai"
  version "0.4.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.3/crow-memory-mcp-free-darwin-aarch64"
      sha256 "afc11385b588c5793bfe5e5b3ff3f824e8fb1d1f926d9826908a8b9ae8480d3e"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.3/crow-memory-mcp-free-darwin-x86_64"
      sha256 "79f7d7160b0b6b05fc36701e19cd977f01bc455b66c33da3993904997ca9dbaa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.3/crow-memory-mcp-free-linux-aarch64"
      sha256 "fcf1d98e05b9c64d875ef7e00eea61965d049f3fa2119c6fb098eb13f5284e72"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.3/crow-memory-mcp-free-linux-x86_64"
      sha256 "b7110f37cf13cfa49b3ff13b676860e278cb3c5a21663abf522fa731b9ba21fc"
    end
  end

  def install
    local_binary = Dir["crow-memory-mcp-free-*"].reject { |f| f.end_with?(".txt") }.first
    bin.install local_binary => "crow-memory-mcp"
    chmod 0755, bin/"crow-memory-mcp"
  end

  test do
    system "#{bin}/crow-memory-mcp", "--help"
  end
end
