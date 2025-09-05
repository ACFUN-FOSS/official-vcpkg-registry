# 获取源代码
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO ACFUN-FOSS/acfun-cloud-emoji-sdk-cxx
    REF "v${VERSION}" # 例如 v1.0.0
    SHA512 dae3eb2cd447656b25ae9428bf2e029190c0c609eaf8837f85b597215b4a0d764406395481d640753487bb35ca5adf74c71c6a569fb52b871449087aac1b4d81
    HEAD_REF main
)


# 配置和构建
vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        # 其他 CMake 选项
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME acfun_cloud_emoji_sdk_cxx CONFIG_PATH share/cmake/acfun_cloud_emoji_sdk_cxx)
vcpkg_copy_pdbs()
vcpkg_install_copyright(FILE_LIST ${SOURCE_PATH}/LICENSE)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
