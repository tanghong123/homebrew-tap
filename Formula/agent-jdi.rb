class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.698.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "16e10c05214cbdb5b6feef75f8270fcb7b0532d6907788763973d23336db5131"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "7a61d2e8a7e60aada24ba13b318146487bd7b193dfbeafbc500bf07483f36f66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85d91b5d3a127174b1aec0eb4c1ba4e7c4c740b65b5a0065ab239a551532de41"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9acb03098a0019af08ff9b9a0832389e479a5ec5cf4fa66a7205766f6cc0158d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
