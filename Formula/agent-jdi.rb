class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.656.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "238484d6b8e5d617f7a3c7147022d44ea6f230d2224003723a226b43d2623694"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "c3e442cf5ecfb8f900e9d0634465ef2c920cf92f76ef3fd8a1693e65de91d2d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "921edad95dd5c455ad6bd39084692d73e32bbab4dffcf2fec9e0bab4ca604df5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.656.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf2a27a24a1106738d3228ea8dc4f538493e43414a3497367075f3af595e5491"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
