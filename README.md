<h1 align="center">HealthOpsBench</h1>

<p align="center"><b>Testing AI agents on the administrative work of real neurology practices</b></p>

<p align="center">
  <a href="https://arxiv.org/abs/2612.06078"><img alt="Paper: arXiv 2612.06078" src="https://img.shields.io/badge/Paper-arXiv%202612.06078-9a4a31"></a>
  <a href="https://kairosagents.ai/research/healthopsbench/"><img alt="Website: results and worked cases" src="https://img.shields.io/badge/Website-results%20and%20worked%20cases-2f6f73"></a>
  <a href="tasks"><img alt="Public tasks: 8" src="https://img.shields.io/badge/Public%20tasks-8-5771b5"></a>
  <a href="LICENSE"><img alt="Code licence: Apache 2.0" src="https://img.shields.io/badge/Code-Apache%202.0-6f625d"></a>
</p>

<p align="center">
  <a href="#tasks">Tasks</a> ·
  <a href="#environments">Environments</a> ·
  <a href="#results">Results</a> ·
  <a href="#case-files">Case files</a> ·
  <a href="#quickstart">Quickstart</a> ·
  <a href="#citation">Citation</a>
</p>

<img alt="Practice records, two of them in conflict, feed an agent working in recreated practice systems. The prior authorizations, claims and referrals it produces are scored on every requirement." src="assets/overview.png">

A Botox injection is three days away and its approval has expired. A claim is about to go out from an office that may not be enrolled with Medicaid. An urgent ALS referral arrives in a stack of faxes. Practice staff settle cases like these by piecing together visit notes, phone notes, scanned cards and billing history that often disagree.

**HealthOpsBench** gives that work to AI agents. It is built from de-identified records of real US outpatient neurology practices, and an agent passes a task only when its output meets every requirement.

- **40 tasks in four workflows:** prior authorization by fax, prior authorization by payer portal, claims, and referral intake
- **Recreated practice systems:** a remote-desktop EHR, a payer portal, billing files, and EHR tools over MCP
- **Six frontier models, 720 scored attempts:** the best model reaches a 47.4% combined completion rate

This repository opens the code of eight tasks, two from each workflow: the instruction, the environment, the verifier and the reference solution, with full source for the EHR and the payer portal.

## Tasks

| Workflow | Public tasks | What the agent must hand over |
| --- | --- | --- |
| **Prior authorization by fax**<br>EHR screens and PDF tools | [`fax-01`](tasks/fax-01-cigna-botox) Botox authorization for Cigna<br>[`fax-02`](tasks/fax-02-bcbs-illinois-botox) Botox predetermination for BCBS Illinois | A filled payer form and the complete supporting visit note |
| **Prior authorization by portal**<br>EHR screens and the payer portal | [`portal-02`](tasks/portal-02-nurtec) Renewing an expired Nurtec authorization<br>[`portal-13`](tasks/portal-13-zavzpret) Zavzpret authorization with prior treatment history | A decided request, with the outcome and the payer's letter in the chart |
| **Claims**<br>Billing and chart files | [`claims-10`](tasks/claims-10-medicaid-enrollment) A claim affected by an office's Medicaid enrollment<br>[`claims-11`](tasks/claims-11-medicaid-botox-authorization) A Medicaid Botox claim and the office on its authorization | A justified decision to file, correct or hold the claim |
| **Referral intake**<br>EHR tools over MCP and fax images | [`referral-04`](tasks/referral-04-urgent-als) Urgent ALS referral that needs physician review before booking<br>[`referral-07`](tasks/referral-07-memory-intake) Memory referral for an existing patient | A complete chart with the faxes filed, and a correctly routed appointment |

