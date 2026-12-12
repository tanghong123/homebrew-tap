class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.651.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "6e1e4ef04c26fdd0b042b34b2a75c762f5d43a9d7f6a7a6b6d1bc091331f6ae3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "13127bc3371d54afde9c6ecc8b44993922be37254be0dce608287b4e3d919729"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9216f71b79644a287b41183a9ad10e0a6596d3eddbb9df39a6c7d6a37901837"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65ff1142f3117982e307ba4b8e8de6748ae8aa2454142c7f0edf0eb75705e9bf"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
