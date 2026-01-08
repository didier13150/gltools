DIRS := glcli glduplicate glimport glpipeline

.PHONY: all build clean test

all: build

configure:
	@for dir in $(DIRS) ; do \
		pushd $${dir} ; make configure ;  popd ;\
	done

build: configure
	@for dir in $(DIRS) ; do \
		pushd $${dir} ; make build ;  popd ; \
	done

clean:
	@for dir in $(DIRS) ; do \
		pushd $${dir} ; make clean ;  popd ; \
	done

lint:
	@for dir in $(DIRS) ; do \
		pushd $${dir} ; make lint ;  popd ; \
	done

test: build
	@for dir in $(DIRS) ; do \
		pushd $${dir} ; make test ;  popd ; \
	done

install:
	@for dir in $(DIRS) ; do \
		pushd $${dir} ; make install ;  popd ; \
	done
