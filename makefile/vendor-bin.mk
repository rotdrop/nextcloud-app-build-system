# Opt-in shared Composer tool environments. Include after setup.mk.
ifndef _APP_BUILD_VENDOR_BIN_INCLUDED
_APP_BUILD_VENDOR_BIN_INCLUDED := 1

SHARED_VENDOR_BIN ?= 0

ifeq ($(SHARED_VENDOR_BIN),1)
SHARED_VENDOR_BIN_DIR ?= $(ABSBUILDDIR)/vendor-bin
_SHARED_VENDOR_BIN_PATCHES := $(shell find -L "$(DEV_LIB_DIR)/patches" \( -type d -o -type f -name '*.patch' \))
ifneq ($(.SHELLSTATUS),0)
$(error Cannot read shared Composer patches under $(DEV_LIB_DIR)/patches)
endif

define _shared_vendor_bin
_SHARED_$(1)_DIR := $$(SHARED_VENDOR_BIN_DIR)/$(2)
_SHARED_$(1)_OUTPUT := $$(_SHARED_$(1)_DIR)/vendor/$(3)
$$(_SHARED_$(1)_DIR)/.installed: $$(DEV_LIB_DIR)/vendor-bin/$(2)/composer.json $$(wildcard $$(DEV_LIB_DIR)/vendor-bin/$(2)/composer.lock) $$(_SHARED_VENDOR_BIN_PATCHES) $$(DEV_LIB_DIR)/scripts/install-vendor-bin.sh
	APP_COMPOSER="$$(COMPOSER)" sh "$$(DEV_LIB_DIR)/scripts/install-vendor-bin.sh" "$$(DEV_LIB_DIR)" "$$(SHARED_VENDOR_BIN_DIR)" "$(2)" "$(3)" $$(filter-out --no-dev,$$(COMPOSER_OPTIONS))

$$(_SHARED_$(1)_OUTPUT): $$(_SHARED_$(1)_DIR)/.installed
	@test $(if $(filter autoload.php,$(3)),-f,-x) "$$@" || APP_COMPOSER="$$(COMPOSER)" sh "$$(DEV_LIB_DIR)/scripts/install-vendor-bin.sh" "$$(DEV_LIB_DIR)" "$$(SHARED_VENDOR_BIN_DIR)" "$(2)" "$(3)" $$(filter-out --no-dev,$$(COMPOSER_OPTIONS))
endef

$(eval $(call _shared_vendor_bin,PHPCS,phpcs,bin/phpcs))
$(eval $(call _shared_vendor_bin,PHPMD,phpmd,bin/phpmd))
$(eval $(call _shared_vendor_bin,PHP_SCOPER,php-scoper,bin/php-scoper))
$(eval $(call _shared_vendor_bin,PHPUNIT,phpunit,bin/phpunit))
$(eval $(call _shared_vendor_bin,PHING,phing,bin/phing))
$(eval $(call _shared_vendor_bin,OPENAPI_EXTRACTOR,openapi-extractor,bin/generate-spec))
$(eval $(call _shared_vendor_bin,PHP_CS_FIXER,cs-fixer,bin/php-cs-fixer))
$(eval $(call _shared_vendor_bin,TS_TYPES,php-to-typescript,autoload.php))

PHPUNIT ?= $(_SHARED_PHPUNIT_OUTPUT)
PHPCS ?= $(_SHARED_PHPCS_OUTPUT)
PHPMD ?= $(_SHARED_PHPMD_OUTPUT)
PHP_SCOPER ?= $(_SHARED_PHP_SCOPER_OUTPUT)
PHING ?= $(_SHARED_PHING_OUTPUT)
OPENAPI_EXTRACTOR ?= $(_SHARED_OPENAPI_EXTRACTOR_OUTPUT)
PHP_CS_FIXER ?= $(_SHARED_PHP_CS_FIXER_OUTPUT)

shared-vendor-bin: $(_SHARED_PHPUNIT_OUTPUT) $(_SHARED_PHPCS_OUTPUT) $(_SHARED_PHPMD_OUTPUT) $(_SHARED_PHP_SCOPER_OUTPUT) $(_SHARED_PHING_OUTPUT) $(_SHARED_OPENAPI_EXTRACTOR_OUTPUT) $(_SHARED_PHP_CS_FIXER_OUTPUT) $(_SHARED_TS_TYPES_OUTPUT) ## Install all shared PHP development tools
.PHONY: shared-vendor-bin
endif

endif
