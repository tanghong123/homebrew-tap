class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.699.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "0c717bddc86ea1c3d6b712c0cb3d143cee3c098228cf5e99770ec9aef148b31b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "f6fcda8a6b645cc9086c521bbb7fff97e174b6e88447cccc93f19893acca0cce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf224acc8420b0b4057436cced7606725a8d0588509f5b8702d293ab51b844ec"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.699.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b782d5ced0f5c8fef05293ed39abaa441111f60b6c0bf9c4709a86a350645d6d"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
