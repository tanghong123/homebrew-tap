class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.710.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "beb69e0e4ac411f2d97394e31db6f9fc09e6ec66bdfd31eed46cb93909b0abc3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "302f41a9cf287711012c05592cef0ca289752a94244a3d84a9503b9f72236564"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "234069d65e63006d4f0692f6ba4e849c3da6021b4db48d893283fb0c67bffd54"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7ae52ea0865ebbad6c72b1c955f2578db0f7393d6d53df35b25c4355806fd5f9"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
