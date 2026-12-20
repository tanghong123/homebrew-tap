class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.692.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "01c1b42571f75b1a7536851dc40acaac626ddea7229a07a704b79e8a207d9687"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "ab45973dbbb86620077533ad3f9a50e68a3e6110578270291eeba2e78e47db48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2f72e7d4ce7776ae939d4f304e112b7d5c479d31b4b739ed6d2e39bff8d88aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a317690579130f46348ab96eeadb935d057e5d90334f4cb6309987928693755c"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
