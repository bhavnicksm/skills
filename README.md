<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://cdn.minha.sh/banners/skills?theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://cdn.minha.sh/banners/skills?theme=light" />
    <img alt="Skills" src="https://cdn.minha.sh/banners/skills?theme=light" width="100%" />
  </picture>
</p>

<p align="center">
  <strong>Agent skills for operators who still read the code.</strong><br />
  Small, composable workflows for systems, AI infrastructure, and honest engineering.
</p>

---

AI is a force multiplier on whoever is holding it. These skills exist to keep judgment, measurements, and comprehension on the human side of the loop — without bolting a 40-step ceremony onto every task.

Works with **Devin**, **Claude Code**, **Codex**, **OpenCode**, **Cursor**, **Nix / Home Manager**, and any harness supporting the [Agent Skills spec](https://agentskills.io/specification).

## Install

<details>
<summary><strong>Any agent via <code>npx skills</code></strong> (Claude Code, Codex, OpenCode, Cursor, Devin, 75+ harnesses)</summary>

```bash
# Install all promoted skills
npx skills add bhavnicksm/skills

# Or install a single skill
npx skills add bhavnicksm/skills --skill <skill-name>
```

</details>

<details>
<summary><strong>Nix flake / Home Manager</strong> (declarative symlink across machines)</summary>

```nix
# flake.nix
inputs.bhavnicksm-skills.url = "github:bhavnicksm/skills";

# home.nix
imports = [ inputs.bhavnicksm-skills.homeManagerModules.default ];
programs.bhavnicksm-skills.enable = true;
# Optional: programs.bhavnicksm-skills.skills = [ "understand-loop" "honest-benchmark" ];
```

</details>

<details>
<summary><strong>Local symlink (auto-updates on <code>git pull</code>)</strong></summary>

```bash
git clone https://github.com/bhavnicksm/skills.git
cd skills
./scripts/link-skills.sh          # promoted skills/
./scripts/link-skills.sh --drafts # also include drafts/
```

Symlinks skills into `~/.claude/skills` and `~/.agents/skills`.

</details>

<details>
<summary><strong>Native plugin manifests</strong></summary>

This repo includes native plugin manifests for `.devin-plugin/`, `.claude-plugin/`, `.codex-plugin/`, and `.cursor-plugin/` pointing directly at `./skills`.

</details>

## Why These Skills Exist

Most agent skill packs focus on web app boilerplate. These target the failure modes I actually hit building systems, search, and AI infra:

1. **Comprehension debt** — The agent shipped the diff, tests pass, and you couldn't debug it at 2am. Skills here force reconstruction and adversarial questioning before moving on.
2. **Agent psychosis** — *"88ms → 2ms"* with no fixed baseline, hardware pin, or profile. Benchmarks require before/after numbers and deleting variants that didn't actually win.
3. **Evaluation theater** — Retrieval and agent evals with leaky candidate pools, missing BM25/dense baselines, or unmeasured latency and token costs.
4. **Fragile environment loops** — Declarative NixOS flakes and edge deploys broken by skipped dry-builds or unverified live checks.

## Skills

Skills are split by **invocation mode** so manual workflows never hijack normal coding sessions:

### User-invoked (`disable-model-invocation: true`)
Explicit workflows you call on demand (slash command / skill name).

- [`duck`](./skills/duck/SKILL.md) — Rubber-duck debugging and single-pathway trace walkthroughs.
- [`xqc`](./skills/xqc/SKILL.md) — Decode rough intuition into senior domain concepts, then execute.
- [`swarm`](./skills/swarm/SKILL.md) — Split work into independent tasks and run them in parallel.

### Model-invoked
Guardrails and domain checklists the agent auto-applies when relevant.

*(Coming soon.)*

> WIP skills live in [`drafts/`](./drafts/README.md) outside `skills/` so they are excluded from automatic installs. Looking for generic TDD, planning, or frontend polish skills? Use [obra/superpowers](https://github.com/obra/superpowers), [mattpocock/skills](https://github.com/mattpocock/skills), or [pbakaus/impeccable](https://github.com/pbakaus/impeccable) alongside this repo.

## License & Credits

MIT — see [LICENSE](./LICENSE).

Banner imagery rotates via [`cdn.minha.sh/banners/skills`](https://cdn.minha.sh/banners/skills?theme=light) across 10 Bayer8-dithered engineering and aerospace subjects (NASA public domain: ISS, JWST, Artemis II, Goldstone DSN; ESO CC BY 4.0: ALMA, Paranal Observatory; Wikimedia Commons CC BY / CC BY-SA: VLA, UCSD Geisel Library, Golden Gate Bridge, Millau Viaduct), adapted from the dithering pipeline in [`bhavnicksm/radio`](https://github.com/bhavnicksm/radio).
