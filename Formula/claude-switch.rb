class ClaudeSwitch < Formula
  desc "Switch the Claude desktop app and claude CLI between accounts with one keystroke"
  homepage "https://github.com/samirmehd1yev/claude-switch"
  url "https://github.com/samirmehd1yev/claude-switch/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "487bc399992704e106528f5577440b0ffbb784ba704d0a7a3c1eb08867fb1042"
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
