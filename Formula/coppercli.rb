class Coppercli < Formula
  desc "CLI tool for PCB milling with GRBL CNC machines, featuring auto-leveling"
  homepage "https://github.com/thomergil/coppercli"
  version "v0.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomergil/coppercli/releases/download/v0.6.2/coppercli-v0.6.2-osx-arm64.tar.gz"
      sha256 "06f4753738fcdd213656316608f6456d1f87610a7c1a7512b3c9fad7cbaa9b8f"
    else
      url "https://github.com/thomergil/coppercli/releases/download/v0.6.2/coppercli-v0.6.2-osx-x64.tar.gz"
      sha256 "4b8079055ffb1b3da81d3848a97f227fd789a06e2e9e791fb1721d3d6cc477a3"
    end
  end

  on_linux do
    url "https://github.com/thomergil/coppercli/releases/download/v0.6.2/coppercli-v0.6.2-linux-x64.tar.gz"
    sha256 "3b159fdea0ead16148e80666375d9566ff224d2e5389fac3db93dcd11aa857c5"
  end

  def install
    bin.install "coppercli"
  end

  test do
    # The binary should at least show version/help without crashing
    assert_match "coppercli", shell_output("#{bin}/coppercli --help 2>&1", 1)
  end
end
