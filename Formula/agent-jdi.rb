class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.735.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "7adb0e1a67ba695125d2cbf8966996a2c0f82c65fa61e3b371e7b7cf278a6d03"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "2acc0e5d820b152e521c3cdc3656590efb1146aff7f2c8f6e2add81d348c70a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f5f4a306a265cabccb65d0f8ba9531cd809a856fdb2f63285aee729639e2243"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1fab116b07028bd4486abe9b4dbf1f2d184f20b59b1f18767cdc4dbfb86d0412"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
