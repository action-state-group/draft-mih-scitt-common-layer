---
title: "Typed Signed Statements and Cross-Statement References for SCITT"
abbrev: "SCITT Common Layer"
docname: draft-mih-scitt-common-layer-01
date: 2026-12-23
category: info
submissiontype: IETF
ipr: trust200902
area: "Security"
keyword:
 - SCITT
 - Signed Statement
 - reference
stand_alone: yes
pi: {toc: "yes", sortrefs: "yes", symrefs: "yes"}

author:
 - name: Steven Mih
   org: Action State Group
   email: spec@actionstate.ai
 - name: Laurent Lemonnier
   org: iSoluce
   email: laurent@isoluce.net
 - name: Shameer Thaha
   email: shameerthaha@gmail.com
 - name: Ravish Malhotra
   email: ravish.oar@gmail.com

normative:
  RFC9052:
    title: "CBOR Object Signing and Encryption (COSE): Structures and Process"
    author:
      - name: J. Schaad
    seriesinfo: {STD: 96, RFC: 9052}
    target: https://www.rfc-editor.org/info/rfc9052
    date: 2022-08
  RFC8949:
    title: "Concise Binary Object Representation (CBOR)"
    author:
      - name: C. Bormann
      - name: P. Hoffman
    seriesinfo: {STD: 94, RFC: 8949}
    target: https://www.rfc-editor.org/info/rfc8949
    date: 2020-12
  RFC9943:
    title: "An Architecture for Trustworthy and Transparent Digital Supply Chains"
    author:
      - name: H. Birkholz
      - name: A. Delignat-Lavaud
      - name: C. Fournet
      - name: Y. Deshpande
      - name: S. Lasker
    seriesinfo: {RFC: 9943}
    target: https://www.rfc-editor.org/info/rfc9943
    date: 2026-06

