class Coppercli < Formula
  desc "CLI tool for PCB milling with GRBL CNC machines, featuring auto-leveling"
  homepage "https://github.com/thomergil/coppercli"
  version "v0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomergil/coppercli/releases/download/v0.6.0/coppercli-v0.6.0-osx-arm64.tar.gz"
      sha256 "87b958e8007616adf6ceaccd98783f891af3503122c3d1da5c2ae4f15ceaf268"
    else
      url "https://github.com/thomergil/coppercli/releases/download/v0.6.0/coppercli-v0.6.0-osx-x64.tar.gz"
      sha256 "a1f33a4870b99040c1b7917dd4b8536ede6cef1f152aac3ee916f85d339b7dd0"
    end
  end

  on_linux do
    url "https://github.com/thomergil/coppercli/releases/download/v0.6.0/coppercli-v0.6.0-linux-x64.tar.gz"
    sha256 "0b450a4cdd7a7564d0c41d8e44e930fe68707b26a1cb7d9d1f0f2a061b3ba290"
  end

  def install
    bin.install "coppercli"
  end

  test do
    # The binary should at least show version/help without crashing
    assert_match "coppercli", shell_output("#{bin}/coppercli --help 2>&1", 1)
  end
end
