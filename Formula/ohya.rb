class Ohya < Formula
  desc "Shared local-first memory for coding agents"
  homepage "https://github.com/nibzard/ohya"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nibzard/ohya/releases/download/v0.10.0/ohya_v0.10.0_darwin_arm64.tar.gz"
      sha256 "3a14586d5f2707e0fc69ec0a036410c77bfbea683f5ce15ad01d44f8efc2a646"
    end
    on_intel do
      url "https://github.com/nibzard/ohya/releases/download/v0.10.0/ohya_v0.10.0_darwin_amd64.tar.gz"
      sha256 "8221e77e8bdcddf6b3a8f9b4724212a556e2d10ee902f01c8cee31b93f93b736"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/nibzard/ohya/releases/download/v0.10.0/ohya_v0.10.0_linux_amd64.tar.gz"
    sha256 "1b3e0eedf1e3cbf765c3a46a2a0f00671cf64ff55849a797f81f7e48ae4939da"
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
