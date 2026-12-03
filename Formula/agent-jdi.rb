class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.604.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "55b7ddd6b8f0f55cb89fcb303224e32d433504d3cc0e046f873f6965fd55f976"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "d7c6b185ef90caca8fc5642661c6eace7de3295a746ae77bcee7f503396d2d81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b3ef3b94f7132901e5eab7fdd0dde2a62c9f0dd3bc1f033b5303752319c71728"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.604.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a58d09ff38e2ec7f9f325c9cf59c7a557a13c07651d8a18d5f5ddc4bb40b6b5b"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
