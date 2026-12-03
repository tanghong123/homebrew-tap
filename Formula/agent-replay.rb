class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.603.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "147c11d7f811ef5b84946494b4c600dcea5794f920ef9c4a2fd8702d440a5803"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "fd73187859ab7e6e6e73dd877804a0dd95a458f199e39c723ad0b83ac1146ea9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ba78735485f242be60b50158c639c4c0b5be0d1aa111d24e29c3b7172f08bcf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2a43979337c881b9b986b7426bc2a71c271cbf56af1133759cdf66475cf61900"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
