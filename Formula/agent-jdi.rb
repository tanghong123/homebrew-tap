class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.707.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "8437b694891ad477dbef62f28c66d3076cdcdabfa21dc6c8629c4d37b0f8257f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5d9370230067630a58ac4bbc6a8d5053e701b9b09278dcb364f3b8aba2c8968f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "188270838749b509ef98b2d3e11a7895c3b714dcce3ec1ddac6dc4b8b7b63e89"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.707.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a8fd44281404a8249577ca3b20c382e3da9fb286e79e8b66df5417bf618da59"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
