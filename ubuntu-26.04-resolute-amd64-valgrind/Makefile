WD = $(shell pwd)
USERNAME := $(shell docker info | grep Username | xargs | cut -d ' ' -f 2)
TARGET := $(notdir $(WD))
ROOT := $(abspath $(WD)/../Pillow)
IMAGENAME := $(if $(USERNAME),$(USERNAME)/$(TARGET),$(TARGET))
BRANCH := $(shell git rev-parse --abbrev-ref HEAD)

.PHONY: build
build:
	cd .. && docker buildx bake -f $(TARGET)/docker-bake.hcl --load --set valgrind.tags=$(IMAGENAME):$(BRANCH) valgrind

.PHONY: update
update:
	$(MAKE) -C ../manylinux_2_28-wheel-build update
	./update.sh

.PHONY: test
test:
	docker run --rm -e "PILLOW_VALGRIND_TEST=true" -e SPLIT_INDEX -e SPLIT_COUNT -v $(ROOT):/Pillow $(IMAGENAME):$(BRANCH)

.PHONY: push
push:
	docker push $(IMAGENAME):$(BRANCH)

.PHONY: save
save:
	docker save $(IMAGENAME):$(BRANCH) -o image.tar

.PHONY: clean
clean:

.PHONY: shell
shell:
	docker run --rm -it -v $(ROOT):/Pillow $(IMAGENAME):$(BRANCH) /bin/bash

build-dbg:
	docker build -t $(IMAGENAME)-dbg:$(BRANCH) -f Dockerfile-dbg .

dbg:
	docker run --privileged --rm -it -v $(ROOT):/Pillow $(IMAGENAME)-dbg:$(BRANCH)
