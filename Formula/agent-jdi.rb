class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.643.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "559960023341690f37a52e126f68f116989d195d9dfbcd39794bfbcc7c21e3cc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5bc7b1896ff9ba38ba5f5802f1521ae6657712438d4f00211450a1251916b214"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "656e9de1259aa7e7294dfae0e0fb2638dca4da43c2302b54b37e8d60da4dcd4f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a5af9b234ea73cfadeea44eb2f7fa0a754b18b4fd7a5bfda977f28dd2b81916"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
