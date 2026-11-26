class Coppercli < Formula
  desc "CLI tool for PCB milling with GRBL CNC machines, featuring auto-leveling"
  homepage "https://github.com/thomergil/coppercli"
  version "v0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomergil/coppercli/releases/download/v0.6.1/coppercli-v0.6.1-osx-arm64.tar.gz"
      sha256 "7db7fd69e238fee35ee51752f799c9fbec9fa05a8362358672434405153838a1"
    else
      url "https://github.com/thomergil/coppercli/releases/download/v0.6.1/coppercli-v0.6.1-osx-x64.tar.gz"
      sha256 "1b87433c6f48d169fdbedf679c07d3760da6271a29c7778332f032ed63ebc60e"
    end
  end

  on_linux do
    url "https://github.com/thomergil/coppercli/releases/download/v0.6.1/coppercli-v0.6.1-linux-x64.tar.gz"
    sha256 "abd56d8d255276b3de8824a126726ddc35157aa3a804fc9ffc06dfccde196db0"
  end

  def install
    bin.install "coppercli"
  end

  test do
    # The binary should at least show version/help without crashing
    assert_match "coppercli", shell_output("#{bin}/coppercli --help 2>&1", 1)
  end
end
