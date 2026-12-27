# Grrrds for Claude Code

Asks before a new skill, slash command, subagent or connector is used for the first time, and refuses ones with serious warning signs.
Everything runs on your computer.

- **New, with no known problems:** you're asked once. Your yes is remembered until the item changes.
- **Marked Check, or changed since you approved it:** you're asked every time, until you approve it in your terminal.
- **Marked Stop:** refused, until you approve it in your terminal.
- **Risky actions:** you're asked before private keys are sent out, your home folder is wiped, or a download is run straight away.
- **Start of a session:** connectors and hooks can start by themselves, so new ones are named once.

"No known problems" isn't a promise of safety. A carefully worded skill can get past pattern checks. Keep your regular antivirus too.

## Needs

A Mac or Linux computer with Python 3.9 or newer as `python3`. It installs nothing else. On Windows, use the command-line tool instead.
If `python3` is missing, the plugin can't check anything, and Claude Code shows a message that says so.

## Set up

Install it from inside Claude Code 2.1.275 or newer:

    /plugin install grrrds --marketplace mannystatus/grrrds-claude

Then start a new session. Grrrds shows the command that approves what you already have. Run it in your own terminal, not through Claude.

## What it does on your computer

- **Reads:** Claude Code's skills, commands, subagents, plugins, hooks and connector settings, and those of the open project. When you run a scan
  yourself, also those of other AI apps, your code editors' extensions, and version records. It never opens `.env` or sign-in files.
- **Writes:** only its own folder, `~/.grrrds`: approvals, daily totals, and a log of tool names and reasons. Not your messages or files.
- **Runs programs:** never from a hook. A scan that you start may ask installed programs for their version.
- **Goes online:** never by itself. Only `updates --online`, typed by you, asks npm and GitHub for the newest versions of AI tools.
- **Telemetry:** none. It never approves an action for you, and never changes Claude Code's settings.

A program already running as you could edit the approvals or remove the plugin.

## License

Apache License 2.0. See `LICENSE`, and `NOTICE` for the fonts and lists by others. The Grrrds name and logo aren't included.
