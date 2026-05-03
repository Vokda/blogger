# Use Bash shell expansion
SHELL=/bin/bash
#The program that you use for viewing pdf files
PDFVIEWER = qpdfview
TEXMAINFILE := $(wildcard *.tex)
# Name that you would like for your resulting pdf file, without extension.
# Defaults to $(TEXMAINFILE) with .pdf as extension
# Use make's builtin functions to avoid invoking the shell (avoids "basename: missing operand")
BASENAME := $(basename $(notdir $(TEXMAINFILE)))
# For compatibility with the rest of this Makefile
PDFNAME := $(BASENAME)
#Location of latexmk binary
MKLATEX = latex2html 
#Options to latexmk, should need to be changed
MKLATEXOPTS = -no_navigation

OUTDIR := $(BASENAME)
include vars.mk

all: $(OUTDIR)/index.html

$(OUTDIR)/index.html: $(TEXMAINFILE)
	CHILD_LINE='' $(MKLATEX) $(MKLATEXOPTS) $<

# Deploy target: create destination dir and copy the generated index.html there
# and remove the header and footer added by latex2html, leaving only the content of the <body> tag
deploy: $(OUTDIR)/index.html
	echo '<div>' > "$(OUTDIR)/tmp.html"
	perl chomp.pl "$(OUTDIR)/index.html" >> "$(OUTDIR)/tmp.html"
	echo '</div>' >> "$(OUTDIR)/tmp.html"
	cp "$(OUTDIR)/tmp.html" "$(PUBLIC_DIR)/$(BASENAME).html"

.PHONY: all view clean deploy

view: $(PDFNAME).pdf
	$(PDFVIEWER) $(PDFNAME).pdf &

clean:
	rm -f $(PDFNAME).pdf settings.aux aux/*
