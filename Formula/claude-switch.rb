class ClaudeSwitch < Formula
  desc "Switch the Claude desktop app and claude CLI between accounts with one keystroke"
  homepage "https://github.com/samirmehd1yev/claude-switch"
  url "https://github.com/samirmehd1yev/claude-switch/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "e2eeb5348f04ae9f023927a14aa83adf9a109d03ac61125f654fbd1ccf99c86e"
  license "MIT"

  depends_on :macos

  def install
    bin.install "claude-switch"
    pkgshare.install "menubar/ClaudeSwitch.swift"
  end

  def caveats
    <<~EOS
      Build the menu-bar app (⌃⌥⌘S switches accounts) and start it at login:
        claude-switch menubar
      Then name the account you're logged into now:
        claude-switch save main
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-switch version")
  end
end
