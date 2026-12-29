class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.725.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "43474d99c8b397d5cb16c08c502be208ed091143f6647e6ba407c80b72295d75"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "f60471776a263d63b538214f44c66ac3cf5dff7de4f741ad04c56c2b7db92e91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7f287d8990e0f29af05643d7022b929a4070b0a8139715f33568310bdccdf285"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f56b4a57d1e9d3872ac3008331fa9d8416fb48378ebef27841b84ced02b0e024"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
