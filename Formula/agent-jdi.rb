class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.709.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "391998975c267f98dac218913d73927e6fc9045b9c5f8ad3417a81aeae861aa7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "723b77273e27fa5635531b08ca7d24b601bbd4f6c173d221c7dbf0de7929d939"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d3ae39d16883e358626a522b07f2f2ccd2a8f80fb6d8aeef61030618b9451c31"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "73db8ed099873d88cc55600d2f4c39fe4abc7adac85e9545ce4c7e8809379f01"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
