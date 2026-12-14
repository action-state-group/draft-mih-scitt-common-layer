# Build the editor's copy of draft-mih-scitt-common-layer from its kramdown-rfc source.
# Toolchain: gem install kramdown-rfc -v 1.7.43 ; python3 -m pip install xml2rfc==3.35.0
# Set DRAFT to the revision being edited (the .md file name without extension).
DRAFT   ?= draft-mih-scitt-common-layer-00
KDRFC   ?= kramdown-rfc
XML2RFC ?= xml2rfc

.PHONY: all rebuild clean idnits
all: $(DRAFT).xml $(DRAFT).txt

$(DRAFT).xml: $(DRAFT).md
	KRAMDOWN_OFFLINE=1 KRAMDOWN_REFCACHEDIR=$(CURDIR)/refcache $(KDRFC) $< > $@

$(DRAFT).txt: $(DRAFT).xml
	$(XML2RFC) --v3 --text $< -o $@

rebuild:
	rm -f $(DRAFT).xml $(DRAFT).txt
	$(MAKE) all

idnits: $(DRAFT).txt
	idnits $<

clean:
	rm -f $(DRAFT).xml $(DRAFT).txt $(DRAFT).html
