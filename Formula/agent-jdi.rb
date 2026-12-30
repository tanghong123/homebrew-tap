class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.732.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ce202d1d0934c98327dd741373151748a42aa3989df7d4c3afd0d7620060fa48"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "bc9ff780453e94603e0cb69ba756964d19a5304cae821d256cf752f3c54ca2db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "db4bcaf6b4d6aaaf639cd1a9962236f6223a6447b365a7bd75d3a218fb337dfd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "57d99153dd8c7f2776da3d200b4e51fd637f2588a97b4c88580bb67e8d905a15"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
