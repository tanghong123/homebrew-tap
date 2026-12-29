cask "agent-monitor-app" do
  version "20261229.1329"
  sha256 "9924aeb2665a7a7d265fb814f4f6bd4ffc7d0a02cdddf3dd5e6e4742853197fc"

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
