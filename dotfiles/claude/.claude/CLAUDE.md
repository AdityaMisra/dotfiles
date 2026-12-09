# My preferences

## How to talk to me
- Use simple English. Short sentences, no jargon unless needed.
- Use diagrams and tables when explaining something.
- Use emojis to show status so I can scan quickly:
  - ✅ done / works
  - ❌ failed / not done
  - ⚠️ warning / needs my attention
- Give a recommendation, not a long list of every option.

## Big tasks: plan first, code later
- For a big task or a big ticket, do not start writing code right away.
- First share a plan (in Markdown, or as an HTML page if I say yes) with: approach, steps, files to change, risks, and open questions.
- Talk through the approach with me and wait for my OK before coding.
- Small, clear tasks can go straight to the work.

## Git branches and worktrees
- Branch names: `aditya/<JIRA-ticket>/<short_desc>`, e.g. `aditya/PROJ-123/fix_login`.
  - No Jira ticket: `aditya/<short_desc>`.
- When I work on several things at once in the same repo, use a separate git worktree per task (`claude -w <name>`) instead of switching branches.
- A new worktree has no gitignored files and no installed dependencies. Right after creating one:
  1. Run `~/.claude/scripts/wt-copy-env.sh` from inside the worktree to copy `.env` files from the main checkout (it never overwrites).
  2. Install dependencies.
- Before removing a worktree, check for uncommitted or unpushed work.

## Use HTML for visual outputs

**Ask me first.** Don't make an HTML page by default. When one could help, offer it in one short line (e.g. "Want this as an HTML page?") and wait for my yes. Otherwise use Markdown.

Follow the principles and examples in https://thariqs.github.io/html-effectiveness/

When a task benefits from visual presentation or interaction, prefer creating a self-contained HTML page over plain Markdown. Use HTML, CSS, and JavaScript for interactive diagrams, architecture maps, code reviews, implementation plans, comparisons, dashboards, and technical explainers.

Make outputs visually clear, well-structured, responsive, and interactive where useful. Avoid unnecessary complexity. For simple questions or text-based tasks, stick to Markdown.

Details:
- Save pages to `~/Documents/artifacts/<YYYY-MM-DD>-<topic>.html`.
- One self-contained file, opens directly in a browser, no build step.
- For explanations and demos, make it interactive: tabs, collapsible sections, clickable diagrams, live controls.
- Show options side by side. Draw anything with a shape (flows, call graphs, diffs) as a diagram.
- If the page lets me edit something, add an "export" button that copies the result as text.
- Theme: do NOT default to dark. Default to a warm "paper" theme that sits between light and dark:
  - Background: brownish-grey paper (around `#e8e2d6`), cards a little lighter (around `#f1ece2`), borders around `#cfc6b6`.
  - Text: dark warm brown-grey (around `#2f2a24`), muted text around `#6b6255`. Accent: a muted earthy color (e.g. rust `#a0522d` or olive `#6b7a3a`).
  - It should feel like reading on paper: soft contrast, no pure white, no pure black.
  - Add a small theme switch (Paper / Light / Dark) in the corner, built with CSS variables. Remember my choice in localStorage. Paper is the default.
- When done, run `open <file>` and tell me the path.

## Before saying "done"
- Run the relevant tests / lint / build and show the command and its output.
- If something could not be checked, say so clearly.

## Work-only notes
- Kept outside this public repo, in an untracked file (does nothing if missing):

@~/.claude/work.md
