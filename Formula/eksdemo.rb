class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.19.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.19.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "60343e61aadafb7955679cb69038c9b8f8669140f418d1c8bce36664fccc273d"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.19.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "accb80733b2202656874ba14c5a9122dbe2ff4eb2e20de3ba56e4366f8811d91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.19.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "6d78d5db1ae31b2cec659d5a32cc6dc5486b4715f4cdc2be443c7c284719cf2f"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.19.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "5e85ff57923b9883bda95489ef3fc98234e4223f49c99071ea16e9c7a2cf9af4"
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
