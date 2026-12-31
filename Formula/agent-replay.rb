class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.734.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "812c1c8a14b8482fffabd68085c98185c37734e812d314b4459911845456bfe6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9825f5e580fba6d84d3d8343669c4f04cacabda5ffae6e3945e355b6a2439112"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ef5b551da9bec20f01a2d0f6eb6a112c3174d97ac4a16e97f2b1f85ce0fb71b5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea371c90ffa918b98392c433b9f2668cd5bff904a5d22f60a610f11e0872b0ef"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