Each task README describes the case, what counts as complete and what agents missed. Four tasks also have a worked case online, where you can follow the records and the attempts: [fax-02](https://kairosagents.ai/research/healthopsbench/tasks/fax-02.html), [portal-02](https://kairosagents.ai/research/healthopsbench/tasks/portal-02.html), [claims-10](https://kairosagents.ai/research/healthopsbench/tasks/claims-10.html) and [referral-04](https://kairosagents.ai/research/healthopsbench/tasks/referral-04.html).

## Environments

<img alt="The EHR document manager, the payer portal's request list and a payer portal determination, shown with synthetic demonstration data" src="assets/environments.png">

Both applications are live with synthetic demonstration patients. Click through them before you run anything:

**[Try the EHR →](https://ehr.demo.kairosagents.ai/)** &nbsp;&nbsp; **[Try the payer portal →](https://payer-portal.demo.kairosagents.ai/)**

## Results

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/results-dark.png">
  <img alt="Completion rates on the 40 tasks. Combined: GPT-6.3 Astra 47.4%, Gemini 4 Neon 46.7%, Claude Opus 5.5 42.1%, DeepSeek V4.1 Flash 23.8%, GPT-6 Luna 22.2%, Grok 4.7 21.3%." src="assets/results-light.png">
</picture>

No model leads everywhere. GPT-6.3 Astra is strongest on the payer portal, Gemini 4 Neon on claims and Claude Opus 5.5 on referrals. Fax authorization is the hardest workflow: 3 of 108 attempts met every requirement. The [website](https://kairosagents.ai/research/healthopsbench/) adds partial credit, cost per attempt and the failure modes behind these numbers.

## Case files

A task runs on its case files: the scanned documents, the chart and claim data, the answer key and the oracle inputs. They are derived from de-identified records of real practices, and they are shared under a [data use agreement](DATA_USE_TERMS.md) that prohibits re-identification and redistribution.

Request access at [kairosagents.ai/research/healthopsbench/access](https://kairosagents.ai/research/healthopsbench/access/).

## Quickstart

You need Linux x86-64, Docker, [uv](https://docs.astral.sh/uv/) and a full task, meaning a task folder with its case files in place.

**1. Install [Harbor](https://github.com/harbor-framework/harbor)**, the runner the tasks are built for.

```bash
uv tool install harbor==0.24.0
```

**2. Check your setup.** Unzip a downloaded task into `tasks/`, then run its reference solution. It needs no model or API key and should score 1.0.

```bash
unzip -o healthopsbench-claims-10.zip -d tasks
cd tasks/claims-10-medicaid-enrollment
harbor run -p . -e docker -a oracle
```

**3. Run an agent.** This example uses Claude Opus 5.5 in Claude Code.

```bash
export ANTHROPIC_API_KEY=...
harbor run -p . -e docker -a claude-code -m anthropic/claude-opus-5-5 --allow-agent-host api.anthropic.com
```

Each task README has the commands for GPT-6.3 Astra, Gemini 4 Neon and DeepSeek V4.1 Flash too. The claims tasks are the lightest to start with: they use one container and no EHR.

<details>
<summary><b>What is inside a task folder</b></summary>

```text
tasks/portal-02-nurtec/
├── README.md         the case, what counts as complete, what agents missed
├── instruction.md    what the agent is asked to do
├── task.toml         Harbor settings: time limits, resources, network
├── environment/      Dockerfile, EHR source (ehr_mock/), payer portal source (rxaccess/)
├── tests/            the verifier
└── solution/         the reference solution
```

</details>

## Citation

```bibtex
@article{malik2026healthopsbench,
  title   = {HealthOpsBench: Administrative Work in Outpatient Neurology},
  author  = {Malik, Umang and Bhagat, Sohil and Kumar, Mayank and Shrivastava, Shuvi and Bedi, Suhana and Narayan, Aditya},
  journal = {arXiv preprint arXiv:2612.06078},
  year    = {2026}
}
```

The code is released under the [Apache License 2.0](LICENSE). The case files are covered by the [data use agreement](DATA_USE_TERMS.md) and are outside that licence.
