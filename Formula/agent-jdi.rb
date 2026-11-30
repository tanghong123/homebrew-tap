class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.587.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "f54542bf21bb4ff693a0ec4fe359095829ecffb235bd35b32b0f05640a0cfeee"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "e6f87c90128bea5bfdf5125a2d8fb1cf8370c36dbd839a859bd311dbbcbb7d74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "88b7a82a561dfd07c38dfafdc0a53c6bc39919d743266dad7c0c2016c15df9f2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.587.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ada7482d8a03ae4b7f9c1c08b980e76979de7143d9ac9c8445f8788893b5ded4"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