informative:
  RFC9334:
    title: "Remote ATtestation procedureS (RATS) Architecture"
    author:
      - name: H. Birkholz
      - name: D. Thaler
      - name: M. Richardson
      - name: N. Smith
      - name: W. Pan
    seriesinfo: {RFC: 9334}
    target: https://www.rfc-editor.org/info/rfc9334
    date: 2023-01
  CCF:
    title: "CCF Profile for COSE Receipts"
    author:
      - name: Henk Birkholz
      - name: Antoine Delignat-Lavaud
      - name: Cedric Fournet
      - name: Amaury Chamayou
    seriesinfo: {Internet-Draft: draft-ietf-scitt-receipts-ccf-profile-06}
    date: 2026-10
  MMR:
    title: "COSE Receipts for MMRs"
    author:
      - name: Robin Bryce
      - name: Jon Geater
    seriesinfo: {Internet-Draft: draft-ietf-scitt-receipts-mmr-profile-01}
    date: 2026-11
  TMIF:
    title: "A SCITT Profile for Falsifiable System Transparency and Software Provenance"
    author:
      - name: Ben Laurie
      - name: Ankur Mathur
      - name: Tiziano Santoro
      - name: Pauline Anthonysamy
      - name: Sarah de Haas
    seriesinfo: {Internet-Draft: draft-laurie-scitt-tmif-profile-00}
    date: 2026-11
  CHARTER:
    title: "Supply Chain Integrity, Transparency, and Trust (scitt) charter, revision 01"
    author:
      - org: IETF
    target: https://datatracker.ietf.org/doc/charter-ietf-scitt/01/
    date: 2026-03
  SLIDES-127-ID:
    title: "IETF 127 SCITT Working Group SF (slide N = PDF page N)"
    author:
      - org: IETF SCITT Working Group
    target: https://datatracker.ietf.org/meeting/127/materials/slides-127-scitt-ietf-127-scitt-working-group-sf-00
    date: 2026-11
  STMT-ID:
    title: "Requirements and Test Cases for Identifying SCITT Signed Statements"
    author:
      - name: Konrad Gruszka
    seriesinfo: {Internet-Draft: draft-gruszka-scitt-statement-identification-05}
    date: 2026-11
  STMT-ID-CASES:
    title: "Statement identification test package for Open Issues 4 and 9, folder docs/scitt/statement_identification/package"
    author:
      - name: Konrad Gruszka
    target: https://github.com/b7n0de/proofbundle/tree/d6772f582730a5184d99d34c8dc6fe79bdd03a99
    date: 2026-12-03
  OBJ-BIND:
    title: "SCITT Statement Relationship and Protected Object Binding"
    author:
      - name: Nobuo Aoki
    seriesinfo: {Internet-Draft: draft-nobuo-scitt-protected-object-binding-00}
    date: 2026-07
  CPB:
    title: "Canonicalization Declaration for SCITT Signed Statements"
    author:
      - name: Steven Mih
      - name: Anton Sokolov
    seriesinfo: {Internet-Draft: draft-mih-sokolov-scitt-payload-binding-06}
    date: 2026-10
  DET-ENC:
    title: "Deterministic Encodings for COSE"
    author:
      - name: Steven Mih
      - name: Anton Sokolov
    seriesinfo: {Internet-Draft: draft-mih-sokolov-cose-deterministic-encodings-04}
    date: 2026-11
  AEE:
    title: "Agent Execution Evidence: A SCITT Profile for Verifiable Records of AI Agent Runs"
    author:
      - name: Shameer Thaha
      - name: Shaibi Shamsudeen
    seriesinfo: {Internet-Draft: draft-thaha-scitt-agent-execution-evidence-03}
    date: 2026-12
  AAC:
    title: "An Agent Action Capsule Profile for SCITT"
    author:
      - name: Steven Mih
    seriesinfo: {Internet-Draft: draft-mih-scitt-agent-action-capsule-06}
    date: 2026-11
  COMPOSITION:
    title: "Agent Accountability: Composition and Conformance"
    author:
      - name: Steven Mih
      - name: Tom Sato
      - name: Iman Schrock
      - name: Songbo Bu
      - name: Anton Sokolov
    seriesinfo: {Internet-Draft: draft-mih-sato-agent-accountability-composition-02}
    date: 2026-11
  CEG:
    title: "Signed Attestation Rows of the CIRIS Epistemic Grammar and Their Relationship to SCITT"
    author:
      - name: Eric Moore
    seriesinfo: {Internet-Draft: draft-moore-scitt-ciris-ceg-04}
    date: 2026-11
  VERDICT:
    title: "Verdict Records: Results on Claims that Cite Receipts as Evidence"
    author:
      - name: Darren Wright
    seriesinfo: {Internet-Draft: draft-wright-verdict-record-05}
    date: 2026-12
  CED-CORE:
    title: "Spend Receipts and Payment Rail Reconciliation for AI Agents"
    author:
      - name: Emek Can Doğru
    seriesinfo: {Internet-Draft: draft-dogru-cedulon-core-06}
    date: 2026-11
  CED-DEC:
    title: "Cedulon Decision Profile: Reconciling an Agent's Decisions Against Its Effects"
    author:
      - name: Emek Can Doğru
    seriesinfo: {Internet-Draft: draft-dogru-cedulon-decision-profile-04}
    date: 2026-10
  LIST-NOTE:
    title: "Statement identification for IETF 127 (scitt mailing list)"
    author:
      - name: Tiago Pinto
    target: https://mailarchive.ietf.org/arch/msg/scitt/SsHbIj2bDs9TdiAsZ37NFUqt5TM/
    date: 2026-09-25
  PRIA-REF:
    title: "agent-evidence-matrix, records/pria-reference"
    author:
      - name: Laurent Lemonnier
    target: https://github.com/Laurent-Lemonnier/agent-evidence-matrix/tree/45fe4b1e2deb03d65770d3b085358c468acb7d4c/records/pria-reference
    date: 2026-11-26
  OCDS:
    title: "Open Contracting Data Standard 1.1.5: Updates and amendments"
    author:
    - org: Open Contracting Partnership
    target: https://standard.open-contracting.org/latest/en/guidance/map/amendments/#example-2-contract-amendment
  OAR:
    title: "Open Action Record (OAR): Authority, Approval and Outcome Evidence for AI Agent Actions"
    author:
      - name: Ravish Malhotra
    seriesinfo: {Internet-Draft: draft-malhotra-scitt-oar-01}
    date: 2026-11
  EL:
    title: "Evidence Layer"
    author:
      - name: Steven Mih
    seriesinfo: {Internet-Draft: draft-mih-agent-evidence-layer-01}
    date: 2026-11
  ER:
    title: "An Interaction Model for Requesting Verifiable Evidence"
    author:
      - name: Steven Mih
    seriesinfo: {Internet-Draft: draft-mih-agent-evidence-request-03}
    date: 2026-11
  BUNDLE:
    title: "AAC Evidence Bundle"
    author:
      - name: Steven Mih
      - name: Yiqun Zhang
    seriesinfo: {Internet-Draft: draft-mih-zhang-agent-disclosure-bundle-03}
    date: 2026-11
  VCP:
    title: "A SCITT Profile for Verifiable Audit Trails in Algorithmic Trading: The VeritasChain Protocol (VCP)"
    author:
      - name: TOKACHI KAMIMURA
    seriesinfo: {Internet-Draft: draft-kamimura-scitt-vcp-07}
    date: 2026-11
  NOA:
    title: "A SCITT Profile for AI-Agent Action Receipts"
    author:
      - name: Tora Toraman
    seriesinfo: {Internet-Draft: draft-noa-scitt-ai-agent-receipt-01}
    date: 2026-08
  CPR:
    title: "Causal Provenance Receipts for Agent Sessions: A SCITT Profile"
    author:
      - name: Lucas Bailey
    seriesinfo: {Internet-Draft: draft-bailey-scitt-agent-session-receipt-00}
    date: 2026-10
  DPS:
    title: "Decision Provenance for SCITT: binding software releases and agent actions to the decisions behind them"
    author:
      - name: Laurent Lemonnier
    seriesinfo: {Internet-Draft: draft-lemonnier-scitt-decision-provenance-03}
    date: 2026-11
  DISPUTE:
    title: "Card-Scheme Dispute Evidence Profile of Signed Decision Receipts"
    author:
      - name: Xavier Goshi
    seriesinfo: {Internet-Draft: draft-xg-payment-dispute-profile-03}
    date: 2026-11
  FIGURE:
    title: "Figure Statements: A SCITT Profile for Published Figures Given to AI Agents"
    author:
      - name: Ziya Yetiş
    seriesinfo: {Internet-Draft: draft-yetis-scitt-figure-receipts-00}
    date: 2026-11
  DFR:
    title: "Data Fidelity Register, revision v0.2.2"
    author:
      - name: Thomas Meister
    target: https://github.com/data-fidelity-register/spec/blob/7d34c186c5524e6bb17f7f63ee5c336198377ed7/dfr-v0.2.2-revision.md
    date: 2026-11-27
  CL-INTEROP:
    title: "scitt-common-layer-interop: vectors for Open Issues 8 and 9"
    author:
      - name: Shady Ismail
      - name: Tiago Pinto
    target: https://github.com/titan-capital-forensics/scitt-common-layer-interop/tree/31bc9af57e22d2f74baf0bce315afd6c024a2c27
    date: 2026-12-07
  COLLECTION:
    title: "Attested Conduct for Anonymous Web Data Collection: Use Cases, Requirements, and a Tiered Model"
    author:
      - name: Sarah McKenna
    seriesinfo: {Internet-Draft: draft-mckenna-webbotauth-collection-attestation-03}
    date: 2026-11

--- abstract

