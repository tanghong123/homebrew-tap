class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.656.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "8e7d6134d757579a54d55c53f6fc0c4a7707946fa8500f4fbb43d29ff312fbeb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "44c5102468772587eb09de17958c646d297fca77dfc9db4cd3336ab9ff5618b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ca959f54223e5b8e8de7c33bdcec802546eeff6318bbe238a6fd53ae3420edd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c02e505cdbde47dc8ccd0ce10500b5f221244147d834050db49519bae16f056b"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
