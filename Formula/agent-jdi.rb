class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.730.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1c0b849256e1a832b52ce2775f9e198eb8debb7163e55d5f3b630597d9ab3e5e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "f00dda7518183654a3759bf9b175f7221fc02a2d17fe950bb1a8bf60ef3da148"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "08ffc4199b6b604da0d74801cecbe3916f3685626f785d44aba29cab7ed13e06"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.730.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a9f67acf1358981188965416cce0aeb22c17f75403d4eeda8134b5944cf64a2"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
