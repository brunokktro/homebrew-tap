# homebrew-tap

Homebrew formulas for the tools in [brunokktro](https://github.com/brunokktro).

## eksdemo

A maintained fork of `eksdemo`, the easy button for learning, testing and demoing Amazon EKS.
Source and release notes: [brunokktro/eksdemo](https://github.com/brunokktro/eksdemo).

```
brew tap brunokktro/tap
brew install brunokktro/tap/eksdemo
```

If Homebrew refuses to load the formula from an untrusted tap, trust the tap and install again:

```
brew trust brunokktro/tap
brew install brunokktro/tap/eksdemo
```

If you already installed the upstream formula from `aws/tap`, remove it first, because both formulas provide the
same `eksdemo` binary:

```
brew uninstall aws/tap/eksdemo
```
