class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.657.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "50cc0a87ff294d271948d2c97397596abdb3d3827f2efeee3578576fd069959d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "4c8f67453df7bddafb89b60041b5ef7b9bf6ae936d06c902b925f0d320c70962"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4fdfc16c4e05c4351c5f7fb6dfbd4d3df1710ed4c91a70a3da232f206490adce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.657.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "91909f09d19b6fc7d367728796c63cafc91a0e1f0a8636c694a194177fb06756"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
