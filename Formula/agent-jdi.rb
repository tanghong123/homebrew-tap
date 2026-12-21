class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.693.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "c6ffe0c0e8a77f6b523fc5eeabd4e7359d4df7f84e77ea9c3c83b9142d9133d9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "9ef4046f1033c47d52f818f3c0d93f7609efae985d7f294b75a528b1712151e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2c81d94c8e52d519ce146d7b003e9cd8ae76fae0cff5ab19bf837b0aa63be37"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.693.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c73fb283686677930ae49134f79016a54400c3472faabe631ecdeba7ea4c4b1"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