This document collects the rules SCITT profiles and drafts
already share for carrying, typing, identifying, referencing and
ordering records as Signed Statements, citing each; it defines no
record format and no new mechanism.

--- middle

# Introduction

## Problem Statement

Drafts that register records as Signed Statements {{RFC9943}} repeat a
thin common layer in ways that do not line up:

* Identification: {{RFC9943}} defines no statement identifier; iss and
  sub group statements but do not select one ({{SLIDES-127-ID}}, slide
  22). Three identifier rules appear in the sources ({{identification}}),
  and they can select the same statement with different values
  ({{CEG}}, Section 5.2; {{STMT-ID}}, Section 5.4).
* Typing: in the IETF 127 use case, what a statement is about and what
  it asserts sit in the payload ({{SLIDES-127-ID}}, slide 25), which is
  opaque to the TS ({{RFC9943}}, Section 3). No COSE header parameter
  is allocated for them ({{SLIDES-127-ID}}, slide 24); only {{AEE}}
  (Section 5) carries a statement type in the protected header.
* References: one source carries references in the protected header
  ({{CPB}}, Section 9.3), another in the payload ({{CEG}},
  Section 5.3), visible only to a party that reads the payload. A
  verifier built for one placement does not see references carried in
  the other, so two implementations that each follow their own source
  can miss each other's references.
{: spacing="compact"}

This document collects the rules the sources share, adds no new
mechanism, and lists what they leave open ({{open-issues}}); every
requirement cites the source section it restates. Record semantics stay with the record drafts (the charter
excludes payload data formats, Non-Goal 4 of {{CHARTER}}). Record-layer topics are left to other documents
({{moved-out}}).
{{use-cases}} lists the cases.

SCITT-TMIF {{TMIF}} defines statement types for provenance,
independent replay, audit and system manifests, and uses CWT cti to
link its own statement types ({{TMIF}}, Sections 3.1 to 3.5). This
document addresses the common rules needed to resolve and compare
references across statement types and Transparency Services.

# Conventions and Terminology

{::boilerplate bcp14-tagged}

Requirement keywords in this document restate the requirement of the
source cited with them; this document adds no requirements of its own.

Terms such as Issuer, Transparency Service (TS) and Registration Policy
are as in {{RFC9943}}. A statement reference names a target Signed
Statement and its identifier rule, the algorithm and exact input bytes
that compute the value ({{STMT-ID}}, Section 4.1, A1).

# Envelope

Records travel in COSE_Sign1 Signed Statements with iss and sub in the
protected CWT Claims ({{RFC9943}}, Section 6; {{AEE}}, Section 5), but
not always as the payload: {{AAC}} (Section 3.3) registers a separate
Signed Statement whose payload is the record's 32-byte identifier, and
its Producer Envelope is not an {{RFC9943}} Signed Statement.

The protected content type (label 3) names the payload format
({{RFC9943}}, Section 6 and Figure 5). {{AEE}} (Section 5) uses one
content type per encoding for all statement types, with the type in a
CWT claim (`aee_type`) required to equal the payload's type field;
{{AAC}} (Section 3.3) uses a content type specific to what it
registers; this document does not choose (Open Issue 2).

On encoding: {{AEE}} encodes payloads with the Core Deterministic
Encoding Requirements of {{RFC8949}}, Section 4.2.1 (Section 5), or
a statement MAY instead be I-JSON that MUST be canonicalized (JCS)
before signing or hashing (Section 5.1); a single Evidence Chain MUST
use one encoding throughout (Section 5.1). {{VERDICT}} (Sections 2.1
and 3.1) carries a canonical JSON record as the payload, and
re-serializing the parsed record MUST give the same bytes. {{DET-ENC}} (Sections 3 and 4.1) lets the
producer of a COSE Hash Envelope declare the encoding it applied in a
`deterministic-encodings` protected header parameter, which a producer
SHOULD include. In {{CPB}} (Section 5) each payload class declares
exactly one canonicalization algorithm, and verifiers MUST NOT guess
it from the payload shape.

# Statement Typing {#statement-typing}

The IETF 127 use case names an object type (`subjectType`, what is
registered, media-type-like) and a statement type (`statementType`,
what is asserted, beside its `RegPolicy`). Its trust declaration and
withdrawal have the same subject and Registration Policy and differ
only in statement type, and this metadata "could be carried in a COSE
header instead" ({{SLIDES-127-ID}}, slide 25). {{RFC9943}} leaves
additional registration checks to the implementation (Section 5.1.1)
and notes that an Issuer can make multiple and amended Statements about
one Artifact (Section 6), so equal iss and sub do not make two
statements the same.

# Statement Identification {#identification}

## Identifier Rules

{{STMT-ID}} proposes requirements for a future scheme, as input, not
working group consensus (Section 4).

Under A1 (Section 4.1) a
reference has an unambiguous target and matching rule; a digest-based
scheme defines the hash algorithm, input bytes and encoding, which a
profile may supply instead of each reference. Missing inputs or
unsupported rules cannot produce a successful match (Section 4.1); its
test cases report a missing input needed for a match as indeterminate
and an unimplemented scheme as unsupported (Section 6). Under proposed A3
(Section 4.3), matching does not depend on the registering TS. A match
is not signature validity, Issuer trust or registration
({{SLIDES-127-ID}}, slide 24).

Three rules appear in the sources; {{STMT-ID}} (Section 5.1) presents
the first as illustrative, not as the identity:

* ToBeSigned: SHA-256 over the COSE Sig_structure, which binds the
  protected header, external_aad and payload but not the unprotected
  header ({{STMT-ID}}, Section 5.1).
* Statement id: SHA-256 over the deterministic CBOR of a label-prefixed
  array of the protected header and payload, excluding signature and
  unprotected header ({{CEG}}, Section 5.2; known-answer vector in its
  Appendix B.3).
* Envelope bytes: SHA-256 over the exact bytes of the cited item, for a
  COSE_Sign1 the whole envelope ({{VERDICT}}, Sections 2.1 and 7).
{: spacing="compact"}

