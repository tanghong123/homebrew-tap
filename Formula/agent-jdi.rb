class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.696.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "dd5db59a963963101a005eececad8d55220db0c8c2918f3aa2b81c54cf946578"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ed5bd76d2112899362f382f212b109171f8943800d1629252c387fb7859379b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22a55a12ad10d46c7a9245a38e6b7683d469650e2383f07589dd8c371a74d592"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.696.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d608572bd7a6cf216d2efc03461a3f752bbacba0a8df5f6fe3721e6387736044"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
