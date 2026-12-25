class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.711.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "7f2df28cf32a15a7c8fedd8336c8383234307164b8e49df96a8747cc9effd458"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "4b99a0c74a6e857ea4ce8393c865798578ee87c46a346e7dd1fd0c98777947f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec6ccfa0718cca7630ab4015156100536c9b8debdab21996334f742e41e7e347"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e4ef44cdc489832da7f506dc7575284ec6d614552e4b246d8ec5b169cb913fe"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
