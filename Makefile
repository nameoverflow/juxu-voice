GEISHA ?= $(HOME)/.geisha/bin/geisha
export MACOSX_DEPLOYMENT_TARGET := 14.0
export DEVELOPER_DIR ?= /Applications/Xcode.app/Contents/Developer

QWEN_HELPER = build/qwen/release/juxu-qwen-asr
QWEN_SOURCES = helpers/juxu-qwen-asr/Package.swift $(wildcard helpers/juxu-qwen-asr/src/*.swift) $(wildcard helpers/juxu-qwen-asr/src/vendor/*.swift)

.PHONY: check test qwen-helper engine-tarball clean

check:
	$(GEISHA) check

test:
	$(GEISHA) test

qwen-helper: $(QWEN_HELPER)

$(QWEN_HELPER): $(QWEN_SOURCES) scripts/build-qwen-helper.sh
	sh scripts/build-qwen-helper.sh

engine-tarball: qwen-helper
	mkdir -p build/dist
	tar -czf build/dist/juxu-voice-qwen-asr-macos-arm64.tar.gz -C build/qwen/release juxu-qwen-asr mlx.metallib

clean:
	rm -rf build
