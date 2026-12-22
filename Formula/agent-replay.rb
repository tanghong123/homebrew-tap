class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.695.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "3d713d9d4fc8fd0a11f59cfe8ea21e49138718b714a4950ce6330bde4825553a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "86ecfa653cb27c5ea63fd1f07c867ac95d8ce76dc529a91f15a01dad9ae28c71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "585c41157373ced766afbc8e4293e6cc62201cd0eca1ad5ba79b979014197295"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50a25b173702cc15f708deb967b76d9e22c03882a2486f31b2434ef38b67ddfa"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
