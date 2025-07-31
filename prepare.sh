if [ "$(grep -oP '(?<=DISTRIB_CODENAME=).*' /etc/lsb-release)" = "noble" ]; then
	sudo apt update
else
	sudo sed -i 's/focal/noble/' /etc/apt/sources.list
	sudo rm -rf /etc/apt/sources.list.d/
	sudo apt-get update
	sudo apt dist-upgrade -y -o DPkg::options::="--force-overwrite"
fi

sleep 1
sudo apt-get install -y git ccache automake flex lzop bison gperf build-essential zip curl zlib1g-dev g++-multilib libxml2-utils bzip2 libbz2-dev libbz2-1.0 libghc-bzlib-dev squashfs-tools pngcrush schedtool dpkg-dev liblz4-tool make optipng maven libssl-dev pwgen libswitch-perl policycoreutils minicom libxml-sax-base-perl libxml-simple-perl bc libc6-dev-i386 libncurses6 libx11-dev lib32z-dev libgl1-mesa-dev xsltproc unzip device-tree-compiler python3
cd /workspaces/ && curl -LJO https://github.com/ZyCromerZ/Clang/releases/download/20.0.0git-20241227-release/Clang-20.0.0git-20241227.tar.gz >> /dev/null
mkdir -p /workspaces/clang
cd /workspaces/ && tar -C clang/ -zxvf Clang-20.0.0git-20241227.tar.gz >> /dev/null

export PATH=/workspaces/clang/bin:$PATH
export ARCH=arm64
export SUBARCH=arm64
export KBUILD_COMPILER_STRING="$(clang --version | head -n 1 | perl -pe 's/\(http.*?\)//gs' | sed -e 's/  */ /g' -e 's/[[:space:]]*$//')"
export KBUILD_BUILD_HOST=Wuxin-Builds
export KBUILD_BUILD_USER=$(echo simulasi2 | tr A-Z a-z)
#make -j$(nproc --all) O=../out ARCH=$ARCH CC=clang tissot_defconfig
#make -j$(nproc --all) O=../out ARCH=$ARCH CC=clang CROSS_COMPILE_ARM32=arm-linux-gnueabi- CROSS_COMPILE=aarch64-linux-gnu- LD=ld.lld LLVM=1 LLVM_IAS=1