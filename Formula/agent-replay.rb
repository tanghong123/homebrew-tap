class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.589.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "ddaf3ac381641d94862a27484f1ba3af21176a8251f2316c49daa7ca51706b32"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "eac4cfcbc9a3e0d355bf60ced851a6a40be8b66b49048bfa7b5b3dbaa3327d8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4210f79bf570f4f9ff7403484cd815435b0e11cf5b9658b91e919c5c97b38994"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.589.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "098de5a114107a109cf352142dcbfe1d7a3fc838f359aea734ad55e485865272"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
