FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

RDEPENDS:${PN}:class-target += "users"

do_install:append() {
	# Add mountpoint for shared binaries
	mkdir ${D}/runtime

	# Relax umask from 022 to 002 so files stay group-writable in the
	# shared group trees (login and interactive shells).
	sed -i 's/^umask 022$/umask 002/' \
		${D}${sysconfdir}/profile \
		${D}${sysconfdir}/skel/.bashrc
}
