FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " \
	file://cryptsetup-rpi \
	file://luksroot \
"

do_install:append() {
	install -d ${D}/init.d

	install -m 0755 ${WORKDIR}/cryptsetup-rpi ${D}/init.d/72-cryptsetup
	sed -i -e "s/@@BALENA_NONENC_BOOT_LABEL@@/${BALENA_NONENC_BOOT_LABEL}/g" ${D}/init.d/72-cryptsetup

	# After 74-abroot / 75-fsuuidsinit, before 90-rootfs. Both initramfs images.
	install -m 0755 ${WORKDIR}/luksroot ${D}/init.d/89-luksroot
}

PACKAGES:append = " \
    initramfs-module-luksroot \
"

SUMMARY:initramfs-module-luksroot = "Accept a root UUID only when it is an opened LUKS volume"
RDEPENDS:initramfs-module-luksroot = "${PN}-base os-helpers-logging os-helpers-fs os-helpers-sb"
FILES:initramfs-module-luksroot = "/init.d/89-luksroot"

RDEPENDS:initramfs-module-cryptsetup:append = " os-helpers-otp os-helpers-sb gnupg util-linux-lsblk"
