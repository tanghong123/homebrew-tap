class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.662.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a43a93658570b0ca3bf27f1669c76ec3a6bef949464ca7332e1bcc10a289cc41"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "2b790386e74400853e5ac668b9a47f776c5c27e4c05415e42650c6608d384ef7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e8d7521913cb1119b31499013885896d611e2ed7dbc32bae4f7b13792d834cdc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.662.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1e39712cbb368a4e5fdade9380e6bc1e66f0652a63ad505f4dae91c5d831b18b"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
