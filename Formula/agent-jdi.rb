class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.638.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "b432975858f54b915509caa5d2566cf82a69e0bd1dff7957d6fad4df5004db63"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "0e876f3b89ac3363c41fd48b9b836317a6506d31d84ea8366564b1092e2f8a4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c644ea3996a0a52476cabc0cd412fbffa92da8ca790b8efa07e1bae0501f1c67"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "73b15049436bb492f50519ec848f45bc7002de5d99a8615187405d7308f4ac60"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
