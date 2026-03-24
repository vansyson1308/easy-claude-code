# Easy Claude Code

**Transform Claude Code into a team of AI specialists.**

> 24 Expert Agents | 31 Slash Commands | MCP Integration | Self-Knowledge System

---

## Prerequisites

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and working
- Node.js 18+ (for MCP servers)
- A project directory where you want to use these kits

---

## Installation

### Option 1: Install Script (Recommended)

```bash
# 1. Clone this repo
git clone https://github.com/your-username/easy-claude-code.git

# 2. Install Engineer Kit into your project
cd /path/to/your/project
bash /path/to/easy-claude-code/engineer-kit/install.sh .

# 3. Install Marketing Kit (optional, same project or different)
bash /path/to/easy-claude-code/marketing-kit/install.sh .
```

The script copies agents, commands, hooks, settings, and CLAUDE.md into your project. If CLAUDE.md already exists, it asks whether to replace, append, or skip.

### Option 2: Manual Copy

```bash
# Copy the .claude folder and CLAUDE.md to your project
cp -r easy-claude-code/engineer-kit/.claude /path/to/your/project/
cp easy-claude-code/engineer-kit/CLAUDE.md /path/to/your/project/

# (Optional) Copy self-knowledge doc
cp easy-claude-code/engineer-kit/SELF-KNOWLEDGE.md /path/to/your/project/
```

### Option 3: Use Both Kits Together

```bash
# Install engineer kit first
bash easy-claude-code/engineer-kit/install.sh /path/to/your/project

# Then install marketing kit (agents and commands merge into .claude/)
bash easy-claude-code/marketing-kit/install.sh /path/to/your/project
```

Both kits share the `.claude/` directory — agents and commands merge together.

### After Installation

Your project should look like this:

```
your-project/
├── .claude/
│   ├── agents/        # Agent definitions (auto-detected by Claude Code)
│   ├── commands/      # Slash commands (auto-detected by Claude Code)
│   ├── hooks/         # Quality gate scripts
│   └── settings.json  # MCP servers + permissions
├── CLAUDE.md          # Team lead instructions (auto-loaded every session)
└── ... your project files
```

**No additional setup needed.** Open Claude Code in your project directory and everything works automatically.

---

## How to Use

### Step 1: Open Claude Code in Your Project

```bash
cd /path/to/your/project
claude
```

Claude Code automatically loads:
- `CLAUDE.md` — gives Claude its "team lead" identity
- `.claude/agents/*.md` — specialist agents available for delegation
- `.claude/commands/*.md` — custom slash commands you can type
- `.claude/settings.json` — MCP servers and permissions

### Step 2: Use Slash Commands

Type `/` in Claude Code to see all available commands. Here's how to use them:

**Engineer Kit Commands:**

```
/plan Add user authentication with JWT
```
Creates a detailed implementation plan. Claude delegates to the `planner` agent, which researches best practices, analyzes your codebase, and outputs a step-by-step plan in `./plans/`.

```
/cook Build the login page with form validation
```
Implements a feature with production quality. Claude follows the plan, writes code matching your project conventions, adds tests.

```
/fix The API returns 500 when email is empty
```
Delegates to `debugger` to find root cause, applies minimal fix, adds regression test.

```
/test Check if all tests pass after my changes
```
Runs your test suite, analyzes coverage, reports failures with details.

```
/review Check the auth module before I merge
```
Code review: correctness, security, performance, SOLID. Returns severity-rated findings.

```
/ship Verify everything is ready to deploy
```
Multi-agent quality gate: runs tester + code-reviewer + security-auditor. Returns pass/fail report.

```
/security Audit the API for vulnerabilities
```
OWASP Top 10 scan, auth review, dependency CVE check.

```
/cmp Commit and push my changes
```
Stages files selectively, writes conventional commit message, pushes.

```
/deploy Create a Dockerfile for this project
```
```
/optimize The homepage loads in 6 seconds
```
```
/docs Generate API documentation
```
```
/scaffold Add a new "products" feature
```
```
/hotfix Users can't login since the last deploy
```
```
/debug Why is memory usage growing over time?
```
```
/watzup What have I changed on this branch?
```

**Marketing Kit Commands:**

```
/blog Write about AI-powered customer service trends
```
```
/landing Create landing page copy for our new SaaS product
```
```
/campaign Plan a Black Friday promotion campaign
```
```
/keywords Find keywords for "project management software"
```
```
/seo-audit Check our homepage for SEO issues
```
```
/email-flow Design a welcome sequence for new signups
```
```
/social Create a Twitter thread about our product launch
```
```
/content-calendar Plan next month's social media content
```
```
/ads Set up Google Ads for our B2B product
```
```
/copy Write 3 headline variants for our pricing page
```
```
/funnel Design a lead generation funnel
```
```
/growth-sprint Run a 2-week growth experiment sprint
```
```
/competitor Analyze top 5 competitors in our market
```
```
/outreach Create cold email outreach for potential clients
```
```
/analytics Set up GA4 conversion tracking
```
```
/repurpose Turn this blog post into 10 pieces of content
```

### Step 3: Use Agents Directly

Besides slash commands, you can invoke agents directly in conversation:

```
Use the planner agent to research Next.js vs Remix for our new project
```

```
@debugger Investigate why the checkout flow fails on mobile
```

```
Ask the copywriter agent to write 5 email subject line variants
```

