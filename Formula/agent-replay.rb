class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.628.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "51f7ef36588d79a72ee4608f2454fb4922949b19d238e546c5aa1c1ccbe1b8a0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "8b15c5259993a5302d5130e009a848d5f8f1f1cae8b57f908d4b686530066b31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f540d8327b5f3e0b4ed7a7dbcb2fea1112e67f086523cb4a173561e9fa46e5d5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64dca98b750e0203dc778b0574185e0d9640452bf0156d206d8db7a97000e2f8"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
