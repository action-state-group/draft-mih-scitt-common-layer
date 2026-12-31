# Typed Signed Statements and Cross-Statement References for SCITT

Editor's copy of the Internet-Draft **`draft-mih-scitt-common-layer`**.

The draft specifies how SCITT Signed Statements declare their type, how a statement is identified independently of who signed it, and how one statement references another, so that two correct implementations find each other's statements.

## Status

Individual submission, discussed on the SCITT working group list (scitt@ietf.org). It is not a working group document. **This repository is the editor's working copy; the datatracker holds every submitted revision:** https://datatracker.ietf.org/doc/draft-mih-scitt-common-layer/

If the working group adopts the draft, this repository moves to the working group's GitHub organization.

| Revision | Where |
|---|---|
| -00 (submitted 2026-12-04) | `draft-mih-scitt-common-layer-00.md`, byte-identical to the submitted XML |
| -01 (in review, not submitted) | `draft-mih-scitt-common-layer-01.md`, open pull request |
| next revision | open pull requests |

## How to take part

Per the SCITT chairs' note of 2026-12-14, detailed design discussion for this draft happens here:

- **Issues** for a problem with the text, one issue per problem, citing the section.
- **Pull requests** for proposed text, one change per pull request, with a sign-off (see CONTRIBUTING.md).
- The SCITT list gets one short announcement per revision and any concise proposal the authors bring.

Authors, contributors and acknowledged people are as stated in the draft front matter and its Contributors and Acknowledgments sections.

## Building

Requires [kramdown-rfc](https://github.com/cabo/kramdown-rfc) 1.7.43 and [xml2rfc](https://github.com/ietf-tools/xml2rfc) 3.35.0.

```sh
make                                     # build -00
make DRAFT=draft-mih-scitt-common-layer-01   # build a later revision
make idnits
```
