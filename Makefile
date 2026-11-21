MAIN = thesis
BUILD = build

.PHONY: all clean

all:
	mkdir -p $(BUILD)
	latexmk -pdf \
		-outdir=$(BUILD) \
		$(MAIN).tex

clean:
	latexmk -C -outdir=$(BUILD)
