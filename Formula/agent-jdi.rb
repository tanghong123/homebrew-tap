class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.716.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "f808c0f2a68beb6e74669c0009d5251674ba390337aa1d45ebb381eb5f296f5e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "7287dc1e88550befb9d7aa3a68832fa8aadea8dea27404baa5534a00065df3d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "415d14bab5896f00db87935d66eb1ace29435105fe8c12d733a29f590fd61305"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.716.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "394a956db13daeb7b61a4f28ded81fa0d5f02ddf56a9bc62f7ef2e38fba055f5"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
