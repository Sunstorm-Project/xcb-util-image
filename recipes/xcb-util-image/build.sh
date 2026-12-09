PKG_CODE="SSTxcbi"
VERSION="0.4.1"
URL="https://xorg.freedesktop.org/archive/individual/lib/xcb-util-image-0.4.1.tar.xz"
SHA256="ccad8ee5dadb1271fd4727ad14d9bd77a64e505608766c4e98267d9aede40d3d"

build_xcb_util_image() {
    banner "Building: xcb-util-image ${VERSION}"
    local staging_destination="${STAGING}/xcb-util-image"
    rm -rf "$staging_destination" "${WORK}/xcb-util-image-${VERSION}"

    ensure_deps xcb-util-image

    download "${URL}" "${SOURCES}/xcb-util-image-${VERSION}.tar.xz"
    verify_sha256 "${SOURCES}/xcb-util-image-${VERSION}.tar.xz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/xcb-util-image-${VERSION}.tar.xz"

    std_cross_build xcb-util-image "${WORK}/xcb-util-image-${VERSION}" "$staging_destination" \
        --disable-static \
        XORG_MACROS_CFLAGS=" " \
        XORG_MACROS_LIBS=" "

    cp -rP "${staging_destination}${PREFIX}/lib"/libxcb-image.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -r  "${staging_destination}${PREFIX}/include"/* "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig"
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/xcb-image.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/xcb-util-image"
}
