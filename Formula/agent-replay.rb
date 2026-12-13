class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.654.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "cab8e799334f807fa28b1f806c4f3139eace6ed9c711eca81f194db96b4c5c4e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "27d88628a9101e8ca4bb481b596cec3d9ecdb62e76f54c44144eadb488eba14f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b3e13f90ed16b8f09a65d46eecc14fe57c5b0902452757307dac0f4e5d3de1c5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.654.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1f6c252563207b9d3afc08178801a56a975220eaf5faee65a3fc21e6af17c19"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
