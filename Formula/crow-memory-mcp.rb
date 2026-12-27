class CrowMemoryMcp < Formula
  desc "Persistent memory MCP server for AI agents (Free edition)"
  homepage "https://crowmemory.ai"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.2/crow-memory-mcp-free-darwin-aarch64"
      sha256 "c6a5469f514556719e3bbe2053349ed1460c1fb97d300e8ffbc0ba48679a1ff7"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.2/crow-memory-mcp-free-darwin-x86_64"
      sha256 "58d194079d9a765281de862cab64748a257a1bef5b4ca0b3162b3f0eabea2576"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.2/crow-memory-mcp-free-linux-aarch64"
      sha256 "e641f1a3c1cbcce700105cacc4a68048d1be0fc8877f31adfb5fb441ec2d6114"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.2/crow-memory-mcp-free-linux-x86_64"
      sha256 "31717f89d742611a0551a7f8bfddae07e7a4f99c83e7ea2da814d5986707389d"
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
