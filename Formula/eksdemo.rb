class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.22.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.22.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "4055fc5dcbe4a84ce434b8ed1dc699e0e8128b9148a235f7aca238a973de3c1e"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.22.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "cabe3b3440d6706c3e1a9147cbf9686a5d423aaec1e89fec2be8a907fefd387f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.22.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "d987e2bb5507edd84f400142c9c9f3d411690f12a745b2c1619b1164eac196e7"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.22.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "52ad47dc6c9d92d1a39ee29652a918385214ad845c4fb15a0161a4a79f8fd6ce"
    end
  end

  def install
    bin.install "eksdemo"
    bash_completion.install "completions/eksdemo.bash" => "eksdemo"
    zsh_completion.install "completions/eksdemo.zsh" => "_eksdemo"
    fish_completion.install "completions/eksdemo.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eksdemo version")
  end
end
