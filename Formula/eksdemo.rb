class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.24.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.24.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "4b66e33b3ea2430e5c534405d6e178050a34b22467b4ef0547864ceef8f12a24"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.24.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "20e91f2163b27d67ef89794079e80d36e761506e8a5183c48aff88651a509fe3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.24.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "0d78a46d1035a4ae3659f00eadd8da7c410e0a65e4395983fd3d719806cc9af3"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.24.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "7cd393345ae63ede675cd129b10008aad96b66718d4e6b8afc49a91e80f7af65"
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
