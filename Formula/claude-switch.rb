class ClaudeSwitch < Formula
  desc "Switch the Claude desktop app and claude CLI between accounts with one keystroke"
  homepage "https://github.com/samirmehd1yev/claude-switch"
  url "https://github.com/samirmehd1yev/claude-switch/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "e1c8688c013e4056e332702190e4bc70eb57cc94d1262bcf1a683d81eb0c2d09"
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
