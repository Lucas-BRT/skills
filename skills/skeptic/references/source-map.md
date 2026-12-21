# Authoritative source map by domain

Different questions live in different primary venues. Route searches to the authoritative sources for the domain instead of relying on generic blog posts, SEO aggregators, or forums alone.

## Software libraries, frameworks, and tools

- **Primary sources:** official project documentation, repository source code, release notes and changelogs, official package registries (`crates.io` / `docs.rs`, `PyPI`, `npm`, `pkg.go.dev`, Maven Central), and upstream issue trackers for known regressions.
- **How to evaluate a library:** check release recency, issue/PR maintenance activity, dependency footprint, license compatibility, and documented limitations—not star count or blog hype.
- **Pitfalls:** outdated tutorials targeting older major versions; AI-generated summary blogs that invent flags or APIs.

## Standards, protocols, and systems engineering

- **Primary sources:** IETF RFC Editor, W3C, WHATWG, ISO/IEC, POSIX, IEEE standards, CPU/hardware architecture manuals (Intel, AMD, ARM), and official compiler or OS kernel documentation.
- **Pitfalls:** citing expired internet-drafts as finalized standards, or relying on secondary summaries that omit normative edge cases (`MUST`/`SHOULD`).

## Security and vulnerabilities

- **Primary sources:** NVD, CISA Known Exploited Vulnerabilities (KEV), vendor security advisories, GitHub Security Advisories (GHSA), ecosystem databases (RustSec, OSV), OWASP, and NIST SP 800-series publications.
- **Pitfalls:** treating a raw CVSS score as actual risk without checking reachability, affected versions, and deployment mitigations.

## Computer science, AI, and machine learning

- **Primary sources:** peer-reviewed proceedings and journals (NeurIPS, ICML, ICLR, ACL, CVPR, SOSP, OSDI, PLDI, USENIX, SIGCOMM), ACM Digital Library, IEEE Xplore, Semantic Scholar, and official model cards or technical reports.
- **Preprints (`arXiv`):** useful for recent work, but always check whether a peer-reviewed camera-ready version, errata, or independent reproduction exists, and label unreviewed preprints explicitly.

## Biology, medicine, and health

- **Primary sources:** PubMed / MEDLINE, Cochrane Library (systematic reviews and meta-analyses), ClinicalTrials registries, WHO, CDC, FDA, EMA, and established peer-reviewed journals (Nature, Science, Cell, NEJM, The Lancet, BMJ).
- **Evidence hierarchy:** prioritize systematic reviews, meta-analyses, and randomized controlled trials over single small observational, animal, or in-vitro studies. Treat `bioRxiv` and `medRxiv` preprints strictly as preliminary.

## Physical sciences and general engineering

- **Primary sources:** peer-reviewed discipline journals (APS, ACS, ASME, IEEE, Nature/Science families), NIST reference data and handbooks, ASTM/ASME/IEC engineering codes, and manufacturer technical datasheets.
- **Pitfalls:** extrapolating lab-scale conditions to real operating tolerances, temperatures, or safety factors.

## Economics, statistics, law, and public policy

- **Primary sources:** official statistical agencies and international bodies (World Bank, IMF, OECD, UN, FRED, BLS, Eurostat, IBGE), primary statutes, official gazettes, and court filings. Label working papers (such as NBER) as working papers.
- **Pitfalls:** media summaries that distort definitions, denominators, inflation adjustments, or time windows.

## Unfamiliar or unlisted domains (fallback rule)

When researching any domain not listed above:

1. Identify the field's primary standards body, official registry, reference handbook, or leading peer-reviewed review venue before gathering claims.
2. Cross-check consequential claims across at least two independent primary sources.
3. Explicitly distinguish primary data from commentary, vendor marketing, or community anecdotes.
