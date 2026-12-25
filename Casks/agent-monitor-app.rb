cask "agent-monitor-app" do
  version "20261225.303"
  sha256 "261ea1f89d26ff3908ccee222ee7861e8faed5fdf1b6e3896a20c9fbf654a9aa"

  # The app's source is private, so its finished build is on this public tap's Releases, as Crux's is.
  url "https://github.com/tanghong123/homebrew-tap/releases/download/agent-monitor-app-#{version}/agent-monitor-app-#{version}.zip"
  name "Agent Monitor"
  desc "Watch and answer your coding agents' sessions"
  homepage "https://github.com/tanghong123/claude-replay"

  # macOS 26 (Tahoe) is the oldest it runs on.
  depends_on macos: :tahoe

  app "Agent Monitor.app"

  zap trash: "~/Library/Containers/club.annaslife.agentmonitor"

  caveats <<~EOS
    The app needs macOS Tahoe (26) or later. It shows the sessions that Agent Monitor
    itself serves, which is installed apart, on each computer your agents run on:
      brew install tanghong123/tap/agent-monitor
  EOS
end
