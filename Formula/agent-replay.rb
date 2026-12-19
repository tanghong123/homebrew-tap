class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.687.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "48a49b1f2f1988d708414adf5388a11edb221a49c7af79d310266e72f261b20d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "a789fa97242927a11c4474b1dc5136761d20ec70ef318042b005ada4ae0dcd0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "494a4aa644178c19831d29532f7453f83099c04f6f9a34e11dba304499c1659f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3f7310801bb7e5f43c8955101cf93fdb0b0ab5a89578a6555428eef43ebfc32"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
