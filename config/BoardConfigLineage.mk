# SPDX-FileCopyrightText: 2017-2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

# Recovery
BOARD_USES_FULL_RECOVERY_IMAGE ?= true

# CYC-6283 experimental Bucket A: disable Lineage SDK & dexpreopt check for omitted org.lineageos.platform
TARGET_DISABLE_LINEAGE_SDK := true
DISABLE_DEXPREOPT_CHECK := true

include vendor/lineage/config/BoardConfigKernel.mk

ifeq ($(BOARD_USES_QCOM_HARDWARE),true)
    include hardware/qcom-caf/common/BoardConfigQcom.mk
endif

include vendor/lineage/config/BoardConfigSoong.mk
