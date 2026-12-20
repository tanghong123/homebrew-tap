class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.689.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "2cf789cea7575384e849086559fb71b63d3e604b8e05e77e2da8a64af99e1084"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "0bc8a838e1868edb8e86df66767e092542c3d196d73ad9901e6f22750a46bbeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "35a186e33b696769b10f5919b395aa04b8b34e00ceb2af220f28a5473adcfb5e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "226dc7b4d0c9c9b03ec100f3ba045a455c1fb4a4bbc4895e74ba13ff772098c5"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
