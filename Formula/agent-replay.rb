class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.705.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "5a199581aa94d3fc7aef546fb186600c188f0804022aa840f35e489ef609a8d2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "5e8840d7ec8abeb70cbfb5f44f0909345c67afb0cb82f1fd9d879ea79dad3ace"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c852241f9dcb8840171f886d088388625443cb17b3e9f8043582f25822fa066f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.705.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "542f70107329c3edf8214c91a88817fe3cdff36c89266adcbfaa40ea7b7e2ec7"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
