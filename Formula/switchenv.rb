class Switchenv < Formula
    desc "CLI tool to manage environment files across multiple projects"
    homepage "https://github.com/reduan2660/switchenv"
    version "0.1.0"
    license "MIT"
  
    on_macos do
      if Hardware::CPU.arm?
        url "https://github.com/reduan2660/switchenv/releases/download/v0.1.0/switchenv-0.1.0-darwin-arm64.tar.gz"
        sha256 "48d93348a8e4161d4c031f2b3a16b65c9411631a2ea22bdb64916c0ec89962fe"
      else
        url "https://github.com/reduan2660/switchenv/releases/download/v0.1.0/switchenv-0.1.0-darwin-amd64.tar.gz"
        sha256 "3916b5d68816d10c2d3dd9902c5a4a4a1f0f4f150e5bad2849116d6498bcb9ac"
      end
    end
  
    on_linux do
      if Hardware::CPU.arm?
        url "https://github.com/reduan2660/switchenv/releases/download/v0.1.0/switchenv-0.1.0-linux-arm64.tar.gz"
        sha256 "7e3220cd66cf50db23de09406c007b253f069538687ef97bc06205ff59f3cbfc"
      else
        url "https://github.com/reduan2660/switchenv/releases/download/v0.1.0/switchenv-0.1.0-linux-amd64.tar.gz"
        sha256 "24b7578e9008a0509b7ed85001229fb8a928246c580ffff903856e386dca687b"
      end
    end
  
    def install
      bin.install "switchenv-darwin-arm64" => "switchenv" if OS.mac? && Hardware::CPU.arm?
      bin.install "switchenv-darwin-amd64" => "switchenv" if OS.mac? && Hardware::CPU.intel?
      bin.install "switchenv-linux-arm64" => "switchenv" if OS.linux? && Hardware::CPU.arm?
      bin.install "switchenv-linux-amd64" => "switchenv" if OS.linux? && Hardware::CPU.intel?
    end
  
    test do
      system "#{bin}/switchenv", "--help"
    end
  end