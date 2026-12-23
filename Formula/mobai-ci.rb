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
  version "0.22.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.0/mobai-ci_0.22.0_darwin_arm64.tar.gz"
      sha256 "d7fc812cf1d65fc706cfb97160f30a9e7753c1ce1b3a947e14eb2e82fecc1ebc"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.0/mobai-ci_0.22.0_darwin_amd64.tar.gz"
      sha256 "ffbe683ffaa9035c4493b13fada0d794d9af97248f584cad0001a7573ccd2d27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.0/mobai-ci_0.22.0_linux_arm64.tar.gz"
      sha256 "4ffd4563635f953c8644ab500a4b1336003373f00426ce70833b8a29ab77635d"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.22.0/mobai-ci_0.22.0_linux_amd64.tar.gz"
      sha256 "d3d37c7940f955f3cd5786e7ee0cf4bedbc443c7403a0f11af092f173e6a3a70"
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
