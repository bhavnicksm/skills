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
./scripts/link-skills.sh          # symlink all skills/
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

| Skill | Invoked by | Description |
| --- | --- | --- |
| [`/duck`](./skills/duck/SKILL.md) | User | Rubber-duck debugging and single-pathway code trace walkthroughs. |
| [`/xqc`](./skills/xqc/SKILL.md) | User | Decode rough novice prompts into exact senior domain concepts, then execute. |
| [`/swarm`](./skills/swarm/SKILL.md) | User | Split work into independent subtasks and run parallel subagents. |
| [`/grill`](./skills/grill/SKILL.md) | User | Interview one question at a time with a recommended answer first until aligned. |
| [`/boost`](./skills/boost/SKILL.md) | User | Iterative build, adversarial challenge, and verify loop for hard problems. |
| [`/goal`](./skills/goal/SKILL.md) | User | Run autonomously to completion with evidence-based verification checks. |
| [`/learn`](./skills/learn/SKILL.md) | User | Propose durable rules or skills from session corrections before writing. |
| [`/unslop`](./skills/unslop/SKILL.md) | User | Strip AI writing tells from prose while keeping the author's meaning and voice. |
| [`/deslop`](./skills/deslop/SKILL.md) | User | Remove AI-generated code slop from a diff or files while preserving behavior. |
| [`/10x`](./skills/10x/SKILL.md) | User | Honest, benchmark-driven optimization loop targeting a real 10x win. |
| [`/how`](./skills/how/SKILL.md) | User | Build a clear, code-grounded mental model of how a subsystem works end-to-end. |
| [`/why`](./skills/why/SKILL.md) | User | Uncover design rationale, tradeoffs, and git history behind why code exists as-is. |
| [`/game`](./skills/game/SKILL.md) | User | Turn any topic or concept into a playable self-contained interactive HTML learning game. |
| [`/bruh`](./skills/bruh/SKILL.md) | User | Skeptically audit a diff, commit, PR, or agent session for hidden assumptions and regressions. |
| [`/bakeoff`](./skills/bakeoff/SKILL.md) | User | Build 3–6 throwaway parallel prototypes side-by-side on one Paper or HTML canvas. |
| [`/cook`](./skills/cook/SKILL.md) | User | Autonomous multi-round visual/UI/3D/game polish loop with fixed captures and fresh critics. |
| [`/skill-issue`](./skills/skill-issue/SKILL.md) | User | Author 10 easy/medium/hard eval samples and benchmark a skill in isolation. |
| [`principle-boundary-discipline`](./skills/principle-boundary-discipline/SKILL.md) | Model | Validate, narrow types, and handle errors only at system boundaries; keep core logic pure. |
| [`principle-build-the-lever`](./skills/principle-build-the-lever/SKILL.md) | Model | Write small disposable scripts for repetitive edits, migrations, or checks instead of doing them by hand. |
| [`principle-cost-aware-delegation`](./skills/principle-cost-aware-delegation/SKILL.md) | Model | Match model, context, and turn budget to subtask complexity; keep work inline when delegation overhead outweighs savings. |
| [`principle-encode-lessons-in-structure`](./skills/principle-encode-lessons-in-structure/SKILL.md) | Model | Turn recurring mistakes into types, linters, tests, or schema checks instead of prose reminders. |
| [`principle-exhaust-the-design-space`](./skills/principle-exhaust-the-design-space/SKILL.md) | Model | Generate genuinely distinct competing designs before committing instead of patching the first idea. |
| [`principle-experience-first`](./skills/principle-experience-first/SKILL.md) | Model | Design from the user's lived experience backward to code, never from implementation convenience outward. |
| [`principle-fix-root-causes`](./skills/principle-fix-root-causes/SKILL.md) | Model | Trace failures to their underlying mechanism and fix the cause, never silence symptoms or retry blindly. |
| [`principle-foundational-thinking`](./skills/principle-foundational-thinking/SKILL.md) | Model | Nail core data structures, state invariants, and types before scaffolding features or UI. |
| [`principle-guard-the-context-window`](./skills/principle-guard-the-context-window/SKILL.md) | Model | Keep large files, verbose logs, and broad searches out of main context via filtering or scoped subagents. |
| [`principle-laziness-protocol`](./skills/principle-laziness-protocol/SKILL.md) | Model | Choose the smallest direct solution; do not add speculative layers, wrappers, or abstractions. |
| [`principle-make-operations-idempotent`](./skills/principle-make-operations-idempotent/SKILL.md) | Model | Design commands, writes, and retries so re-running after a partial failure converges safely. |
| [`principle-migrate-callers-then-delete-legacy-apis`](./skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md) | Model | Migrate every caller to the new API and delete the old path in the same effort — no dual-path shims. |
| [`principle-minimize-reader-load`](./skills/principle-minimize-reader-load/SKILL.md) | Model | Make control flow flat, explicit, and locally readable without chasing indirection. |
| [`principle-never-block-on-the-human`](./skills/principle-never-block-on-the-human/SKILL.md) | Model | Act autonomously on reversible work; only pause for genuinely irreversible or ambiguous product decisions. |
| [`principle-outcome-oriented-execution`](./skills/principle-outcome-oriented-execution/SKILL.md) | Model | Drive planned rewrites and migrations all the way to the target end state instead of stopping at phase boundaries. |
| [`principle-prove-it-works`](./skills/principle-prove-it-works/SKILL.md) | Model | Verify with fresh command output, tests, or live checks before claiming done — never trust stale or delegated claims. |
| [`principle-redesign-from-first-principles`](./skills/principle-redesign-from-first-principles/SKILL.md) | Model | Re-derive the clean design from scratch when a new requirement fights the existing structure instead of bolting on patches. |
| [`principle-separate-before-serializing-shared-state`](./skills/principle-separate-before-serializing-shared-state/SKILL.md) | Model | Isolate concurrent workers into separate files, branches, or worktrees before introducing locks or coordination. |
| [`principle-sequence-verifiable-units`](./skills/principle-sequence-verifiable-units/SKILL.md) | Model | Order multi-step changes so every intermediate commit compiles, passes tests, and is independently revertible. |
| [`principle-subtract-before-you-add`](./skills/principle-subtract-before-you-add/SKILL.md) | Model | Delete dead code, unused flags, and redundant layers before adding new code. |
| [`principle-type-system-discipline`](./skills/principle-type-system-discipline/SKILL.md) | Model | Make invalid states unrepresentable with narrow types, discriminated unions, and exhaustive checks. |

> Looking for generic TDD, planning, or frontend polish skills? Use [obra/superpowers](https://github.com/obra/superpowers), [mattpocock/skills](https://github.com/mattpocock/skills), or [pbakaus/impeccable](https://github.com/pbakaus/impeccable) alongside this repo.

## License & Credits

MIT — see [LICENSE](./LICENSE).

Banner imagery rotates via [`cdn.minha.sh/banners/skills`](https://cdn.minha.sh/banners/skills?theme=light) across 10 Bayer8-dithered engineering and aerospace subjects (NASA public domain: ISS, JWST, Artemis II, Goldstone DSN; ESO CC BY 4.0: ALMA, Paranal Observatory; Wikimedia Commons CC BY / CC BY-SA: VLA, UCSD Geisel Library, Golden Gate Bridge, Millau Viaduct), adapted from the dithering pipeline in [`bhavnicksm/radio`](https://github.com/bhavnicksm/radio).
