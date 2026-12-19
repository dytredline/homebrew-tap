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
      url "https://vulkill.com/downloads/cli/v1.2.0/vulkill-1.2.0-darwin-arm64.tar.gz"
      sha256 "0ad2be7c106dc095105db51ee05c971400ede2bec3c95e1615b3e046f578e271"
    else
      url "https://vulkill.com/downloads/cli/v1.2.0/vulkill-1.2.0-darwin-amd64.tar.gz"
      sha256 "d1dddcdf0260c8d4cd438a9c7165c765afcd9d2c9c7a2470834159af90dfa267"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://vulkill.com/downloads/cli/v1.2.0/vulkill-1.2.0-linux-arm64.tar.gz"
      sha256 "3106ce46b480503072381f18b57bf9796aaa6cb3058633e9ad64e9e8937a2f54"
    else
      url "https://vulkill.com/downloads/cli/v1.2.0/vulkill-1.2.0-linux-amd64.tar.gz"
      sha256 "9e456776d5ecb01595d8bd12a11134704839c876afac8e00ce73c43e06d3e9e9"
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
