class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.626.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "b2d01a1771c318685f94bb2bc353a17fabbce2c9a75b7dbb1d120ca850f2ca48"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "de54fa41c8c9c77351941706b69beec4592dc36b57d5c7ea2ad279e16337640e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e48084856f67212b48815f96f702a985b58f6ccf8e85cfb70940046af329186"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e98d26529c5b7a4b4587e122fbc30a2efe5ab33653ae8aacc854b6383b17bec"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
