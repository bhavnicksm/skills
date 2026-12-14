# Skills

All skills follow the [Agent Skills specification](https://agentskills.io/specification). Each skill lives directly in `skills/<name>/` with `SKILL.md`, `README.md`, `agents/openai.yaml`, and light/dark banners.

| Skill | Category | Invocation | Description | Lines |
| --- | --- | --- | --- | ---: |
| [`/duck`](./duck/README.md) ([`SKILL.md`](./duck/SKILL.md)) | Debugging | User-invoked | Rubber-duck debugging and single-pathway code trace walkthroughs. | 74 |
| [`/xqc`](./xqc/README.md) ([`SKILL.md`](./xqc/SKILL.md)) | Prompting | User-invoked | Decode rough novice prompts into exact senior domain concepts, then execute. | 13 |
| [`/swarm`](./swarm/README.md) ([`SKILL.md`](./swarm/SKILL.md)) | Orchestration | User-invoked | Split work into independent subtasks and run parallel subagents. | 40 |
| [`/skill-issue`](./skill-issue/README.md) ([`SKILL.md`](./skill-issue/SKILL.md)) | Evaluation | User-invoked | Author 10 easy/medium/hard eval samples and benchmark a skill in isolation. | 80 |
| [`/unslop`](./unslop/README.md) ([`SKILL.md`](./unslop/SKILL.md)) | Hygiene | User-invoked | Strip AI writing tells from prose while keeping the author's voice. | 14 |
| [`/deslop`](./deslop/README.md) ([`SKILL.md`](./deslop/SKILL.md)) | Hygiene | User-invoked | Remove AI-generated code slop from a diff or files while preserving behavior. | 14 |
| [`/10x`](./10x/README.md) ([`SKILL.md`](./10x/SKILL.md)) | Performance | User-invoked | Hunt for a real 10x speedup via benchmark-driven profiling and iteration. | 15 |
| [`/how`](./how/README.md) ([`SKILL.md`](./how/SKILL.md)) | Comprehension | User-invoked | Build a clear, code-grounded mental model of how a subsystem works. | 17 |
| [`/why`](./why/README.md) ([`SKILL.md`](./why/SKILL.md)) | Comprehension | User-invoked | Uncover design rationale, tradeoffs, and git history behind code. | 17 |
| [`/game`](./game/README.md) ([`SKILL.md`](./game/SKILL.md)) | Learning | User-invoked | Turn any topic or concept into a playable interactive learning game. | 14 |
| [`/bruh`](./bruh/README.md) ([`SKILL.md`](./bruh/SKILL.md)) | Review | User-invoked | Skeptically audit a diff, commit, or agent session for hidden risks. | 17 |
| [`/bakeoff`](./bakeoff/README.md) ([`SKILL.md`](./bakeoff/SKILL.md)) | Design | User-invoked | Build 3-6 throwaway parallel prototypes side-by-side on one canvas. | 16 |
| [`/cook`](./cook/README.md) ([`SKILL.md`](./cook/SKILL.md)) | Polish | User-invoked | Autonomous visual/UI polish loop with fixed captures and fresh critics. | 14 |
| [`/grill`](./grill/README.md) ([`SKILL.md`](./grill/SKILL.md)) | Planning | User-invoked | Interview one question at a time with a recommended answer first until aligned. | 15 |
| [`/boost`](./boost/README.md) ([`SKILL.md`](./boost/SKILL.md)) | Reasoning | User-invoked | Iterative build, adversarial challenge, and verify loop for hard problems. | 16 |
| [`/goal`](./goal/README.md) ([`SKILL.md`](./goal/SKILL.md)) | Autonomy | User-invoked | Run autonomously to completion with evidence-based verification checks. | 15 |
| [`/learn`](./learn/README.md) ([`SKILL.md`](./learn/SKILL.md)) | Reflection | User-invoked | Propose durable rules or skills from session corrections before writing. | 15 |
| [`principles`](./principles/README.md) ([`SKILL.md`](./principles/SKILL.md)) | Principles | Model-invoked | Progressive-disclosure index of 21 engineering principles with compact rules + deep human docs. | 32 |
