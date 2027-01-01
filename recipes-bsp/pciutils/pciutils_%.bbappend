# pciutils pulls udev (systemd, which is MACHINE_ARCH) into its recipe sysroot,
# so its hashes vary with the machine: keep its stamps and packages per-machine
# instead of the shared ${TUNE_PKGARCH} arch.
PACKAGE_ARCH = "${MACHINE_ARCH}"