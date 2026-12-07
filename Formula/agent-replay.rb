class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.624.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "149a424ef7cd4377735558242ba2aa2a678b68626299accef3d6a1095eb00555"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "101e108b480c64a3e22c65f4356f9ef88dca163c9f8ce11bd980374a17d37776"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f4d3f5a1206f893450fe6de88a7d9b4fe7a510a8314a461996bc38d7d7201e0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e9fc17b3156a969e1ac07ae3e01dd3b7804e02c60620977ec967ebcee1829de"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
