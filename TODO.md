
- fix awesome :kill() for clients
- live updates of symlinks for home-manager
- configure kernel
- configure ly
- configure bootloader
- disable all pagers globally

- make a language server bats test harness for having deterministic tests for
  the LSP

- fix slock patch not applying

- possibly investigate using ghostty instead?

- new tab should be in the same directory as the current one, not $HOME
- ask a forum how to do it

- make your shell have $ for the first tab $$ for the second, etc.

- vim completion for files sorted by mtime, not name

---

Skill for writing your makefiles

---

when writing a CPP language server use the CPP Core Guidelines are warnings and
hints and errors and such in diagnostics

---

using vim's errorfile concept for joining with neovim diagnostics

create a plugin for this maybe

so on an event that populates the quickfix lists you pass populate diagnostics
with the contents of it

---

plugin for gf that uses vim compiler error files as well to support gf for the
output of any compiler error

---

contribute to vim a compiler plugin for clang-tidy and oelint-adv

---

This seems to implement what you wanted, the core guidelines linting

clang-tidy -checks='cppcoreguidelines-*' main.cpp -- -std=c++20


---

anakins-agents the top level agent has no tools only can call subagents that
have the tools so that the top level agent is not blocked


---

Make a template cli tool that is essentially your kconfig resume builder but
with technologies that can be used to create projects from configurable
templates.

skills
test frameworks
Makefiles
cqfd vs nix
cocogitto

---

come up with a system to automate maintaining all the projects you want to show
off on your github. obviously automated with dependabot and AI agents to bump
versions and typical maintenance like that

---

Neovim plugin for playing music

---

Neovim review application that reuses the :<range> thing that :Ai has so that
you can amend it in a review buffer where you can add your notes.

---

Neovim git plugin for good highlighting and more intelligent git signs for
reviewing commits

Like currently with git signs I only get the current unstaged changes, but how
can I use that for reviewing older commits?

You need to write your own git plugin obviousky reuse as much built-in
functionality as possible

---

keep a tier list of every CLI tool you cover when you make youtube videos about
the source code walkthroughs

---

make vimos have a better CVE tracking setup than ubuntu

---

write language servers for actual languages like a french language server

It can give you diagnostics for improper grammar and the like
Hover could provide definitions or translations to english

This will give you a great opportunity to understand the structure of the
language

---

cqfd fork that works how you want replace ini with something thats a little
cleaner

checks if init is necessary and does it automatically by default so you never
need to manually run init, but still supports running it manually

only support podman, for security reasons

---

Fix folding #if macros properly in vim everytime because its so inconsistent

---

kconfig menu but for templates

Automate SECURITY.md generation, possibly from templates
Add openssf score card integration template
Add privateer + openssf CI template

The templates will also include solutions for automated regular AI maintainers
or like dependabot if thats easier

---

folding on PS1 in vim terminals like this for moving around your terminal

```
(nix) 2 master 13:45 $ bash -x configure
+--100 lines: sfdjhk-------------------
(nix) master 13:45 $ ./configure --help
+--100 lines: sfdjhk-------------------
(nix) master 13:45 $ ./co
```

It closes at your PS1 but also at the defaults of common shells so it will need
to support this

