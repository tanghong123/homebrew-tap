class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.726.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "b5eda5980f96a32e30a00890bb96d7f0dddafce310cff3f44626a02e4534e66a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9f4740dd8f10c9172495eabffef1e7cddb3749a4ea284f507c8eb1d64f960858"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "abd2f0aa14ccf50eeebc24d37e18f9bb06e6dc5f36b9a31bbdc1155eedbf7825"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ac00d30c14cc813655ba7da5883a7d81b280b5eda361923427c052ad83187a1"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
