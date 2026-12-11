# The users recipe allocates group GIDs up to 90000 (GROUPADD_PARAM:
# -g 90000 ai), above shadow's default GID_MAX 60000.  Extend the range
# for automatic gid selection so it covers the allocated groups.
do_install_append_class-target() {
	if grep -q '^[#[:space:]]*GID_MAX[[:space:]]' ${D}${sysconfdir}/login.defs; then
		sed -i 's/^[#[:space:]]*GID_MAX[[:space:]].*/GID_MAX\t\t\t99999/' ${D}${sysconfdir}/login.defs
	else
		printf 'GID_MAX\t\t\t99999\n' >> ${D}${sysconfdir}/login.defs
	fi
}
