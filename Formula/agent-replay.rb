class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.706.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "548d8c2fe7181ed1305abc8a7f6e91f882505c51e8e4a3717e363f88c75ad575"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "faeea0cf8ead1ecb3935a6b1b04cd3e73dc29f966cccea25376fc755681129b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47426c8d328e4cebf3139720619944e863e1aa88556683cb7b41e618d7069c71"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5fdba6b0f66ee6b2c62e55bb0d674af29a689508618aedd2bf1556cf21d257db"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
