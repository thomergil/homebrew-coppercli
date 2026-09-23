class Coppercli < Formula
  desc "CLI tool for PCB milling with GRBL CNC machines, featuring auto-leveling"
  homepage "https://github.com/thomergil/coppercli"
  version "v0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thomergil/coppercli/releases/download/v0.5.0/coppercli-v0.5.0-osx-arm64.tar.gz"
      sha256 "8e315b36c2608d38e6218b6d1cb05a5fdf79a1dba70fe3b119ebc595fce1a57b"
    else
      url "https://github.com/thomergil/coppercli/releases/download/v0.5.0/coppercli-v0.5.0-osx-x64.tar.gz"
      sha256 "78ce11cad8e213b5e964fc27bd4d1debf3f8d0145bf3c4a361b9d4b3a267a2dc"
    end
  end

  on_linux do
    url "https://github.com/thomergil/coppercli/releases/download/v0.5.0/coppercli-v0.5.0-linux-x64.tar.gz"
    sha256 "58d72ffcb146fde28a5026d4a896dcf224379b29b790b6a53e41af5e96f06f9a"
  end

  def install
    bin.install "coppercli"
  end

  test do
    # The binary should at least show version/help without crashing
    assert_match "coppercli", shell_output("#{bin}/coppercli --help 2>&1", 1)
  end
end
