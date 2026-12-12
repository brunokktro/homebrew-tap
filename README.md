# homebrew-tap

Homebrew formulas for the tools in [brunokktro](https://github.com/brunokktro).

## eksdemo

A maintained fork of `eksdemo`, the easy button for learning, testing and demoing Amazon EKS.
Source and release notes: [brunokktro/eksdemo](https://github.com/brunokktro/eksdemo).

```
brew tap brunokktro/tap
brew trust brunokktro/tap
brew install brunokktro/tap/eksdemo
```

`brew trust` is needed from Homebrew 7 on, which does not load a formula from a third-party tap until you trust
the tap. On an older Homebrew the command does not exist: skip it, or run `brew update` first.

The formula installs `eksctl` from Homebrew when you do not have it.

If you installed the upstream formula from `aws/tap` before, remove it and the `eksctl` it brought from
`weaveworks/tap`, then install. `eksctl` comes back from Homebrew as a dependency:

```
brew uninstall aws/tap/eksdemo
brew uninstall eksctl
brew tap brunokktro/tap
brew trust brunokktro/tap
brew install brunokktro/tap/eksdemo
```

More cases are in the [README of eksdemo](https://github.com/brunokktro/eksdemo#troubleshoot-homebrew-install).
