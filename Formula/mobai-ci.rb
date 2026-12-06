# Formula for mobai-ci: run MobAI mobile UI tests (.mob, .mobflow and Maestro
# flows) on local simulators, emulators and devices, in CI or on a laptop.
#
# Releases ship prebuilt tarballs (the binary plus LICENSE-BINARY.md) and a
# `checksums.txt`, uploaded by `make mobai-ci-publish` in the mobai repo. After
# each release, bump the four release URLs (sed -i "" s/0.10.2/<new>/g) and
# paste the sha256s from:
#   curl -sL https://github.com/MobAI-App/mobai-ci/releases/download/v<version>/checksums.txt
class MobaiCi < Formula
  desc "Run MobAI mobile UI tests on simulators, emulators and devices"
  homepage "https://github.com/MobAI-App/mobai-ci"
  version "0.19.2"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.2/mobai-ci_0.19.2_darwin_arm64.tar.gz"
      sha256 "b1164ef7447ff0bcc22b776279b27a1428d84f30a804afb91b1eeb652757ad7a"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.2/mobai-ci_0.19.2_darwin_amd64.tar.gz"
      sha256 "d7e77526049f0a8b4c708965958398ed7f3fe962e0d6a041a69ba3b16ecd98e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.2/mobai-ci_0.19.2_linux_arm64.tar.gz"
      sha256 "7a2c35911fa3768398201144cd67a38af06f21380cef5b29fb2366ded69bf71a"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.19.2/mobai-ci_0.19.2_linux_amd64.tar.gz"
      sha256 "e3535044fa4e48c3767ac25a4fde7292314c5233bb7c17e068c128c3cb6884a4"
    end
  end

  def install
    bin.install "mobai-ci"
    prefix.install "LICENSE-BINARY.md"
  end

  def caveats
    <<~EOS
      Run a folder of tests on the only connected device or booted simulator:
        mobai-ci test ./flows

      iOS simulators need Xcode; Android needs adb and an emulator or device.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobai-ci --version")
  end
end
