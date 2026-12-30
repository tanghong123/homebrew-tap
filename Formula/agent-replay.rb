class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.729.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "440e95f1d82dbaa964dc8f7d538605b45f7b34207172362adaa23c86ecb45dea"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "6f3be3135b5795cb0ee88b2d2f6019e9fe9292496000ec9dad808cf7e6b59601"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f6c77ded31833a2944651d15a3f7bfb7407c67ee10b4d15cd2e8f1507734f9a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a8702e627e239f3878a450bb6f7097409801d64ac075014f3781f7ed167eb2b"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
