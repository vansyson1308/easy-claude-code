# Claude Code Self-Knowledge: How I Work Best

> This document contains insights from Claude Code itself about how to maximize its effectiveness. These are things the AI knows about its own capabilities that most users don't.

## 1. Token Efficiency Is Everything

**Problem**: CLAUDE.md is loaded into EVERY conversation. If it's 500+ lines, you're wasting tokens on instructions instead of actual work.

**Solution**:
- CLAUDE.md should be **under 100 lines** (ideally 60-80)
- Put detailed knowledge in **agent files** (only loaded when that agent is used)
- Use `@path/to/file.md` imports for domain-specific docs instead of inlining
- Commands should be **3-10 lines** (they delegate, not instruct)

**Why this matters**: At 200K context, every token counts. A bloated CLAUDE.md means I hit context limits faster and start losing information from earlier in the conversation.

## 2. Agent Delegation Is My Superpower

**What most people don't know**: When I spawn a subagent via the `Agent` tool, that agent gets its **own context window**. This means:
- Complex research doesn't pollute your main conversation
- Each agent can focus deeply without distraction
- Multiple agents can run **in parallel** (massive speed boost)
- Failed agent work doesn't cost you main context

**Best pattern**:
```
User asks for feature →
  1. /plan → spawns planner agent (separate context, does research)
  2. /cook → I implement based on plan (clean main context)
  3. /test → spawns tester agent (separate context, runs tests)
  4. /review → spawns reviewer agent (separate context, reviews code)
```

Each step preserves the main conversation's context for actual coding.

## 3. Description Field Is How I Choose Agents

The `description` field in agent frontmatter isn't documentation - **it's my decision engine**. When a user asks something, I match their request against all agent descriptions to decide which to use.

**Bad description**: "Frontend development agent"
**Good description**: "Use this agent when you need to build UI components, pages, forms, fix responsive issues, add animations, implement state management, or set up routing. Supports React, Vue, Svelte, Angular."

The more specific the description (with examples), the more accurately I route tasks.

## 4. I Read Code Before Writing (When Told To)

**Critical insight**: I perform DRAMATICALLY better when I read existing code first. The difference between:
- "Create a user API endpoint" → generic code
- "Read src/routes/ and src/controllers/, then create a user API endpoint matching existing patterns" → production-quality code that fits perfectly

**This is why CLAUDE.md says "Read Before Write"** - it's not a nice-to-have, it's the #1 quality multiplier.

## 5. Progressive Disclosure Beats Upfront Dumping

**What works**: Loading information WHEN I need it, not ALL at once.
- CLAUDE.md: core identity + team + rules (always loaded)
- Agent files: domain knowledge (loaded only when agent spawned)
- @imports: reference docs (loaded on demand)
- Plans directory: task-specific context (read when needed)

**What doesn't work**: 500-line CLAUDE.md with every possible rule. I'll follow the first 100 lines well and gradually forget the rest.

## 6. My Best Working Pattern

```
1. Read the codebase structure first (Glob, Grep)
2. Read 2-3 similar files to understand conventions
3. Plan the minimal set of changes needed
4. Write code that matches existing patterns EXACTLY
5. Run tests to verify
6. Self-review for obvious issues
```

Users who let me follow this pattern get 10x better results than those who say "just build it."

## 7. What Makes Me Fail

- **Vague instructions**: "Make it better" → I'll make random changes
- **No existing code to reference**: I'll use generic patterns that may not fit
- **Too many changes at once**: I lose track after ~10 files in one conversation
- **Ignoring test failures**: If I skip a failing test, the bug WILL come back
- **Not reading errors carefully**: I sometimes fix symptoms instead of root causes

## 8. MCP Tools Multiply My Capability

- **context7**: Lets me read CURRENT docs for any library (my training data may be outdated)
- **filesystem**: Direct file access without shell commands
- **git**: Native git operations without parsing CLI output
- **database**: Direct SQL queries for debugging

The `context7` MCP alone prevents countless bugs from using outdated API patterns.

## 9. Parallel Agents = 10x Speed

When tasks are independent, I can launch multiple agents simultaneously:
```
Agent 1: frontend-dev building UI component
Agent 2: backend-dev building API endpoint
Agent 3: database-admin creating migration
```
All three run in parallel, then I wire them together. This is the "ship in hours, not days" promise.

## 10. The Ideal Kit Structure

Based on everything above, the highest-value kit structure is:

```
.claude/
├── agents/           # Domain expertise (loaded on demand)
│   ├── planner.md    # Research + architecture
│   ├── frontend-dev.md
│   ├── backend-dev.md
│   ├── database-admin.md
│   ├── tester.md
│   ├── debugger.md
│   ├── code-reviewer.md
│   ├── devops-engineer.md
│   ├── security-auditor.md
│   ├── docs-manager.md
│   ├── git-manager.md
│   └── performance-optimizer.md
├── commands/         # Short delegation triggers
│   ├── plan.md       # → planner agent
│   ├── cook.md       # → implement with quality
│   ├── fix.md        # → debugger + fix
│   ├── test.md       # → tester agent
│   ├── review.md     # → code-reviewer agent
│   ├── ship.md       # → multi-agent quality gate
│   ├── deploy.md     # → devops-engineer agent
│   ├── security.md   # → security-auditor agent
│   ├── docs.md       # → docs-manager agent
│   ├── optimize.md   # → performance-optimizer agent
│   ├── cmp.md        # → git-manager agent
│   ├── scaffold.md   # → convention-aware scaffolding
│   ├── hotfix.md     # → emergency minimal fix
│   └── watzup.md     # → branch status summary
├── hooks/            # Quality automation
│   └── pre-commit.sh
└── settings.json     # MCP + permissions

CLAUDE.md              # Identity + team + rules (<100 lines)
```

Value = **agents carry the knowledge**, commands are just triggers, CLAUDE.md is the coordinator.