Claude routes to the right agent based on the `description` field in each agent's YAML frontmatter.

### Step 4: Combine Agents for Complex Tasks

The real power is chaining agents:

```
1. /plan Build a complete user dashboard
   → planner researches, creates plan in ./plans/

2. /cook Implement the dashboard following the plan
   → Claude implements, delegating to frontend-dev and backend-dev

3. /test Verify the dashboard works correctly
   → tester runs tests, reports coverage

4. /review Check quality before merge
   → code-reviewer scans for issues

5. /ship Final pre-deploy check
   → multi-agent quality gate

6. /cmp Commit and push
   → git-manager handles commit
```

---

## What's Inside

### Engineer Kit (12 Agents, 15 Commands)

| Agent | What It Does |
|-------|-------------|
| `planner` | Researches best practices, analyzes codebase, creates implementation plans |
| `frontend-dev` | Builds UI components, pages, forms with a11y and responsive design |
| `backend-dev` | Builds APIs, auth, middleware with validation and error handling |
| `database-admin` | Designs schemas, writes migrations, optimizes queries |
| `tester` | Runs tests, analyzes coverage, writes missing tests |
| `debugger` | Investigates bugs systematically, finds root causes |
| `code-reviewer` | Reviews code for quality, security, performance issues |
| `devops-engineer` | Creates Docker, CI/CD, deployment, monitoring configs |
| `security-auditor` | OWASP Top 10 audit, auth review, dependency scanning |
| `docs-manager` | Generates API docs, README, changelogs from code |
| `git-manager` | Manages commits, branches, PRs with conventions |
| `performance-optimizer` | Profiles, optimizes, tracks Core Web Vitals |

### Marketing Kit (12 Agents, 16 Commands)

| Agent | What It Does |
|-------|-------------|
| `content-strategist` | Writes SEO blog posts, landing pages, video scripts |
| `seo-specialist` | Keyword research, on-page/technical SEO, link building |
| `email-marketer` | Designs campaigns, automation flows, fixes deliverability |
| `social-media-manager` | Creates platform-native content, manages calendars |
| `paid-ads-specialist` | Google/Meta Ads setup, budget optimization, ROAS |
| `copywriter` | Headlines, CTAs, ad copy using PAS/AIDA/4U frameworks |
| `analytics-specialist` | GA4 setup, dashboards, attribution, A/B tests |
| `growth-hacker` | Designs experiments, ICE scoring, viral loops |
| `crm-specialist` | Pipeline design, lead scoring, automation workflows |
| `brand-strategist` | Voice & tone, positioning, messaging hierarchy |
| `funnel-architect` | Funnel design, conversion optimization, launch sequences |
| `outreach-specialist` | Cold email, LinkedIn sequences, partnership outreach |

---

## MCP Integration

Both kits include `context7` MCP pre-configured in `.claude/settings.json`. This gives Claude access to **up-to-date documentation** for any library.

To add more MCP servers, edit `.claude/settings.json` in your project:

```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@anthropic-ai/context7-mcp@latest"]
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": { "GITHUB_PERSONAL_ACCESS_TOKEN": "your-token" }
    }
  }
}
```

After editing, restart your Claude Code session for changes to take effect.

---

## Why This Architecture

| Problem | How We Solve It |
|---------|----------------|
| Long CLAUDE.md wastes tokens | CLAUDE.md is 75 lines. Knowledge lives in agents. |
| Context window fills up fast | Agents run in separate contexts (parallel, isolated) |
| Generic code doesn't fit project | Every agent reads existing code before writing |
| Inconsistent quality across sessions | Quality defaults baked into agent definitions |
| No structure to complex tasks | Commands provide consistent workflows |

---

## Customization

### Add a New Agent

Create `.claude/agents/your-agent.md`:

```yaml
---
name: your-agent
description: "When to use this agent and what it does.\n\n<example>\nuser: \"example request\"\nassistant: \"I'll use your-agent to handle this.\"\n</example>"
model: sonnet
tools: Read, Edit, Write, Glob, Grep, Bash
---

Your agent's expertise and instructions here.
```

### Add a New Command

Create `.claude/commands/your-command.md`:

```
Brief description of what this command does.

Delegate to `your-agent` subagent: $ARGUMENTS

Any additional instructions (keep it to 3-10 lines).
```

### Modify Existing Agents

All agent files are plain markdown. Edit them to fit your needs:
- Adjust quality standards
- Add project-specific conventions
- Change the `model` (opus for complex tasks, haiku for simple ones)
- Restrict `tools` for safety

---

## Troubleshooting

**Commands don't show up when I type `/`**
- Make sure `.claude/commands/` exists in your project root
- Restart Claude Code session (commands are loaded at session start)

**Agents aren't being used**
- Check that `.claude/agents/` exists with `.md` files
- Verify YAML frontmatter has `name` and `description` fields
- Try explicitly: "Use the planner agent to..."

**MCP server not connecting**
- Run `npx -y @anthropic-ai/context7-mcp@latest` manually to check it works
- Restart Claude Code after changing `.claude/settings.json`
- On Windows, MCP may need additional setup — see [Claude Code docs](https://docs.anthropic.com/en/docs/claude-code)

**Both kits installed but some commands conflict**
- Agent names are unique across both kits (no conflicts)
- If you have custom commands with the same name, the last installed wins

---

## License

MIT License. See [LICENSE](LICENSE) for details.
