class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.655.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "bbfb60a8bf98948213acf732d93de2be89ff6de6c289d67f5da78d4cadf14ed2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "af2d36d6fc664e08e1fd851f8baa1c87b5e99dc2a5f04490f4630e28c99afe0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a287de0898083dd7b776c59c386e43105750ae5e291a659ad7574aa676fa823d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55358496dbb8d0ed7b28d9df9a398704355b070aa6e3d5b973e6d2db7288a7e8"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
