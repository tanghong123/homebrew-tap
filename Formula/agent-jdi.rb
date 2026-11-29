class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.582.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "8696d6786bc64e5cba0c299be085d08a10a626aa553a1270f9e3c0bfed7bf826"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "2b9cc9031f6263763c96232c21211c0c18ab0b6105e49c268f4a6c9957ef6db6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8b200fa0f1d85c3d54256cb274afe824c648f3f86bfe185e5050d110ee6063f1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.582.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a21e5ce06cc340a0e706149a3e547fc23382ff75a335d33cb25032ab7b8d9880"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
