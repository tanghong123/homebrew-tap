class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.733.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "3866ff5edb367c6f811668674b57b1c7dcfa880e8e470f683cc501d819b9d6f7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "b96806bb35ed8033f70d73ee70c2dc28b42fb12e516c0a5b2a5cbe8a301c05c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2970bf7c27bb367248cdb37e33a689dcf3796f9e6a892d5954af723ef522370a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "876a522cbd66e8e5d0b43b10e89f6395a487f99ff2af28ef22dff4468cb55b4c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
