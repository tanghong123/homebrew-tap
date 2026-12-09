class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.634.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "f78a5aee6e55c7d57b8943d4b62f36b7bc1e1bd9bdff05f132fc304aac1b5c7e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5c8c1bdebd6c121669c6d2ede1ae3495ba64b2862053f349ead2b4435250aa7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7537f4c9e62f89043da40af952cb9b13d623dd1986c8500a59417304aa4b6ad"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b0b456f7fcb928d78d83d78c72d5732628c48452c3ae883d20c6d0675fee15f"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
