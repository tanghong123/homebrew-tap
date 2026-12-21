class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.693.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "9f28687800189c979f33d08b0bedc939fa5c745fa89931ec5ef29f184f54d4fb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1f9845313cc586e63ba0fc86f66bf36ccf49a4ad491058c71f270e9dcffe6e34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "33774413139702ce6382ff59425676c8236bce37c0f13305086fe1011fa673aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92fa81be4afec55d6ed436f68024137ab14aef81c316a13caa2b1350959634d6"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
