class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.706.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "f8101c27096d5b37e84946fe273bf277e275628c3722c57a0f672751f66f2cef"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "e99e825b111c42af517299d4aba276c059b5a14a18c1eda6389a4a9a4e3465ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e8239f92b34c34b58f29874a94cd3b586759651f2780b2189c9bca9f58320759"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "89af397d9823f8ca757377197b0b109bd7908f82b004c8c6bd7da0bdcc83f74d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
