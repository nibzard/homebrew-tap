class Ohya < Formula
  desc "Shared local-first memory for coding agents"
  homepage "https://github.com/nibzard/ohya"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nibzard/ohya/releases/download/v0.9.0/ohya_v0.9.0_darwin_arm64.tar.gz"
      sha256 "946b1e71bc4220764efd98f19a827f618d6387292fffa89bcbe0be9ed309bf3e"
    end
    on_intel do
      url "https://github.com/nibzard/ohya/releases/download/v0.9.0/ohya_v0.9.0_darwin_amd64.tar.gz"
      sha256 "38e65d913c282b2e41d44a367aa53b76d7caad217726141ca0c637441ad33612"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/nibzard/ohya/releases/download/v0.9.0/ohya_v0.9.0_linux_amd64.tar.gz"
    sha256 "0ad3586eb8736c99a20beb076315c355290ec6b4d08a68d9a853e57b2df66ee1"
  end

  def install
    bin.install "ohya"
  end

  def caveats
    <<~EOS
      Run ohya setup to configure memory and installed agents.
      Run ohya uninstall before brew uninstall to remove owned integrations.
      Memory, credentials, and recovery points are preserved.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ohya version")
    system "#{bin}/ohya", "setup", "--dry-run", "--no-agents", "--no-service", "--no-modify-path", "--state", testpath/"state"
  end
end
