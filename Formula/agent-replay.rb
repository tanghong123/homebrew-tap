class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.609.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "489f06470d49fbc2461df28014202fa2b735bbd267b6275b812b2be7ee29d99b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "f01c7738f055deed0434735b995573d9b8016b04540377b88ff86e7565f85ec4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d7d7d53ff57bcad2e92aa1266b2d6e787b7d0327bf4e870c759fc1e2a6046e57"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a31cf718a85186c52317c5bd225e776945753ac934b228e1ba52a8db2594d56"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
