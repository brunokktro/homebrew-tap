class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.25.1"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.1/eksdemo_Darwin_arm64.tar.gz"
      sha256 "b27a4829c186db175ca69d6d8c20f53d63c751b0633df82d178d0dcb6a4291c0"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.1/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "58426db3092fb31e4481637ab9544d8900c665b6f4d9fad29812be6f238df699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.1/eksdemo_Linux_arm64.tar.gz"
      sha256 "b26f3748de937de5c74e2d3df9acb5780e6acc54cf0880b709aa1cd346ae9e2f"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.1/eksdemo_Linux_x86_64.tar.gz"
      sha256 "02b0b06b36dd9e3edfa07149b48df89d44bba2a2927e3bd2ab0d715ccc95aec1"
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
