LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := CyclonExpWithoutOverlayRemounter
LOCAL_MODULE_CLASS := ETC
LOCAL_UNINSTALLABLE_MODULE := true
LOCAL_OVERRIDES_MODULES := overlay_remounter
include $(BUILD_SYSTEM)/base_rules.mk
$(LOCAL_BUILT_MODULE):
	@mkdir -p $(dir $@)
	@touch $@
