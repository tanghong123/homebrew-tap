class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.737.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "510ba76489d433f1b7503900cae439fbce57b80de71620995354c67f50d28afb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "8a7c465231cd4350dd6d2c8432eb31cc817d495cd5f57904bea5ae6dfb73629f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "92f2170e383e9c54e39a0e2c3fa5fdfd2bff579b764cc48c662983f285263ce0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c0000f4584a2840a2588df39b571cb1b71812a1b563b3be388a425c29a364e2"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
