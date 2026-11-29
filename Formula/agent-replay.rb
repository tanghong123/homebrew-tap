class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.581.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "141f0efcafcd91c6dd4359963aa2f9da687b17b5484934ad4107dab34278e7ca"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "daf864ef89bdbe35d9e4fbe1b20c73382f3dba6bcf10c379d358feafdbe4a7d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b5fc61d5c23608dec1039e608db228f08bea460f29d3635da9d555045c48e248"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.581.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92a9faede6d28263a9900b76750c720794fc0ec13ccb3fc929baa0e98f5d9259"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
