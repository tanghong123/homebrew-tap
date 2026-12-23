class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.701.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "90c8d43040d4c8b70ce07ce4b35a5495f8247421cafa59930a2daa84c58f0691"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "31524922c143450af7ac7adea4c177c6712d3fafb16700fe858801fd67250a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f4885f32f978baeb77b24af84169699dfe0f7daf372f1090d76b7177c7dbf13"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92d973b7fc292827a2fb8f5b1100ecc40e017e9608f1d4b6b545a12441002408"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
