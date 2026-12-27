class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.718.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "e93d8dc3a332431ed167bb02c0d2f7034d0f01c0010e45d90c39cf460bc2494a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "eecd67f26730bb9dd8f4143282e2daa39bfffba17c5700725879aff55d82d499"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "04d595e9d0f13e87d070aae749bfa5a6b48ca520664fbdd0915e401d3785809d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ef845563cdb3fa16cea6c520b0e4ef9ef87d2738a1c1979b495165982166dc78"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
