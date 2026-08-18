class CrowMemoryMcp < Formula
  desc "Persistent memory MCP server for AI agents (Free edition)"
  homepage "https://crowmemory.ai"
  version "0.3.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.3.3/crow-memory-mcp-free-darwin-aarch64"
      sha256 "b388bbf4f7c9eaea13b78af0bda812e59470762bf946d2c664ddd8aac308bb4f"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.3.3/crow-memory-mcp-free-darwin-x86_64"
      sha256 "c98d625b6d2d6c1ad7d471a3ca01a6a008fd83e0214420ef5b7bab0249619658"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.3.3/crow-memory-mcp-free-linux-aarch64"
      sha256 "9b271a3084e6ea9edef0748f0bc7b68349cf34327a45abf271b86bb6a60485ae"
    else
      url "https://github.com/tchebit/crowmemory-releases/releases/download/v0.3.3/crow-memory-mcp-free-linux-x86_64"
      sha256 "9422e1a3cf7ba232f6e025659b86bc3fd8d9948c1f94dbad9459e2bfc55cbf41"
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
