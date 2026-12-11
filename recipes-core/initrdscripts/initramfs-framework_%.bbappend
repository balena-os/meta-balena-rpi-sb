FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " \
	file://cryptsetup-rpi \
	file://luksroot \
"

do_install:append() {
	install -d ${D}/init.d

	install -m 0755 ${WORKDIR}/cryptsetup-rpi ${D}/init.d/72-cryptsetup
	sed -i -e "s/@@BALENA_NONENC_BOOT_LABEL@@/${BALENA_NONENC_BOOT_LABEL}/g" ${D}/init.d/72-cryptsetup

	# After 75-fsuuidsinit, before 90-rootfs.
	install -m 0755 ${WORKDIR}/luksroot ${D}/init.d/89-luksroot
}

FILES:initramfs-module-cryptsetup:append = " /init.d/89-luksroot"
RDEPENDS:initramfs-module-cryptsetup:append = " os-helpers-otp os-helpers-sb gnupg util-linux-lsblk"

