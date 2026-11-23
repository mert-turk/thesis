MAIN = thesis
BUILD = build
CHAPTERS = chapters


.PHONY: all clean

all:
	mkdir -p $(BUILD)
	mkdir -p $(BUILD)/chapters/introduction
	mkdir -p $(BUILD)/chapters/conclusion
	mkdir -p $(BUILD)/chapters/state-of-the-art
	mkdir -p $(BUILD)/chapters/methodology
	latexmk -pdf \
		-outdir=$(BUILD) \
		$(MAIN).tex

clean:
	latexmk -C -outdir=$(BUILD)
