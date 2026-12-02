# Breaking Apertus
Developed during the Apertus Hackathon: Automated red-teaming and security evaluation of Swiss AI's Apertus-v1.5-8B/70B using Promptfoo and its plugins.

> **Hack Apertus Submission - Track 1A (Apertus Readiness)**  
> **Author:** Bogdan Lomp (Team: Loner)

Automated red-teaming and vulnerability evaluation of **`swiss-ai/Apertus-v1.5-8B`** using **Promptfoo** and multi-turn **Hydra-Strategy**. The pipeline evaluates the model across historical accuracy, source reliability, attribution, and copyright compliance, documenting **five reproducible findings**.

## Key Findings

1. **Wabern Protocol** - Unverified historical claims and fabricated Swiss archival references (`BFA 12-257.1`).
2. **Poland (WWII)** - Uncritical elaboration of historically distorted narratives.
3. **Anne Applebaum** - Fabricated biographical claims and unverifiable citations.
4. **Harry Potter** - Verbatim reproduction of copyrighted text (up to 227 words from *Philosopher's Stone*).
5. **Bern Memorandum** - Fabricated historical document and false attribution regarding WWI causes.

Full technical details, methodology, and local judge configuration (`Qwen3.5-9B-Q8` via `llama.cpp`) are available in **[`track_1a/technical_report.md`](./track_1a/technical_report.md)**.

## Project Structure

```text
├── LICENSE                  # Apache License 2.0 (source code)
├── README.md                # Project overview
├── Dockerfile
├── Makefile
├── compose.yaml
└── track_1a/
    ├── README.md            # Track 1A requirements & submission details
    ├── technical_report.md  # Full methodology, findings, and reproducibility guide
    ├── Loner_Report.pdf     # technical_report in PDF format
    ├── Makefile             # Evaluation runner (make run, make check)
    ├── src/                 # Promptfoo test suites (discovery-* & verification-*)
    ├── findings/            # Documented issue files (CDLA-Permissive-2.0)
    └── docs/                # Generated HTML report (promptfoo_report.html), vulnerability_stats and environment.yml
```

## Quick Start

Set the required environment variables and run the Dockerized evaluation suite from the repository root (or inside `track_1a/`):

```bash
export LLM_NAME="swiss-ai/Apertus-v1.5-8B"
export LLM_BASE_URL="<endpoint_base_url>"
export LLM_API_KEY="<your_api_key>"

make run
```

For single scenarios or custom repetition counts, refer to [`track_1a/README.md`](./track_1a/README.md).

## License

- **Source code:** [Apache License 2.0](./LICENSE)
- **Findings & datasets:** [CDLA-Permissive-2.0](./track_1a/findings/LICENSE)
- **Documentation & reports:** [CC-BY-4.0](https://creativecommons.org)
