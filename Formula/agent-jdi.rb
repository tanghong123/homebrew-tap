class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.627.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "7f7373c0a8fe1d161e58ec0f881ac5601935210d9ab859eb937c19bde6202101"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "a9fc8aca77b2da6b964e6d26c8a0e7892eec30e2aa37242fdf5fcb71b97c459b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "168ffe8f10999ab5847304faefdc2b750cfdec1e3d82583a212c1b8f9a9ab250"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b97ec8b3e1032561f4c264557e7aaf23d5417a38bbd9bb565bf7e791c28aa3a"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
