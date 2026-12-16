class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.668.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "b84c301b446973c8071a1ba6deaef1ad4cace3ab6034b646e9f8de42ebd7ed86"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "4364f8e0d14264bea2fd3faa5fd2e7ea5d26b078b596a485b79cbc0fed4a182c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a12184c8fda675a9580415606a665f6869e0402682068de89a13bacf3afbbb0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.668.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fbf6967dea29a3d404ea18a4a6f0610045a0b2954e50bb0653c2cc3e57e66d82"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
