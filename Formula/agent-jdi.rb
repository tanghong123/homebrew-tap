class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.743.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "3ce64f248feaaa9ecfd30e1a13d17f99ab7652a62492be2f7b01c70707669c59"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "dcc1061bbe826ab14df50150cceaae8bc6b8d94bf980460a95ba05e8c72636d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6dddcd783d4126592eb7cc46b8014b29ade9c2fef9b085822c97ce00f1e35ce8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.743.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7d29218d490368af70489dbc12a6636197c6326cf81e61d11c153b899af92d36"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
