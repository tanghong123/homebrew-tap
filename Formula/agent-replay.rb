class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.600.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "1bb879868c9f2b183d9abc7cc7560f8330046f2a2a6c46f13937e1daaa9be216"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "824fb3226aed499adb5e0e7ad0b6eabdd1466faefbacaf173bf048915190742c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ccfe428efc9493eefd1e9c3deb72b2525f7de5de25b63ce550986d8a7c9d2f2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "778c0afcca0a6e8faa8effdfeb34b896e06cc9d2796be97807a4f0dd849d5898"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
