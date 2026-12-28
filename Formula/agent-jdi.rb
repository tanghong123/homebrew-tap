class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.721.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "8ba8f05787313af0a833f18a3b2b9ac5911445d1c1e8f272feb8c3290d9fccce"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "fc5d3374955e25bdb33ee2ffd536554096afc878eddc5f326abbddc5ea665020"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "258131e3d31798bde3a41c1ea46cbd045dbada8d9479793db99e66498215936f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.721.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45e1b01935a8f2167f01aabc992473790b294a41d7d77ce0276433d3573dfc9c"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
