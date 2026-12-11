class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.644.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "bc3783e028e42169d149d1ad912433b1a94f6e9e85c909fc9c597072fc1a31dc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "d66d18c106c618813f73dde971c63872b88eae8b7ece6b3f0f484a9b88be48b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5886faad59bb1bedba9b08a3b6dc90f49084d3700f6b3f33a32e2ba93afa7f3a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af9a54681837826c6181bd54ca92527206891643ca3af6218342e1969299b3ab"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
