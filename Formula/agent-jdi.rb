class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.635.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "195ff425be2cbc4fea846cba6305ee4d94aecf1358d5798b338674403c031c9c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ce3f2c3c4079a59fa710d0c21ef65a1f5ee7f54b5951f4d9baa5700da843add6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49b3b1a72ab7cfbb331d0684d4f2cd8ca39e398ff88fbfae9d2ea144396f290f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.635.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c248476632814b1492a893d4a08e13664acfd2f32b53776ae03153b2deba284"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
