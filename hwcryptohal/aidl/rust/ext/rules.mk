LOCAL_DIR := $(GET_LOCAL_DIR)

MODULE := $(LOCAL_DIR)

MODULE_CRATE_NAME := android_hardware_security_see_hwcrypto_ext

MODULE_AIDL_LANGUAGE := rust

MODULE_AIDL_PACKAGE := android/hardware/security/see/hwcrypto/ext

MODULE_DEP_AIDL_VERSION := 1

HWCRYPTO_AIDL_DIR := hardware/interfaces/security/see/hwcrypto/aidl

HWCRYPTO_EXT_AIDL_DIR := device/generic/trusty/custom_vm/memshare_vm/aidl/android/trusty/hwcrypto

MODULE_AIDL_INCLUDES := \
	-I $(HWCRYPTO_AIDL_DIR) \
	-I $(HWCRYPTO_EXT_AIDL_DIR) \

MODULE_AIDL_RUST_DEPS := \
    android_hardware_security_see_hwcrypto \

MODULE_AIDLS := \
    $(HWCRYPTO_EXT_AIDL_DIR)/$(MODULE_AIDL_PACKAGE)/IMemShareContext.aidl \

MODULE_LIBRARY_DEPS := \
    trusty/user/app/sample/hwcryptohal/aidl/rust \

include make/aidl.mk
