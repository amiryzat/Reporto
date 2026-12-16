# Project Map (begin.md): CSC566 Image Processing Lab Reports

Start of a new session: read this file, then run the **Startup reading** list below before doing anything else. After that, wait for the user's trigger.

## Purpose
This folder generates MATLAB lab reports (`.docx`, then `.pdf`) for CSC566: Image Processing, class CDCS230 6B. There are three report formats:

| Format | Rules file | Trigger | Student |
|---|---|---|---|
| Owner's report (labs in `Owner/`) | `claude.md` | "begin" or "Lab N next" | MOHAMAD AMIR IZZAT BIN ROSDI, ID 2025394889 |
| Friend's report | `friend.md` | "begin friend" | NURIN SYAFA IRDINA BINTI ROSIDI, ID 2025136601 |
| Adli's report | `adli.md` | "begin adli" | MUHAMMAD ADLI FADHLAN BIN AZAME, class CDCS2306B, ID 2025180775 |

Profiles are switched by naming them ("follow adli", "friend profile", "my profile"). The switch table and a style summary for each profile are at the top of `claude.md`.

Each lab handout is a PDF (LAB LESSON ONE, TWO, THREE) with the questions. The user supplies the screenshots, drops them in the project root, and Claude renames and files them.

## Startup reading (do all of these)
1. `claude.md`: owner's report rules. Read fully. (It also gets auto-loaded as CLAUDE.md.) Despite the title "Lab Lesson One", the Folder layout, Multiple result images and Output file names sections apply to every lab.
2. `friend.md` and `adli.md`: the friend's and Adli's report rules. Read fully.
3. `/Users/amirv/.claude/projects/-Users-amirv-VsCode-Project-Reporto/memory/MEMORY.md` and the memory files it lists.
4. `Reference/Matlab report references.docx`, `Lab friend reference.docx` and `Lab Adli reference.docx`: format references. Read-only. Inspect with python-docx only when a layout detail is unclear.
5. Run a file listing of the project (excluding `.DS_Store`) and compare it with the tree below. Report anything new (loose screenshots in the root mean the user is supplying images for the next lab).
6. Do not open the lab PDFs, screenshots or finished reports unless a task needs them.

## File tree (state at last update)
```
Reporto/
  claude.md                      owner's rules (original Lab 1 spec + later sections)
  friend.md                      friend's rules
  adli.md                        Adli's rules (minimal style: numbered questions + screenshots)
  begin.md                       this file (session start: read this first)
  Lab friend reference.docx      friend format reference (read only)
  Lab Adli reference.docx        Adli format reference (read only, Adli's Lab 1)
  Reference/
    Matlab report references.docx  owner format reference (read only)
  Owner/Lab 1/   LAB LESSON ONE.pdf, Lab1 MATLAB Report.docx, Lab1_2025394889_MOHAMAD_AMIR_IZZAT_BIN_ROSDI.pdf
           Images/ (balloons.png, balloons gray.png)
           Screenshots/ (5 files, still named "Screenshot 2026-10-11 ...", never renamed)
           no .m file (never supplied)
  Owner/Lab 2/   LAB LESSON TWO.pdf, Lab2 MATLAB Report.docx, Lab2_2025394889_..._ROSDI.pdf, Lab2_2025394889_..._ROSDI.m
           Images/ (trees doubled 16bit.png)
           Screenshots/ (q1 command, q1 result, q2 command, q2 result count, q2 result marked,
                         q3 command, q3 result, q3 result workspace)
  Owner/Lab 3/   LAB LESSON THREE.pdf, Lab3 MATLAB Report.docx, Lab3_2025394889_..._ROSDI.pdf, Lab3_2025394889_..._ROSDI.m
           Images/ (empty)
           Screenshots/ (q1..q3 command, q1..q3 result)
  Owner/Lab 6/   LAB LESSON SIX.pdf, Lab6 MATLAB Report.docx, Lab6_2025394889_..._ROSDI.pdf, Lab6_2025394889_..._ROSDI.m
           Images/ (Skeleton.tif; moon.tif is built into MATLAB)
           Screenshots/ (q1 command, q1 result, q2 command, q2 result part 1, q2 result part 2)
  Owner/Lab 9/   CSC566 Lab Lesson - Full-Colour Image Processing.pdf, Lab9 MATLAB Report.docx, Lab9_2025394889_..._ROSDI.pdf, .m,
           csc566_rgb_spatial_masks_lab.m (lecturer's script)
           Images/ (empty; peppers.png is built into MATLAB)
           Screenshots/ (q1..q3 command, q1..q3 result)
  Adli/
    Lab 2/ LAB LESSON TWO.pdf, Lab2 MATLAB Report.docx, Lab2_2025180775_MUHAMMAD_ADLI_FADHLAN_BIN_AZAME.pdf, .m
           Images/ (empty)
           Screenshots/ (q1 code, q1 result, q2 code, q2 result, q3 code, q3 result image, q3 result info)
    Lab 3/ LAB LESSON THREE.pdf, Lab3 MATLAB Report.docx, Lab3_2025180775_..._AZAME.pdf, Lab3_2025180775_..._AZAME.m
           Images/ (empty)
           Screenshots/ (q1..q3 code, q1..q3 result)
  Friend/
    Lab 9/ handout pdf, Lab9 MATLAB Report.docx, Lab9_2025136601_..._ROSIDI.pdf, .m, lecturer's .m
           Images/ (empty)
           Screenshots/ (q1..q3 code, q1..q3 result)
    Lab 2/ LAB LESSON TWO.pdf, Lab2 MATLAB Report.docx, Lab2_2025136601_NURIN_SYAFA_IRDINA_BINTI_ROSIDI.pdf
           Images/ (trees doubled 16bit.png)
           Screenshots/ (q1..q3 code, q1..q3 result)
    Lab 3/ LAB LESSON THREE.pdf, Lab3 MATLAB Report.docx, Lab3_2025136601_NURIN_SYAFA_IRDINA_BINTI_ROSIDI.pdf
           Images/ (empty)
           Screenshots/ (q1..q3 code, q1..q3 result)
           no .m file for either friend lab
       
```

