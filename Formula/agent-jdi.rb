class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.580.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a4ad21e6b8d5d37f8e4c22c0bd78ad65340cfc9fbe85951ba6eda70382587a5b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "abc3bb35ef0182cf24d1675e214ffe58e1d7f506c0cc34ad300b804aedbac47f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5515269d32f32dda85f2b492a6adf948ec61284e1bd68ad3e09a1877597aa216"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.580.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b3a42b248b6ec820ce0d347fcaf244fbb13b2e738257d001611a1d927058b52"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
