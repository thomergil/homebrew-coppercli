class Coppercli < Formula
  desc "CLI tool for PCB milling with GRBL CNC machines, featuring auto-leveling"
  homepage "https://github.com/thomergil/coppercli"
  version "v0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomergil/coppercli/releases/download/v0.5.2/coppercli-v0.5.2-osx-arm64.tar.gz"
      sha256 "871254725617e70c46096dd6c6bde9aae5e1465ce3fa675a4ec107abfe587f42"
    else
      url "https://github.com/thomergil/coppercli/releases/download/v0.5.2/coppercli-v0.5.2-osx-x64.tar.gz"
      sha256 "bf1693a9152a5341352d02102ca0c48e0d796c79667f336aaf444649304c0754"
    end
  end

  on_linux do
    url "https://github.com/thomergil/coppercli/releases/download/v0.5.2/coppercli-v0.5.2-linux-x64.tar.gz"
    sha256 "fca01ebf9e018e1ca22c722fd4e2c47d8c7dcc809a8206344bbd25bd0eb470b3"
  end

  def install
    bin.install "coppercli"
  end

  test do
    # The binary should at least show version/help without crashing
    assert_match "coppercli", shell_output("#{bin}/coppercli --help 2>&1", 1)
  end
end
