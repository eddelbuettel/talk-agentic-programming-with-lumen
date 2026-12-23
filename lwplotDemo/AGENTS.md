# AGENTS.md: Instructions

Guidance for working in this repository. 

## Project

Packages `lwplot` is a very experimental lower-dependency port of package
`lwplot`, starting from an older version 0.0.2.

It builds fine, but errors on examples and some tests. (One warning
about compilation is due only to local compiler flags.)

## Create a Patch

Try to create a patch file so that examples and tests pass.

Ignore all other changes. Do not replace dependencies or test frameworks.

## Release workflow

- You can increase `DESCRIPTION` by a micro release, i.e. 'x.y.z' to
  'x.y.z.1' (or from 'a.b.c.d' to 'a.b.c.d.1').
- Do not update any `README.md`, `NEWS.md` or `ChangeLog` files.
- Use files present in this directories, and use `~/lab/lib` for temporary installations.
- Create a 'patch' file using `diff` as there are no git repositories here. 
- Summarise everything with a detailed outline 'PLAN.md' and an overview 'SUMMARY.md'.
- Do not force anything. If there is a blocker, note it and move on.

## Building and verifying

- Use `R CMD INSTALL ` to install from source directory or source tar.gz file.
- Use `R CMD build .` to create a source tar.gz. 
- Use `R CMD check --no-manual --no-vignettes` on the source tar.gz. 
- Use `~/lab/lib` as a directory to install into, and where to install dependencies.
- Ignore any latex or pdf issues with the manual and the vignettes.
- Do not add code comments unless asked.

## Plan

- Write a concise and succinct file 'PLAN.md' in this directory summarizing your changes.

## Skill

Follow the skills in 
- /home/edd/git/agents/skills/git.md for instructions on handling git files;
- /home/edd/git/agents/skills/markdown.md for instructions on markdown writing;
- /home/edd/git/agents/skills/patch.md for instructions on writung patches;
- /home/edd/git/agents/skills/sources.md for instructions on handling source files;
- /home/edd/git/agents/skills/tinyverse.md for general tinyverse principles for R packages.
