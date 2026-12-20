class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.688.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "43f628f1c5d5ce628b90d54b1f635feb85cae0067b1664904e4a04f634f33ebb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "95ea547960518445d527312a4b50f583cc47d77d4f47d78b1fc0eb76bf2536b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7daaf9e84d6fd1c36f85a386c44fed948616100a6bb6db7c617b5b2ae52ac476"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.688.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31ad52e991cb2a61e4f4d6d3ebaddfb6800b9b02951379cd28cd252d4d38c7fb"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
