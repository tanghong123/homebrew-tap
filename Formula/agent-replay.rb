class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.643.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "fa087fa5d129a4795e145dc3ee2c0ce482a463a74683c141408bfcf10f6c40b3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "817b24b66dd15cef95be812b03ba37d58b1c91dda4460de20febce6f0db202a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f11c6715a18587743123ee1a33e607d5921ceadeb32af0006975aafb7e2b9b60"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.643.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18979e1ef15ab761673ed2d348ab5d0473b13ea6986f1d7fb2e0601d7e4049e9"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
