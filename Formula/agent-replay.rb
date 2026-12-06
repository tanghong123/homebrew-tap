class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.620.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "bed8395ba8b88278dd6a399d4528ad07ee9e0ef59bd5c7dc076f507d9c7d06d2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "a3f257962eb5074b9adb574ceb754dcb8738a8d7ff46e3532f1d2480385f567f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0126947d8b87701a468fda9a684c0888570435bf6cd3f3f3eb233e5d30b9e8d5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.620.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50be79bc213deddf3c535e09717c8ff935effaaafa7a4b9b35ae9534faddfe05"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