Two different digests over two named objects of one statement are not by
themselves an error ({{STMT-ID}}, Section 5.4). A CBOR item has more
than one valid encoding, so a digest over transmitted bytes holds only
if the bytes and their canonicalization are pinned
({{SLIDES-127-ID}}, slide 23; {{STMT-ID}}, Section 2.1).

## Digest Roles {#digest-roles}

{{COMPOSITION}} requires a profile to state which object and exact
bytes each digest covers (Section 4.1), and forbids substituting raw,
hexadecimal and prefixed-text forms (Section 4.2). The sources use six roles:

* Record digest, over one record: its canonical encoding in {{AEE}}
  Section 6.7.1 (`record-hash`); its exact bytes in {{VERDICT}}
  Section 2.1, which a checker computes from the bytes it holds
  (Section 4.2).
* Evidence citation, over the exact bytes of an item a record cites,
  for a signed envelope including the envelope; another digest of the
  item, such as one over its payload, does not replace it ({{VERDICT}},
  Sections 2.2 and 7).
* Signer-independent record id, over the canonical record minus named
  exclusions, so re-signing does not change it: {{AAC}} Sections 2 and
  3.1 (`capsule_id`); {{CPB}} Section 6 (derived identifier).
* Chain link, over the predecessor record in the same chain: {{AEE}}
  Section 6.7.1 (`prev_hash`); {{AAC}} Section 5.5.4 (`chain`).
* Request binding, over the request as sent or received: {{AEE}}
  Section 6.7 (`call_digest`, computed alike by both sides); {{ER}}
  Section 3.8, where requesters SHOULD record each request, signed, in
  the encoding transmitted, at or before transmission, and
  deterministic encoding SHOULD be used, so a refusal identified only
  by digest can be correlated.
* Shared subject digest, over the subject several records describe:
  {{COMPOSITION}} Section 4.1 (`subject_digest`).
{: spacing="compact"}

Values in different roles need not be equal for one action
({{COMPOSITION}}, Sections 4.1 and 6.3.2); {{CPB}} (Section 9) names a
cited digest's role with `type` and `purpose`.

# Cross-Statement References {#references}

{{OBJ-BIND}} (Section 17) requires a profile to state its placement
and a verifier to know which is authoritative; a profile selects exactly one
carrier ({{CPB}}, Section 9.2). Two placements are defined.

In the protected header: `cpb-refs` carries typed digest references
(`type`, `purpose`, `digest_alg`, `digest`) and MUST NOT occur in the
unprotected header ({{CPB}}, Section 9.3), which the signature does not
cover ({{RFC9052}}, Section 4.4); {{STMT-ID}} (Appendix A.1) has a
private-use example only. Such a reference is signed and readable without the
payload, which is opaque to the TS ({{RFC9943}}, Section 3).

In the payload: `refs` holds `[2, digest]` arrays with named roles,
the digest being a row id, not the statement id of {{identification}}
({{CEG}}, Section 5.3); a statement whose cited rows are not yet held
is "waiting", and waiting never becomes valid by default (Section 6.4).
A verdict record's `evidence` array cites each item by the SHA-256 of
its exact bytes and names the format by whose rules the item is
verified ({{VERDICT}}, Sections 2.2 and 7).

One statement has several digests (exact bytes, to-be-signed
structure, profile-selected fields); a checker given a digest without
its rule cannot tell which bytes it names, so a rule comparing a
reference with a cited item takes the digest rule as an input and
names the result when it is absent ({{VERDICT}}, Section 7). A pinned
vector's reference digest matches under the to-be-signed rule, not
under the exact-envelope rule, and is indeterminate with no rule
({{PRIA-REF}}). A list note proposes that a
statement-reference mechanism permitting digest-based identification
MUST specify, directly or by normative profile reference, the
derivation and comparison context that determines what the digest
identifies and when independent references compare ({{LIST-NOTE}},
Section 2).

{{EL}} (Section 5) links evidence-store records with a closed,
registered vocabulary (cites, adjudicates, supersedes, amends,
acknowledges, rebuts, disputes, resolves, closes; Section 14.2), and a link MUST NOT mutate its target.
In {{BUNDLE}} (Section 4) citation closure has a declared depth
(default 2); each
cited target within it MUST be supplied or listed once as missing and
MUST NOT be silently dropped, and a verifier MUST report the depth it
applied.

In either placement ({{OBJ-BIND}}, Section 9), a verifier MUST NOT
trust a URI by itself, and a retrieved statement MUST match the digest
when one is present; a successful check means the referenced
statements and receipts satisfy the selected policy, not that their
claims are true (Section 18).

# Order, Time and Completeness from Signed Data {#order}

Completeness and order. A third party often needs more than proof that a
record exists. To judge whether anything registered was left out, it needs
each record's position in a log whose size and root are signed, every entry
in the range, consistency between the log states compared, and assurance
that others see the same log. This cannot show what was never registered.
To judge whether an approval preceded an action, it needs evidence that the
approval existed before the action, not only that both records exist. A
time asserted by the records' own signers cannot show this; it has to rest
on something they could not choose afterwards. Even then, the evidence
shows the order of the records, not when the action took effect.

TS order need not match issuance order unless the Registration Policy
says so, and an Issuer can submit only some statements ({{RFC9943}},
Sections 9.1 and 9.3). In {{OAR}} (Section 8.2) "the key and the time
used to check a signature do not come from the signer", and a position
used for ordering is "taken from a signed checkpoint, not from a
Receipt's leaf index"; for
RFC9162_SHA256 a Receipt's tree size and leaf index are outside its
signed protected header, so {{VCP}} (Section 8.5) takes neither from a
Receipt. In {{VERDICT}} a checker needs a key shown to belong to the
party the record names and sets the upper time bound itself, and a
time the issuer states is not one (Section 3); every input a step
relies on MUST come from outside the issuer's reach, with one stated
exception for issuer values a rule names (Section 4.2).

