class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.665.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "66d82d6d16dd08b06ae840ac5bb8dd610045264ad2983c06a9e631efc86892e5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "6de79b906defecee0adeb15ffadc970825b4907f65df8afe18170789efb7a2ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98f329f3355ba4f518f1a839cc8ce22d5edefdbac27770c1308e89621b348807"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.665.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b8ae1ae63fe5e341bbcdfacc80aca9fb7336a971c5824b1bc3d15b8b212408c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
