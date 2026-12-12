class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.650.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d4ae830dc86761625f497dd2cdc460550cf0338654b766aaf4fe3e06c7f3d622"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "cda959fac5e87fd46157309c82cc262ef2780fbec9fc695d16383059e5f31e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "240de5863e64fd422e2c3e433e6068d0589c964f1e2031af4de488bbc971c34b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "15eb06fbf081029d9743d7e447d7e61601db97eb6bde03533f2e7a111515ca55"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
