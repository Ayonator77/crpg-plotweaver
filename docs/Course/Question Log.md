---
tags: [course, meta]
---

# Question Log

Back to [[How This Course Works]].

Every question you ask while working through a lesson goes here, with what it showed was missing from the lesson. Claude reads this before writing each new lesson, so that the gaps don't come back. The **Patterns** section is the short version: what lessons now explain by default.

## Patterns

What new lessons do because of the questions below:

- **Tools: exact clicks, not just names.** When a lesson says "open X" or "look at panel Y", it says *where* that is and how to open it if it isn't on screen. Don't assume the tool's default layout matches the lesson. (0.2)
- **Paths: full and quoted.** Commands that hand a file to another program use full paths, quoted because of the space in `Crpg Plotweaver`. Relative paths only appear where the starting folder is stated. (0.2)
- **Expected error messages.** If a likely mistake produces a specific message, the lesson quotes the message and says what it means. (0.2)
- **Scope as the debugger shows it.** Any lesson that uses the debugger to look at variables reminds you that what you see depends on the selected Call Stack frame. (0.2)
- **`when` and compile-time constants get an `else` and a table.** When a lesson uses a built-in constant (`ODIN_DEBUG`, `ODIN_OS`), it lists the constants with their types, shows `when ... else`, and gives the exact commands for each build. (0.1)
- **Build scripts are Claude's.** Lessons explain the scripts and ask you to read and test them, never to write them. (0.1, 0.2)
- **Always show the real command, never only the script.** When a lesson says "use `build.bat`", it also gives the full `odin` command the script runs. (0.1)
- **Explain by showing what changes.** A term like "debug build" is defined by what it does to the output, with evidence from this machine (assembly, sizes, the debugger), not by naming a flag or a script. A one-line definition doesn't count as an explanation. (0.1)
- **Boilerplate is given in full, then walked through.** API ceremony (SDL start-up, window, event pump, event fields, and later the D3D11 device and swap chain) comes as a compiled listing. After it come a line-by-line walkthrough (arguments, return values, failure, real output) and tasks to change it, break it and observe it. Withholding it only sends you to copy a stranger's version. The idea the lesson teaches stays spec plus hints. API names (flags, constants, event types) are given too, never left as "find it in the binding". Reading source is a skill that's taught where it is the point, as in Gate A. (0.1)
- **Every lesson builds the engine.** Labs alone don't get the engine written. Every lesson ends with in-depth *Engine work* in `src/`, and every module ends with an engine step. (0.2, course-wide)

## Log

| Date | Lesson | Question | Kind | What it showed | Lesson change |
|---|---|---|---|---|---|
| 2026-11-28 | [[0.2 The debugger]] | RAD Debugger: "error starting F:/raddbg/bin/a02_example.exe: cannot find the file" | Tooling | The lesson's `raddbg bin\a02_example.exe` uses a relative path, which the debugger resolved from its own folder. | Full quoted path. The error is explained. New tip on targets. |
| 2026-11-28 | [[0.2 The debugger]] | How do I fix or edit a target in the Targets panel? | Tooling, UI | The lesson never mentioned targets or the Targets panel. | Tip: Save To Project, the expand arrow, Working Directory, Add Target, delete. |
| 2026-11-28 | [[0.1 From notebook to executable]] | In engine task E1, how do I check whether it's a release or debug build? | Concept | The lesson named `ODIN_DEBUG` but only showed `when` with a comparison (`ODIN_OS == .Windows`), with no `else`, and didn't say a `bool` constant can be the whole condition or which commands make each build | Table of build constants and their types, a `when ... else` example, the exact debug and release commands, and a hint for "both builds print the same" |
| 2026-11-28 | [[0.1 From notebook to executable]] | How do I do a debug build (I thought release was `odin run src`), and what is a debug build? | Concept, tooling | The lesson never said what a plain build without flags is, so "no `-debug`" read as "release". The three effects of `-debug` weren't listed in one place | Callout in E1: three kinds of build in a table (debug info, `ODIN_DEBUG`, optimisation, use), quoting `odin build -help`, and why plain `odin run src` stops working with `pw:` imports |
| 2026-11-28 | [[0.1 From notebook to executable]] | Follow-up: give me the actual command for a debug build, and explain in depth what a debug build is. A one-line answer, or "it's what build.bat gives you", isn't useful | Concept | Scripts hid the real command. "Debug build" was defined by its flag, not by what it changes in the output | New subsection "What a debug build actually is": the full commands, and the three effects of `-debug` shown with real assembly (`.cv_loc` line notes, variables at stack offsets, and `count_successes` folded to 15 and 5 under `-o:speed`), with sizes |
| 2026-11-28 | Course-wide | Can there be a run script for labs too, and can VS Code help? | Tooling | Typing build commands for labs and the engine every time was slowing you down | `lab.bat` and `labdebug.bat`, VS Code tasks with clickable compiler errors. Documented in [[How This Course Works#Working a lab]] and 0.1 E2 |
| 2026-11-28 | Course-wide | You can write the build scripts, I don't care about that | Request | Batch syntax isn't something you want to spend time on | Claude wrote `build.bat` (with `release`), `run.bat` and `debug.bat`. 0.1 E2 and 0.2 E1 now explain and test the scripts instead of asking you to write them |
| 2026-11-28 | Course-wide | The course should make me write actual engine code after each lesson or stage, in depth. The old engine can be deleted and rebuilt from scratch (D3D11 for graphics). | Request | Labs and examples didn't add up to an engine. The old `src/` was snippet-typed OpenGL. | Old engine retired (tag `old-engine`). *Engine work* sections in 0.1–0.6, [[0.6E Engine step - Frame readout]], Gate A builds `tools/hexdump` and engine byte readers, Curriculum Map has an *Engine work* column through Stage 1 |
| 2026-11-28 | [[0.1 From notebook to executable]] | Boilerplate like the SDL3 setup should be given as code and then explained step by step. If it isn't given, I'll look it up and probably copy it | Request | E3 asked you to work out SDL's API from hints, which invites copying an unexplained snippet from the web | E3 now gives `platform.odin` and `main.odin` in full, with a line-by-line walkthrough and five tasks (run, forced failure, resizable, event stream, missing DLL). 0.3 E3 gains a table of SDL event fields. New rule 6 in [[How This Course Works]] |
| 2026-11-28 | [[0.1 From notebook to executable]] | What is the resizable flag? I don't want to dig through files for it | Tooling | Task 3 still sent you hunting through the binding for an API name, which goes against the boilerplate rule | Task 3 names `.RESIZABLE` and `sdl.WINDOW_RESIZABLE`, and asks which event reports the new size |
| 2026-11-28 | [[0.2 The debugger]] | How do I look at locals? Watch says "easy could not be found" while I'm paused inside `count_successes`. | Tooling, concept | The default layout had no Locals tab, and the lesson didn't say how to open one. Frame scope wasn't explained in the place you'd meet it. | "Set up the panels" section. Step 4 explains the stop on the signature line and selected-frame scope. Check yourself Q7. |
