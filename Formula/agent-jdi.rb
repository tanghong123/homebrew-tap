class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.609.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "01fdc2cbbac0cb1b62277f599bea4f8fbb97a20d7565489d3854cf59524b7fb0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "a6f1c4260bb46ed56dfcc529fecdeec3b83f32df5e3e833cf9d20746e296b241"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce4fb3a3cd841ba1a069dd5b7d29b05a29a3d3bd6af1bb53d5d8023ab5b53ea2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a18903883a92c3119885efbac08a9576785baeff901040bd50fce3b1832de903"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
