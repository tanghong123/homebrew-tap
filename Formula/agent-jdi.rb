class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.597.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "9c0b1ae6816e98ec7f4b84a21974ec8925bff3af71201c9033a15ee93adb7c29"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "bfa1fbd77f8be061e13c87d56087a3acc6dbf37c28e7aa677f12ef3481ddb3d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "41c52e42b91a0929bd607b3dd5a2a5e713bf95c6df4dd9f9eb99738c7b6da3c6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.597.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8dcf9d8c1e1e76d3871aac805bc054067b9c4a76cabe73f2a39f4a9c528d0206"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
