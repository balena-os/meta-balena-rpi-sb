PACKAGE_INSTALL:append = " initramfs-module-kexec-pi4-fwgpio"
PACKAGE_INSTALL:append = "${@oe.utils.conditional('SIGN_API','','',' initramfs-module-luksroot',d)}"
IMAGE_ROOTFS_MAXSIZE = "65536"
IMAGE_ROOTFS_MAXSIZE:raspberrypi4-64 = "65536"
