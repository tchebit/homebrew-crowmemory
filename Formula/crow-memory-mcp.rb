class CrowMemoryMcp < Formula
  desc "Persistent memory MCP server for AI agents (Free edition)"
  homepage "https://crowmemory.ai"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.0/crow-memory-mcp-free-darwin-aarch64"
      sha256 "99f174910b16beb0a0f53cd3db4a4312f80260ef93dc8b0e6f8ecb10e9a3e444"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.0/crow-memory-mcp-free-darwin-x86_64"
      sha256 "f6043e05efd7124e30a5b91cf03fcb01398cde626b7b4ea2580c2580807c2433"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.0/crow-memory-mcp-free-linux-aarch64"
      sha256 "2c8b7fbad36faae25d8a2c8c3488f0e799ee258e5d801b62fe2ac7c76449f216"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.0/crow-memory-mcp-free-linux-x86_64"
      sha256 "9a474da58794036b3036e3d3ee420de01ea08cde4924ab8f0b09411ed72d98ae"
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