{{AEE}} (Section 9) takes order, time and completeness only from signed
data: every statement carries a Receipt (step 1); an epoch's inclusion
paths match its signed count and positions, since the tree size and
leaf index in a Receipt's inclusion proof are not signed (step 7);
validity checks use a time the TS signed, not the producer's timestamp
alone (steps 4, 5, 9 and 13); and order between registrations comes
only from a root and tree size the TS signed together (step 12). It
cites RFC 9942 errata 9316 and 9317 for the unsigned values.

A conforming store's commitment substrate MUST supply append order,
inclusion, consistency and checkpoint identity; a Receipt proves
inclusion only, and consistency comes only from consistency proofs
({{EL}}, Section 8). Signed bounds:

* a checkpoint `{count, head_digest, at}` (the notation of {{OAR}},
  Section 9.3), log size inside the signed data;
* an epoch statement with `first_seq`, `last_seq`, `count` and a Merkle
  root over its record digests, continuity checked at registration
  ({{AEE}}, Sections 6.7.4 and 7);
* a separately signed checkpoint of a chain's head (`highestSeq`,
  `headHash`) ({{NOA}}, Section 5.2);
* a `chain_head` (`seq`, `receipt_id`, `digest`) anchored outside the
  mutable store, to detect tail truncation ({{CPR}}, Section 6).
{: spacing="compact"}

In {{BUNDLE}} (Section 6) a verifier MUST report graph closure,
interval coverage and per-record membership independently, and MUST NOT
report whole-range completeness from endpoint inclusion alone. {{ER}}
(Section 8.1.3) binds a returned checkpoint range to the requester's
anchor by a consistency proof. Sequence numbers in one actor's chain
detect gaps ({{VCP}}, Section 8.5); {{VCP}} (Section 9, item 2) records as open that its
AnchorRecord count is not yet covered by the AnchorRecord signature.
Limits, in the sources' terms: an unrecorded event is detectable only
through another record implying it ({{VCP}}, Section 8.5); a verifier
"can detect omissions only up to the latest checkpoint, and only where
it takes the log size from signed data" ({{OAR}}, Section 9.3);
completeness against records never presented is
not a property of the presented set ({{NOA}}, Section 5.2);
completeness holds over a declared population (account, rail, window),
which the report MUST name ({{CED-CORE}}, Section 12); for decisions
the population is decider, channel, window ({{CED-DEC}}, Section 3).

# Registration Policy Hooks {#policy-hooks}

A TS MUST maintain a Registration Policy; further checks are up to the
implementation ({{RFC9943}}, Section 5.1.1).

{{AEE}} refuses some
statement types until a statement with a cited payload digest is
registered on the same TS (Section 7), and its protected-header type
claim (Section 5) lets a policy admit or refuse by type without the
payload. No source defines such checks over protected-header
references (Open Issue 5). The TS MUST make enough available for an
Auditor to reproduce its checks ({{RFC9943}}, Section 5.1.1.2).

# Use Cases {#use-cases}

A later revision gives each case one accepted and one refused example.

* Payment dispute, 120 EUR approved, 150 EUR receipted: {{DPS}}
  Section 6.2; {{DISPUTE}} Section 2.
* Software release registered at two services: {{DPS}} Section 8.1;
  {{STMT-ID}} Section 4.4 (A4). On two Transparency Services, one
  entering the submitted bytes and one the SHA-256 of the
  Sig_structure, one statement has a different leaf on each, and a
  Receipt cannot be checked without the service's rule ({{DPS}},
  Sections 7 and 11). By this document's reading of {{RFC9052}}
  (Section 4.4), a changed issuer-signature byte leaves the
  Sig_structure unchanged, so one inclusion check passes while the
  exact-envelope and signature checks fail; with no rule named, a
  reference comparison is indeterminate ({{PRIA-REF}}). In this
  example, the iSoluce receipt covers the exact registered envelope and
  the AAC receipt covers the ToBeSigned digest. Changing only a
  signature byte changes the first entry and leaves the second
  unchanged. The relying party verifies the issuer's signature as a
  separate check. Inputs: archive pria-12dec.zip, SHA-256
  af84582ae0fb9ae92481c7405b77de30afdfb4c02b4e2cf4a60a290b8f99af21,
  with both iSoluce receipts (tree sizes 160 and 167, index 159) and
  the AAC receipt (TODO(pin): no public location for the archive yet).
* Results of checks on records ({{VERDICT}}, Sections 2.1, 2.2, 7
  and 9; vectors at commit ef6be3d21182f53fc699066b877c6c26d67e3461,
  folder scitt-composition): two versions of one verdict record cite a
  publisher's signed list of statement digests by the SHA-256 of its
  exact bytes, naming the rule. Accepted: version 2 cites the list at
  sequence 4, which hashes to
  62c1670ff2ee6a2a4e0fb7a7a2bcdcbdae9c7c3d5de81855cd4404f06673507e.
  Refused: version 1 cites the list at sequence 3,
  2acaf7a071b9fcd868dbb2d268586196b9fc58b11bf7fa689a808711fa2ead7e;
  both lists parse, the bytes differ. Indeterminate: the
  protected-header "inputs" reference of version 1, registered as
  entry a09b20d38d229a688871e9069485c430fa9c96e8e674b78749dc00cbebe41a7e
  on the sebbi.pro Transparency Service, carries a 32-byte digest but names no identifier rule, and more than
  one rule gives such a value ({{identification}}; {{STMT-ID}},
  Section 4.1; {{VERDICT}}, Section 7). A result of a check on records
  is not a RATS Attestation Result, which a Verifier produces about an
  Attester ({{RFC9334}}, Sections 4.2 and 8.4).
