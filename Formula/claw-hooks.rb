class ClawHooks < Formula
  desc "Hooks CLI for Claude Code, Cursor, Windsurf, Antigravity, Codex, and Grok"
  homepage "https://github.com/owayo/claw-hooks"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/claw-hooks/releases/download/v26.12.100/claw-hooks-26.12.100-aarch64-apple-darwin.tar.gz"
    sha256 "3ef85a0427fad82801e694b8af02abe0d9f8438b1ff91948d75d87c7957f1be6"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/claw-hooks/releases/download/v26.12.100/claw-hooks-26.12.100-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d34c18eb4253cc899377acf4e2ebb31f161012ad3225c7914b4f7402f6c61698"
    else
      url "https://github.com/owayo/claw-hooks/releases/download/v26.12.100/claw-hooks-26.12.100-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d0ed32ba3788674d15cfc01e33e7ef9224cd656a22b61c6d9015dfb6a76190f"
    end
  end

  def install
    bin.install "claw-hooks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claw-hooks --version")
  end
end
