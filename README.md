# Singleton-group block designs reproducibility materials

This repository supplies the finite computational certificates accompanying the manuscript *Completing the existence spectrum for group divisible designs with a singleton group and block size four* (Declan Messer, 2026). The manuscript was submitted to a journal but is not yet peer-reviewed, accepted, or published. The full manuscript and general mathematical proof are not reproduced here.

Each certificate is a multiset of 4-subsets of a universe consisting of n finite points and one distinguished singleton. For parameters D(n;a,b), finite pairs have multiplicity a and pairs containing the singleton have multiplicity b. The certificates apply to the singleton-group setting, not a classification of all two-group designs.

## Verify

Use Python 3 (without `-O`; assertions are essential):

```sh
python3 verify.py
```

The verifier independently expands each cyclic orbit and checks all pair multiplicities. The expected summary is:

```text
TOTAL 22 certificates, 7004 blocks, 7219 distinct pairs
```

The compact orbit-count criterion is checked by ordinary Lean kernel reduction. With Lean 4.19.0 installed:

```sh
lean -o GDDBase.olean GDDBase.lean
LEAN_PATH=. lean GDDCertificates.lean
```

On PowerShell, use `$env:LEAN_PATH = "."` before the second command. All 22 `cert*_valid` theorems should be accepted and report no axioms. This verifies the finite orbit-count conditions, not the complete general classification theorem.

## Files

- `certificates.json`: 22 finite orbit certificates. Each record is `[n,a,b,s,rows,count]`; the point n represents the singleton. The first s copies of the special equilateral triple-plus-singleton orbit are followed by the base-block orbits represented in rows. A one-element row represents the antipodal block described in the verifier, a three-element row denotes the singleton plus the three entries, and a four-element row is a finite block.
- `verify.py`: independent explicit orbit expansion and pair-count verification, including the expected total numbers.
- `GDDBase.lean`, `GDDCertificates.lean`: formal compact criterion and verification of the 22 certificates.

## Authorship and acknowledgement

Research directed and reviewed by Declan Messer (Independent researcher, UK; [ORCID](https://orcid.org/0009-0009-9828-3494)). Substantive problem selection, literature research, mathematical proof discovery, certificate search, formal verification, and drafting assistance were provided by ChatGPT Dots (Kernel). The finite results can be independently checked from these files; publication priority and journal acceptance are not established solely by this repository.
