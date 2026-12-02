class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.595.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a39f805c921393dbf4c5dfcb3ac8cbac55a40d32b306d49a1c675d76bc77d12e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "aa4385beb2e7caeaa7c4710e7aa60f8cb5df1bb1ed59802794d664db48cf6d24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "100bc74f17dd1be30d707c9e0478592fb912963ef6df473a628156a3699f86ed"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.595.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "74d5a8ee943cb62d8ab3ee4b7114a8567a9ad8d2c14fb8abeaf1628058c1096e"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
