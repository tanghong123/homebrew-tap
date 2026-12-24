class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.704.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "a52e4d1d9470c0f3d15008686305bfe9f9a1a9a664f4f10af538504e00cd85ce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "1066c1c01a200ce2b2254073e22905513f21ccc27e210ee4bb2760e943e53c9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9da0bbc7acd2d535f824c59e33bbe032c9cdded88f0839553a470d4168dbd5b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "922c6bcc85881f9d22da08b4c4e2d474e6f5d4f9d84e4fa223d1fccd51aed2cf"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