## Status
| Lab | Owner | Friend |
|---|---|---|
| 1 | Done (docx + pdf, no .m) | not started |
| 2 | Done (docx + pdf + .m), user hand-edited the docx | Done (docx + pdf, no .m) |
| 3 | Done (docx + pdf + .m) | Done (docx + pdf, no .m) |
| 4 | Done (docx + pdf + .m, handout is a .docx, no user explanation text supplied so none added) | not started |
| 5 | Done (docx + pdf + .m, explanations written by Claude from facts a peer session supplied) | Done (docx + pdf + .m, class 6B, explanations from peer facts) |
| 6 | Done (docx + pdf + .m, 2 pages, explanations written by Claude, Q2 has one line per part a to g, two result rows at 4.3 in) | not started |
| 7 | Done (docx + pdf + .m, 4 pages, explanations written by Claude from facts a peer session supplied) | not started |
| 8 | Done (docx + pdf + .m, 4 pages, explanations written by Claude from facts a peer session supplied) | not started |
| 9 | Rebuilt 15 Dec 2026 from the lecturer's script (only settings edited, .m is the lecturer's file with maskSize = 15; old own-code build in `Owner/Lab 9/old build (own code)/`). Docx + pdf, 3 pages, one exercise per page, Ex2 result row has 2 cells (part 1 and part 2), explanations written by Claude | Rebuilt 16 Dec 2026 from the lecturer's script (row 200, column 250, maskSize 11; old own-code build in `Friend/Lab 9/old build (own code)/`), docx + pdf + .m, 4 pages, Q1 on two pages |
| 10+ | Waiting for the handout and screenshots | Same |

Adli (`Adli/Lab N/`): Lab 2, Lab 3 and Lab 5 done (docx + pdf + .m, with brief explanations; Lab 5 explanations from peer facts). Lab 1 and Lab 4 not started.

Known open items: Lab 2 owner Exercise 2 text says leaves are "in the river" but most markers are on land (user kept their text). Friend Lab 3 Q3 result screenshot has truncated figure titles (user may retake it). Friend explanation paragraphs for Lab 2 Q2/Q3 and Lab 3 are written by Claude, not supplied by the user.

## How the two formats differ (summary, details in the rules files)
- Owner: header "CSC566: Image Processing" + lab title lines (Arial 13 bold), borderless Name/ID/Class table, then "Exercise N: <question>" headings (Arial 12 bold), Command/Result tables with Courier New 10 labels, images centered. User-supplied explanation text goes under each exercise's tables (Arial 11).
- Friend: bold "LAB N", then NAME/STUDENT ID/CLASS as bold lines, no tables. Questions as "1. <text>", bold "Code" and "Result" labels, left aligned inline images, one short explanation paragraph. Aptos 12 (template is `Lab friend reference.docx`). Each question after the first starts on a new page.

- Adli: minimal. Header is one paragraph (name, class, ID, LAB N separated by line breaks, not bold). Auto-numbered questions copied from the handout with "(N mrks)", screenshots straight under each, no labels, no explanation text. Aptos 12. Template is `Lab Adli reference.docx`.

