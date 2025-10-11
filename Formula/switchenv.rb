class Switchenv < Formula
    desc "CLI tool to manage environment files across multiple projects"
    homepage "https://github.com/reduan2660/switchenv"
    url "https://github.com/reduan2660/switchenv/archive/refs/tags/v0.1.0.tar.gz"
    sha256 "e6a169b4abd8e03b6fc00a3f35f18f710fb8d944c35df7f442f26ce848a39f70"
    license "MIT"
  
    depends_on "go" => :build
  
    def install
      system "go", "build", *std_go_args(ldflags: "-s -w")
    end
  
    test do
      system "#{bin}/switchenv", "--help"
    end
  end
  
  