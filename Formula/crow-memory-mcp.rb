class CrowMemoryMcp < Formula
  desc "Persistent memory MCP server for AI agents (Free edition)"
  homepage "https://crowmemory.ai"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.1/crow-memory-mcp-free-darwin-aarch64"
      sha256 "e7fb4f7e3b6afd02465dd8b4b3d1aaa57c5367fccdd56239a3b77979fbfc9b83"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.1/crow-memory-mcp-free-darwin-x86_64"
      sha256 "4a559b8de5252442ba25a19b40109b932a1b026f25b2cb086919e36db2231d66"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.1/crow-memory-mcp-free-linux-aarch64"
      sha256 "273c5a457fa22ca5b131dcd92a016d792ffc748c188dce493b2ba45004c49ebd"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.4.1/crow-memory-mcp-free-linux-x86_64"
      sha256 "1b4ae61f6bdd23f14d532f547c217df987247164d6c4a872c928e1ac04fe0a22"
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
