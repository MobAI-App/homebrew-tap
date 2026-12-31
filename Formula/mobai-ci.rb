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
  version "0.22.3"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.3/mobai-ci_0.22.3_darwin_arm64.tar.gz"
      sha256 "f74ce59199ea41f7e477ccf48c0f37456d8554708b29dc855664fc93598ea413"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.3/mobai-ci_0.22.3_darwin_amd64.tar.gz"
      sha256 "335567bc678e2d8197634d9d73a79021b83b63dd00bd79f1bff41151db0a8122"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.3/mobai-ci_0.22.3_linux_arm64.tar.gz"
      sha256 "3533db52f8e443b1ae1431ddd89fa5db6bff0b71cafbfc3d1c2baa43d7bcdf20"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.3/mobai-ci_0.22.3_linux_amd64.tar.gz"
      sha256 "ebea62f54944c94fa013a0c56039d07804a30eb6e30c006a291832eceb1094b9"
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
