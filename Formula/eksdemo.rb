class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.25.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "e04443b2c4db055b83dfa25d8af63c6be35a19d6f84d490fa9952b5c0589f36c"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "7d81d6b0e2b5d280b4cb724a41fd1778005f7b4b5f53896a73dc44e78f88ac59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "2193f1af5cd20a23a1fcc94c8eeb2d16bb203d9a17a94e3765eeec40cab799e7"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "a556d5fa88ef787f60de3e539ecb44675695ffe9cf1d9ba55271e24c1d1f47b3"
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
