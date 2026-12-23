class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.701.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "b5aaec1f6c5cc3e3492f222a1612738e2bc6f1809e43041249a2a070dc1b9e8f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "e72b4e75f2bb45e86aab272d346dec9e59228da4be15dcc4b89fd2ba6ca7d069"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ef46fc7fe84116f57ebaded5e3d8b90988aec9a4e03b1b9a799008a02710c35"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.701.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6686148eb03180537144531471f8d0d391bd210aa4793963383ab3967c78a635"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
