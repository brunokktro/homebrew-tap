class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.30.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.30.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "c01e5ee78bb304557a5fbfcea39d0d3f9e780489dda70090af7c1150a7aea433"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.30.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "98e0e42c88592b07aeca380ee9a0abfb420af14ee748ee5229d2ae6153f171bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.30.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "7ddb138844c7e036d101d57809c49c89bede342d42cfe1e609cccba5665fed7b"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.30.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "885bfadd6b33d3e84cb8a69f23abb528deb57bf3a0e9cc08bb93f0ab8a9400a9"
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