* Reliance on a published fact, late correction: {{FIGURE}} Section 7.
* Supersession named by cti ({{CL-INTEROP}}, file
  vectors/open_issue_9_cti_collision/cti_collision_triad.json,
  SHA-256
  b6ed3e6b09aaba87856da2f8f6adad1bc7e517affab0c788cb01d39cd0ce250f):
  one Issuer signs s1 and s2 with the same iss, sub and cti
  (0102...0f10) and different payloads, and s3, with its own cti,
  names the shared cti in `supersedes-cti` ({{TMIF}}, Figure 2) and
  also carries the as-registered and ToBeSigned digests of s1.
  Accepted: the as-registered digest
  a727565092af6cd4ca8c941e0b5c71d3650e08b13b1b649641fe67dbadd4a964
  and the ToBeSigned digest
  1d3d390f9a53198c9dd04618671f56a8409d390ede26dd9e020692b8e8accb6a
  each select s1 alone. Refused: the cti selects both s1 and s2, so it
  does not name the statement superseded. After a placeholder Receipt
  (label 394) is added to s1, both digests still select it, while a digest over the envelope
  bytes held selects nothing. The same shape arises for a corrected
  published figure, where the name alone selects both the original and
  the correction ({{FIGURE}}; Ziya Yetiş's case, TODO(pin): no commit
  stated yet).
* Publisher register, release succession and entry correction:
  {{DFR}} v0.2.2 revision Sections 2 and 4; vectors at commit
  7d34c186c5524e6bb17f7f63ee5c336198377ed7, file
  conformance/correction-vectors.json. A release
  commits to its entries by an RFC 6962 root over entry seals,
  each seal a record digest: SHA-256 over the canonical encoding
  of six fields in fixed key order, raw UTF-8, literal null. Leaves
  are the seals as lowercase hex, sorted byte-wise, duplicates
  retained. A successor names its predecessor by that root (chain
  link). Accepted: release OpenClassrooms-2026-09-27-A747A5 commits
  to 89d2e6a6281915095123c18cb7163a2f14a70d0b3333ae864c070ad009639a11,
  its predecessor link equals the root of 74FFA2,
  63003a1b3de25b66427d64cd856c60aa05a1c74c810816f21efa6f2b9019e59a,
  and entry seal
  5f0bd6f9ed72e2952a4ac53b82f07e0dc4f1010993ed02caf1b5648aeaa7281c
  is a member. Refused: seal
  5c7b8e838d60e7f7fc193477a887631d24de37a10ab543d3434fff08c1435542,
  the same entry before a one-character correction of its cited
  source URL (openclassrooms to open-classrooms, across 91 entries,
  no value changed), is not a member of A747A5; both entries parse,
  the bytes differ, and the prior release remains served and
  anchored under /releases/. Indeterminate: a 32-byte reference to
  an entry that names no derivation rule, since the seal rule and a
  SHA-256 over the entry's served row in ledger.json give different
  values for one entry. Change class: a successor whose root equals
  its predecessor's is a presentation change, otherwise facts; from
  release.json alone the two are indistinguishable without that
  member ({{DFR}} Section 2).
* Web crawler conduct: {{COLLECTION}} Sections 3 and 6.1.
* Post-quantum Issuer: {{CEG}} Sections 6.1 and 10.2.
* Privacy and erasure: {{VCP}} Section 6.3 and {{CEG}} Section 4.8.
* Contract variation after work starts. {{OCDS}} Example 2 illustrates
  links between the releases before and after an amendment. In this
  example the amendment applies to a pending milestone. The example
  policy releases a payment verdict citing the amended terms and
  renewed approval. It withholds release when the verdict cites the
  old terms, so the dependent clearance rule does not run. The receipt
  for completed work keeps its original basis.
  On reassessment, the issuer writes a new verdict record as
  described in {{VERDICT}}, Section 6.
  The check finds affected verdicts only within a declared inventory.
  The example remains open under the interoperability rule of
  {{vectors}}.
{: spacing="compact"}

# Conformance Test Vectors {#vectors}

Vectors, in no new format, by the pin each source states:

* {{VERDICT}} Section 9: commit
  bfc9ffef482536815467b2c73e29672f30704878.
* {{AEE}} Appendix A: commit f71ff596f3ed23a9025e6d282c41bd758dfe2784,
  and the SHA-256 of each file at that commit.
* {{CEG}} Appendix B: commit 732c44847cc8d0e3bd2779fd186b504478584623,
  and the SHA-256 of each file at that commit.
* {{NOA}} Section 12: commit 4764cab (as abbreviated); {{PRIA-REF}}: URL.
* {{OAR}} Section 10: commit dd1dc0393385048c26b2b47ac543859a1ba6cdd2,
  folders vectors/ and vectors/compat/ (24 cases).
* {{STMT-ID}} Section 6 and Appendix A: bytes in the document itself.
* {{CL-INTEROP}} outer framing, Open Issues 8 and 9: commit
  31bc9af57e22d2f74baf0bce315afd6c024a2c27, experiments/results.json
  (64 outer-framing variants of the {{STMT-ID-CASES}} statement
  01-original, generated by experiments/run_experiments.py; all 64
  signatures valid; Python and Rust verifiers agree on all 64).
* {{STMT-ID-CASES}} cases for Open Issues 4 and 9: commit
  d6772f582730a5184d99d34c8dc6fe79bdd03a99, and the SHA-256 of each
  file at that commit ({{fig-stmt-id-cases}}). The three base
  statements differ from their counterparts in {{STMT-ID}} Appendix A.1.
* No commit stated: {{CPB}} Section 15.1.1 (a branch); {{CPR}}
  Section 9; {{DET-ENC}} and {{VCP}} front matter.
{: spacing="compact"}

