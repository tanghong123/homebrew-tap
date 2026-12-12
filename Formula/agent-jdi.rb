class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.652.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "2e89da4af346fd8665871d23c43e5c4268c0899a2c5af7d373495dd087efc705"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "51e48e3b85132f85b9ec3b087433ec28d9fde3ccddea3b0727037d77bb4c2f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "742962b0cde736cf8aaac167d0993240cc6ddf71dfc50cfd1f20c5a10736e90e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0fa261aafc1841949c7125159ddeea6d17260b58e1c9f0dd79363b45fa4f1822"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
