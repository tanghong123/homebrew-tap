class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.734.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d22f49eae770411ce842e027202a4904b1f5caa22452f03d7d740dc1aad63ebe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "0567082897f0b9196a755b6e9c9e55109fab68d3e14e6c4439639e106d03207b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "300c661b065f609e78693f31c442a950d9f587328a71e9994f9aa17f598efa0e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dea134785f448946a715d4e878f06d31fb9baca4189531808fd932405b4fc9f3"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
