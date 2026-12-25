class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.27.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.27.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "ee4aebdc3acefe71842ce3849f72ac0fa3dc3f50238b24b6a6cbb0fc2e802152"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.27.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "30b71c7bc77250509f7ac6f689544c87f7e69ed4e5ee84c263ce63ad8a6328c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.27.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "d1822f5a66f3b332943c46fa0d294be3733da729028ef980daa1b5e5a0f93708"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.27.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "3019324b6d1e562320b09441fd7764783084794dd4c2506f6ed64b2365840148"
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