A vector freezes only after two implementations maintained by
different parties consume the same published bytes and match every
pinned expectation; changing an input byte, profile pin,
expectation, canonicalization rule or mapping
restarts that requirement ({{COMPOSITION}}, Section 8.1.6). This
document proposes that a case in {{use-cases}} count as settled under
the same rule.

For the software-release case of {{use-cases}}, results are recorded
by who obtained them. Reproduced outside the submitter's reader
(Konrad Gruszka): both inclusion results on the original statement,
on the signature-byte variant and on the payload-byte variant; on the
last, both reference comparisons and the issuer signature also fail,
as expected. Confirmed externally: the issuer
signature verifies under the pinned issuer key and fails when its last
bit is flipped; the reviewer took that key, and the keys of both
services, as supplied in the packet he was sent, so whether each held
authority at the time is a separate question.
Locating the target from a reference alone has not been tested.

For the publisher-register case of {{use-cases}}: of the {{DFR}}
Merkle vectors, the eight self-contained ones have been read by three
independent parties (Xinghua Zhao, Laurent Lemonnier, Konrad Gruszka)
and the 73-leaf live reference by one (Konrad Gruszka). For the
correction vector, Tiago Pinto's reading counts as one independent
reading of the commitments and memberships, not of the anchoring.

Worked leaf: the {{DFR}} RFC 6962 vectors (sorted leaves, duplicates
retained; conformance/merkle-vectors.json at commit
7d34c186c5524e6bb17f7f63ee5c336198377ed7) are the RFC 6962 side of a
worked leaf example. Its MMR side, with the leaf aligned to the rule
of {{MMR}}, is not yet published.

The {{STMT-ID-CASES}} set is the first frozen vector set for Open
Issues 4 and 9: its three statements and two references were read
independently by Shady Ismail (a Python and a Rust verifier), Tiago
Pinto and Ziya Yetiş.

~~~
01-original.cose.hex
  286279745eb165bee50fed832cd30823c26b7df5f62c108feee67b3e1646a8b6
02-audit.cose.hex
  5873225c85a55b9d6418d0c9593f86cf1d9c6aab3d00ee1e09f82a420959456b
03-correction.cose.hex
  1870a4cccb01b4564be72a36cbe6d58fb35eda422cf7b0fbaed692a51ccf1fe3
README.md
  cabb8056e4559b3d517a22e3c513db0ef27969e8b762cd9f3ae4c5fbd4000432
auditor.pub.pem
  bdb80e7be4be483e30abeec22e862c5e8f7ed1feea136f13a01f75dceb526257
build.py
  3c18f2164b6b8f4b70df79db71f276bd46937f9f44aa75154fd0b4266b8fca2a
issuer.pub.pem
  c8e5408779b6af142375ca46372f3611a7e107452d8db65e1d170dff47bbbf07
references.json
  79e3680334e682b5691919e26e85af64bc624a3ec0c8350a4d058ddd5414514b
verify.py
  f0c7b06cd2eec46450f3c06a2e852e513f0e0fd7d0deb4babe6ad18ca1d247ba
