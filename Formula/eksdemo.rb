class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.21.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.21.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "768dfd1594a25127dd164b998d70d339c96df5bdea4496de2d39a761e5ad5692"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.21.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "331d63657957b042ca87d22deaed2e1eda897b9fc5b0e398092ed2df454e6845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.21.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "9d96f357369f02fb59fdf3a5415cf95951cfd10a58fefe49af09c6bf92478273"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.21.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "2968bb8c69603fe2c72d6c35ac7314f05a0c4f1d9fba729a0b44e295ad21a0cf"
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
