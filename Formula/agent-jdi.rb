class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.704.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "67ebcd23c739a66377c87065aad946f70fd0ce5461078ea24d67e3ae1b711677"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "79ec7750ac323bcba1ecbe09fce636892189da7c7d6fd90b2622d8682b121c58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdc7a9e9501654709bf9dad0a61936aa6aa6664559057dca9f97f26451e9e2dc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.704.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1e2758a7a0752ab5d29b76cb0fbb18259abb1484da8858f0355027af938f857"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
