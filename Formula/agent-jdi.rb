class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.628.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "54749d2bb4d44c3013c41ee4f4844e2c66a35153bc88f2f3f8db953180040c2b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5e75f41036c8d9e1541a0a76482c4797e1a65351b791685228f12a173161794b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce4804ad62cbc9fa157fd5576b45bcfc13d726609d072ef7d304e613f64dd1e8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5039fb48fa10ac6d954e2abcaa37da36a1bd64d4f4b0e19519590ae8445ff3ba"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