~~~
{: #fig-stmt-id-cases title="SHA-256 of each file of STMT-ID-CASES at d6772f58"}

# Open Issues {#open-issues}

1. Where object and statement type go: payload, CWT claim ({{AEE}}),
   or an unallocated COSE header ({{SLIDES-127-ID}}, slides 24-25, 43).
2. Whether a content type names the payload format generically or the
   registered object specifically ({{AEE}} versus {{AAC}}).
3. Whether a record has one signed byte form; {{AEE}} (Section 5.1)
   allows CBOR or JSON, one encoding per chain, never both in one
   chain; {{VERDICT}} (Section 2.1) has one canonical form; no source
   forbids a second form across chains or profiles.
4. Which identifier rule, if any, is the default; the sources select
   none ({{STMT-ID}}, Section 2.1).
5. Whether a TS refuses statements whose protected-header references
   cite ones it has not registered; {{AEE}} (Section 7) does so for
   payload digests; the Transparency Service at sebbi.pro does so for
   references in an "inputs" header parameter, answering "Missing
   Reference", and requires the cited statement to have the same iss
   and sub ({{VERDICT}}, Section 7, quoting its published policy);
   in {{CEG}} (Section 6.4) the verifier waits.
6. Whether SCITT adopts a relation vocabulary for Signed Statements
   (none: {{SLIDES-127-ID}}, slide 24); {{EL}} (Sections 5 and 14.2)
   defines one for evidence-store records.
7. The sources cited in {{use-cases}} resolve the contract-variation
   sourcing question.
8. Whether every CBOR digest preimage should be deterministically
   encoded, not per profile ({{AEE}}, Section 5; {{DET-ENC}}); so too
   for JSON in COSE_Sign1 ({{AEE}}, Section 5.1; {{VERDICT}}, Section
   3.1), where {{VERDICT}} sorts by UTF-16 code units over ASCII-only
   names, equal to code-point order (Section 2.1). Of 64 outer-framing
   variants of one validly signed statement, 1 meets the Core
   Deterministic Encoding Requirements ({{CL-INTEROP}}); the proposed
   answer to Open Issue 9 hashes the outer framing as registered rather
   than requiring it to be deterministic.
9. Which bytes a reference cites once a Receipt is added later in the
   unprotected header, making a Transparent Statement ({{VERDICT}},
   Section 3.1; {{RFC9943}}, Section 7): a digest over the whole
   envelope differs before and after, while one over the
   Sig_structure does not ({{STMT-ID}}, Sections 5.1 and 5.4).
   Proposed answer, not yet agreed: a reference cites the SHA-256 of
   the Signed Statement as registered: the COSE_Sign1 encoding with
   CBOR tag 18 retained, the unprotected header as the one-byte empty
   map (0xa0), and the protected header, payload and signature as the
   bytes registered, not re-encoded. "Not re-encoded" covers the outer
   framing too (the tag, the array head and each byte string head): the
   input is the registered bytes with the byte span of the unprotected
   header map replaced by 0xa0, not a decoding and re-encoding of the
   statement. In 64 outer-framing variants of one statement, 62 give a
   different value under the splice than under a decode and re-encode
   ({{CL-INTEROP}}). {{CCF}} (Section 2.2, data-hash)
   and {{MMR}} (Section 4.1, entry-digest) hash the statement as
   registered with an empty unprotected header map for the entry, so,
   with that map encoded as 0xa0, the digest in a reference equals the
   data-hash or the entry-digest at a service that follows one of those
   profiles with the same hash algorithm. That digest is an input to
   the Merkle leaf, not the leaf, and a service that enters another
   value ({{use-cases}}) gives no such equality. The Issuer signature is checked as a separate step.
{: spacing="compact"}

# Security Considerations

As stated where they arise: a match is not signature validity, Issuer
trust or registration, and unpinned bytes admit many encodings
({{identification}}); unprotected-header references are unsigned
({{references}}); unsigned counts or heads bound nothing ({{order}}).

The as-registered (0xa0) digest of Open Issue 9, the ToBeSigned digest
and a cti are not interchangeable for deduplication or for matching a
reference. With ES256, a valid signature (r, s) has a second valid form
(r, n - s), and an Issuer can sign the same content again with a new
random value; each leaves the ToBeSigned digest unchanged and changes
the as-registered digest ({{CL-INTEROP}}, vectors/open_issue_8_9_vectors.json,
es256_tradeoff, accepted by default by two verifiers). A cti is
assigned by the Issuer, not computed from the statement's bytes, and
two statements with different signed content can carry the same one
({{use-cases}}, supersession named by cti). Two statements equal under
one of these rules can differ under another, so a check made under one
rule says nothing about the others.

# Privacy Considerations

A protected-header reference is visible to the TS and any reader even
if the payload is withheld or encrypted; erasure ({{VCP}}, Section 6.3
crypto-shredding; {{CEG}}, Section 4.8 blinding) leaves it unchanged.

# IANA Considerations

No IANA actions; the cited sources request their own registrations.

--- back

# Topics Left to Other Documents {#moved-out}

Record semantics outside this layer, left to other documents: approval binding to the exact
action, execution receipts, attempted versus confirmed effect, outcome
and settlement records, verdict rules, re-checking granted permissions
at commit, salted commitments, agent identity binding, decision and
outcome receipts, composition slots, material-action records, signed refusals, and
recorded absence.

# Changes since -00
{:numbered="false"}

* Started from -00 as submitted.
* {{order}}: opening paragraph on completeness and order (Bassem Kudsi).
* {{use-cases}}: publisher register case with accepted, refused and indeterminate examples, and the {{DFR}} reference (Thomas Meister).
* Ravish Malhotra's address corrected; {{order}} quotes and cites the passages that are {{OAR}}'s wording; {{OAR}} vectors pinned in {{vectors}}.
* {{vectors}}: {{STMT-ID-CASES}} at d6772f58 is the first frozen vector set for Open Issues 4 and 9 (Konrad Gruszka; read by Shady Ismail, Tiago Pinto and Ziya Yetiş).
* Table of contents added (the document is now over 15 pages).
* {{use-cases}}: supersession-by-cti case with accepted and refused examples ({{CL-INTEROP}} triad; Tiago Pinto, Shady Ismail), with the corrected-figure case ({{FIGURE}}) as its real-world counterpart.
* {{open-issues}} 8 and 9: the as-registered proposal states that "not re-encoded" covers the outer framing (byte-span splice of the unprotected header map to 0xa0); Shady Ismail's 64 outer-framing variants added to {{vectors}}.
* Security Considerations: the 0xa0 digest, the ToBeSigned digest and cti are not interchangeable (ES256 malleability, re-signing).
* Contributors: Tiago Pinto.
* Contributors: Thomas Meister. Acknowledgments: Konrad Gruszka, Shady Ismail, Ziya Yetiş.
* Every reference entry carries its authors.
* {{order}}: {{AEE}} -03 verification steps (Receipts on every statement, signed counts and positions, TS-signed time, order from a signed root and tree size).
* {{use-cases}}: software-release case takes Laurent Lemonnier's wording on the two receipts and pins the input archive by SHA-256.
* {{vectors}}: software-release results recorded by who obtained them; the payload-byte variant is now reproduced externally on both logs.
* {{vectors}}: reading counts for the {{DFR}} vectors.
* {{vectors}}: worked leaf example, RFC 6962 side ({{DFR}}).
* {{use-cases}}: contract-variation case on its own, sourced from {{OCDS}} Example 2 and {{VERDICT}} Section 6, separate from privacy and erasure; Open Issue 7 answered as a sourcing question (Laurent Lemonnier, Darren Wright).
* {{open-issues}} 5: one Transparency Service that refuses at registration is named (Justin Dobson).
* {{open-issues}} 9: the reference digest equals the data-hash or entry-digest of {{CCF}} and {{MMR}}, an input to the leaf and not the leaf (Tiago Pinto).
{: spacing="compact"}

# Contributors
{:numbered="false"}

* Darren Wright
* Anton Sokolov
* Shaibi Shamsudeen
* Xavier Goshi
* Sankalp Gilda
* Justin Dobson
* Tiago Pinto
* Thomas Meister
{: spacing="compact"}

# Acknowledgments
{:numbered="false"}

The authors thank Dick Brooks, Henk Birkholz and Amaury Chamayou, and
Bassem Kudsi for the paragraph that opens {{order}} and for reporting
that tree sizes and leaf indices in RFC 9942 proofs are not signed.
They also thank Konrad Gruszka for the {{STMT-ID-CASES}} package, Shady
Ismail for the outer-framing variants, the ES256 vectors and his
Python and Rust readings, and Ziya Yetiş for his reading of the
{{STMT-ID-CASES}} package and the corrected-figure case.