## Standing user rules (apply always)
- Never regenerate a finished docx. The user hand-edits them in Word. Back up, then append or edit in place only. Never rerun an old build script on a finished lab.
- One image per result cell. Two images side by side, more means another column or row. Never stack images in one cell (owner format; friend format stacks them in separate paragraphs).
- No em dashes anywhere in reports or md files.
- File names use spaces, no underscores, EXCEPT the final PDF and `.m` which use `Lab<N>_<ID>_<NAME_WITH_UNDERSCORES>`.
- Never edit the two reference docx files or the user's screenshots. Do not invent or recreate screenshots.
- Use the user's explanation text exactly when they paste it. No rewriting or extending.
- Check the explanation text against the code and screenshots, and flag mismatches.
- Explanations Claude writes for the owner format: general and impersonal, no "I converted...", one line per sub-step on multi-part questions (see memory feedback_explanation-style).
- Final report to the user: 3 lines or fewer (file, page count, what needs attention). The user has ponytail mode on: terse, no recaps.

## Workflow for a new lab (either format)
1. Create `Owner/Lab N/` (or `Friend/Lab N/`) with `Images/` and `Screenshots/`. Copy or place the handout PDF inside.
2. Look at every loose screenshot, match to questions by content and order, rename (`q1 command`, `q1 result`, or `q1 code` for the friend), move into `Screenshots/`. Saved image outputs go to `Images/`.
3. Read the handout PDF with pymupdf for the exact question text and lab number.
4. Build the docx with python-docx following the matching rules file.
5. Export to PDF through Word and verify every page (pymupdf: page count, text per page, PNG render). Fix stranded labels and empty pages.
6. Name the PDF and `.m` per the output file rule. Report in 3 lines.

## Tooling notes
- python-docx and pymupdf live in a venv in the session scratchpad, which is session specific. Recreate if missing: `python3 -m venv <scratchpad>/venv && <scratchpad>/venv/bin/pip install python-docx pymupdf`. Run Python with `-W ignore` for pymupdf (`import pymupdf`).
- No LibreOffice or poppler. Word on macOS does the PDF export.
- Word export: `open -a "Microsoft Word" file.docx`, wait about 8 seconds, then AppleScript `save as document "<name>" file name "<HFS path>" file format format PDF`. Export only works for a document already open in Word. AppleScript `open` hangs, use `open -a`.
- Close only the document you opened (`close document "<name>" saving no`). Never `close every document`: it can discard the user's unsaved edits.
- Word can hold a stale copy. If an export lacks recent changes, close and reopen from disk, delete the old PDF, export again. Stray `~$...docx` lock files are removed when Word closes the file.
- macOS screenshot names contain a narrow no-break space before "PM". Use shell globs (`Screenshot*10.31.25*.png`), never typed names.
- `qlmanage -t -s 1400 -o <dir> <file>` renders page 1 of a docx for a quick look.
- Table cell counts: use `tr.tc_lst`, not `row.cells` (which counts grid columns).
- Memory directory: `/Users/amirv/.claude/projects/-Users-amirv-VsCode-Project-Reporto/memory/`.

## Keeping this file current
When a lab is finished, a rule is added to `claude.md` or `friend.md`, or the tree changes, update the File tree and Status sections of this file in the same turn.

## Labs 7 and 8: lecturer numbering (1 December 2026)
- Lab 7 is Point, Line and Edge Detection, using `LABLESSON NINE.pdf`.
- Lab 8 is Thresholding, using `LAB LESSON TEN.pdf`.
- Use Lab 7 and Lab 8 in report headings, folders and final filenames, regardless of the lesson number printed in the PDFs.
- Owner folders hold Images/ and Screenshots/. Lab 7 point image is `Images/Point_Test_Lab7.tif` (handout calls it Point_Test.tif). Wirebond is `Images/Wirebond.png`. Lab 8 uses `Images/bacteria.tiff`. spine.tif and rice.png are built into MATLAB. Screenshots are `Owner/Lab 7/Screenshots/q1..q4 command|result.png` and `Owner/Lab 8/Screenshots/q1..q4 command|result.png`; `Owner/Lab 7/Screenshots/codex draft/` is ignored.
- Required images not yet found locally or in the active MATLAB Online path: Wirebond.tif, Building.tif, bacteria.tif. MATLAB Online has spine.tif and rice.png.
- Owner Labs 7 and 8 are built: `Owner/Lab 7/` and `Owner/Lab 8/` each hold `Lab7 MATLAB Report.docx` / `Lab8 MATLAB Report.docx`, the `_2025394889_` PDF and the `.m`. Lab 7 Exercise 4 keeps the handout wording "Exercises (1 – 4)" (means 1 to 3). UFuture is at the student login screen; attendance has not been checked in.
- Handout issues to interpret explicitly: Lab 7 Exercise 4 says repeat Exercises (1–4), apparently referring to 1–3; edge() detects boundaries rather than an equivalent isolated-point detector. Lab 8 adaptive example has a p41 typo where p4 is intended.
