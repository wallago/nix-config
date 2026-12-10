# Don't run what won't exit

Never run a command that takes over the terminal, waits for input, or runs
until killed: the app itself, watchers (anything `--watch`), servers,
pagers, and any REPL.

Print the command and ask me to run it. I'll paste back what I see.

Long-but-finite is fine: a full CI gate, `nix flake check`, a test run.
Slow isn't the problem; not returning is.
