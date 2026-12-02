class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.601.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "86730cc2a338def461038bf94aac787aabb5134c88aacf7879dfa9a4d7481434"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "7a41b5919e0c6a95d46af5e620a085f05eae2337fed5acfe5ec0601ac2569fe8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf2c77ff53b2a2648b76593c3dfa866bcc6e9cf1395d97cefc3bcea891101292"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.601.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0fb4d8d81d7bab552d207109dad9a06c41af81d69be890468a86771673aaba7d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
