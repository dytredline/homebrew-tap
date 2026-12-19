# typed: strict
# frozen_string_literal: true

# Official Homebrew formula for VulKill CLI.
class Vulkill < Formula
  desc "Server-backed security scanner CLI with gzip + 3-way parallel batching"
  homepage "https://vulkill.com/cli/"
  version "1.2.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dytredline/vulkill-cli/releases/download/v1.2.0/vulkill-1.2.0-darwin-arm64.tar.gz"
      sha256 "ad79b740d805bc36090643fa02e2569116fd4ab3cd3457e445cd01e3e3d459e9"
    else
      url "https://github.com/dytredline/vulkill-cli/releases/download/v1.2.0/vulkill-1.2.0-darwin-amd64.tar.gz"
      sha256 "2c27922b963abffe9d466136737bc54a5367b7e2b249ff87735cd133d76ba560"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dytredline/vulkill-cli/releases/download/v1.2.0/vulkill-1.2.0-linux-arm64.tar.gz"
      sha256 "f3c962f882045494723732873d4bae044d0003c920831e5fc7872e6a9b2a0b22"
    else
      url "https://github.com/dytredline/vulkill-cli/releases/download/v1.2.0/vulkill-1.2.0-linux-amd64.tar.gz"
      sha256 "04d1e378c7c9a6cdfac8f375d46a4afb5a320e6c8b84333d9e0fb68e29ebb7dc"
    end
  end

  def install
    bin.install "vulkill"
    doc.install "README.md", "RELEASE-SECURITY.md"
  end

  def caveats
    <<~EOS
      VulKill CLI 1.2.0 supports gzip batching + 3-way parallel scanning (--concurrency 3)
      for fast full-repository scans with package-lock.json coverage up to 2 MiB.
      Configure your API key securely via stdin:
        vulkill auth login --apikey-stdin
    EOS
  end

  test do
    output = shell_output("#{bin}/vulkill --json version")
    assert_match '"version":"1.2.0"', output
  end
end
