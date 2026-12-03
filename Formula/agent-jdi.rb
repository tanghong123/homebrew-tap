class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.603.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "2ec6aa7c9a4cfb0f60d6128b4eb45833ecded77ff50c3ef8919350a0091601ce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "70905f2962efdbd7cfa80e67818def8896307f0241f2c5964a381bb2bc600fab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a4ae916a4040a51877763a35dbfb69c304057f11aaf90c26c76bd399f32a87b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a19b7f4872e83a9c05bd6fef057d68f3e01db0167b958b6bff794d036e406a2"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
