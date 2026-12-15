# Report Generator Instructions: MATLAB Lab Lesson One

## Writing profiles (read this first, switch with one phrase)
There are three report profiles. Everything in this file below this section is the **Owner** profile. The user switches profile by naming it, for example "use the friend profile", "follow adli", "begin adli", "back to my profile". The profile stays active until the user names another one. If no profile is named, use Owner.

| Profile | Say | Full rules (read the whole file when active) | Student | Folder | Final PDF and .m name |
|---|---|---|---|---|---|
| Owner | "begin", "owner", "my profile" | this file | MOHAMAD AMIR IZZAT BIN ROSDI, 2025394889, CDCS230 6B | `Owner/Lab N/` | `Lab<N>_2025394889_MOHAMAD_AMIR_IZZAT_BIN_ROSDI` |
| Friend | "begin friend", "friend profile" | `friend.md` | NURIN SYAFA IRDINA BINTI ROSIDI, 2025136601, CDCS230 6B | `Friend/Lab N/` | `Lab<N>_2025136601_NURIN_SYAFA_IRDINA_BINTI_ROSIDI` |
| Adli | "begin adli", "adli profile" | `adli.md` | MUHAMMAD ADLI FADHLAN BIN AZAME, 2025180775, CDCS2306B | `Adli/Lab N/` | `Lab<N>_2025180775_MUHAMMAD_ADLI_FADHLAN_BIN_AZAME` |

When a profile other than Owner is active, read its rules file first and follow it for the header, layout, fonts, image sizes, explanation text, folder and file names. Do NOT apply the Owner layout rules below (Courier labels, Command/Result tables, "Exercise N:" headings, the Name/ID/Class table). The profile also decides whose name, ID and class go in the header, so never mix them.

Writing style of each profile:
- **Owner**: formal exercise report. Two bold Arial 13 header lines plus a Name/Student ID/Class table. Headings "Exercise N: <question>" (Arial 12 bold). Command and Result tables with Courier New 10 labels, images centered, one image per result cell. The user's own explanation text goes under each exercise exactly as pasted.
- **Friend**: plain and short. Bold "LAB N" then bold NAME / STUDENT ID / CLASS lines, no table. Questions as "1. <handout text>" in plain Aptos 12, bold "Code" and "Result" labels, left aligned inline screenshots, then one short plain explanation paragraph (2 to 3 sentences, function names in Courier New 10). Each question after the first starts on a new page. Template: `Lab friend reference.docx`.
- **Adli**: minimal. One header paragraph (name, class, ID, LAB N separated by line breaks, not bold). Auto-numbered questions copied from the handout with the marks as "(N mrks)", screenshots straight under each (code first, then results, no labels), then a brief plain explanation (2 to 3 sentences, no code font, 0.5 inch indent, 18pt space before and after). Images max 5.77 inches wide. Template: `Lab Adli reference.docx`.

Shared across all profiles:
- Questions and marks come from the lab PDF. Never invent or recreate a screenshot.
- Loose screenshots in the project root are the active profile's new images: look at each, match to questions, rename by question, move into that profile's `Lab N/Screenshots/` (Owner: `Owner/Lab N/Screenshots/`).
- Never regenerate a finished docx (the user hand-edits them). Back up, then change in place. Never edit the reference docx files.
- Final PDF is exported through Word and every page checked. Both the PDF and the `.m` (compiled verbatim from the code screenshots, `%% Question N` sections) live in the lab folder, underscores kept.
- No em dashes. Report back in 3 lines or fewer.
- Two or more profiles can be worked on in one session. Re-check which profile is active before every build and use that profile's identity, folder and file names.
- `begin.md` holds the project map, tooling notes and current status for all three profiles.

## Trigger (Owner profile)
When the user says "begin" (or asks to start the report), follow this whole file from top to bottom without asking me to re-explain anything.

## Step 1: Check the folder first
List the files in this folder and confirm these exist:
- The lab PDF (LAB LESSON ONE)
- Reference/Matlab report references.docx (the MATLAB report reference, follow it for the writing and layout, never copy its screenshots)
- The MATLAB script (.m file)
- ex1.png, ex2.png, ex3.png, ex4.png (output screenshots, one per exercise)
- balloons.png and balloons gray.png

If anything is missing, list exactly what is missing and stop. If the screenshot names differ, match them to exercises by name or order and tell me what you matched. Do not invent or recreate any screenshot.

## Step 2: Read the sources
- Read the lab PDF for the exercise questions.
- Read the .m script for the exact code per exercise.
- Look at each screenshot so it goes under the right exercise.
- Inspect Reference/Matlab report references.docx with python-docx so the formatting is copied from the real file, not guessed.

## Step 3: Report content
Header (top of page, copy the layout of Matlab report references.docx):
- Line 1, bold Arial 13: CSC566: Image Processing
- Line 2, bold Arial 13: Lab Lesson One: Introduction to MATLAB
- Borderless 2-column table (column widths 2430 and 6570 twips, first column bold):
  - Name: MOHAMAD AMIR IZZAT BIN ROSDI
  - Student ID: 2025394889
  - Class: CDCS230 6B (Labs 4 onward; finished Labs 1 to 3 stay CDCS230 5B, never change them)

Then four sections, in this order, laid out exactly like the reference:

1. Exercise 1: Create a vector of 5 odd numbers starting from 11. (Command only)
2. Exercise 2: Create a vector of negative numbers of -1 to -100. (Command only)
3. Exercise 3: Read an RGB image and display the file information. (Command and Result)
4. Exercise 4: Convert the RGB into grayscale and save the new image. (Command and Result)

Per section layout (from the reference):
- Heading: bold Arial 12, black, "Exercise N: <question>" on one line (no separate "Question:" line)
- Label "Command": Courier New 10, then the command screenshot centered, 6.01 inches wide, keep aspect ratio
- Label "Result" (Exercises 3 and 4 only): Courier New 10, then the result screenshot centered. Exercise 3 result is 4.0 inches wide. Exercise 4 result is balloons.png and balloons gray.png side by side, 2.84 inches wide each, no captions.
- No explanation text under the screenshots (the reference has none).

Do NOT add a Lab Questions section, an introduction, a conclusion or any extra sections. The lab only has the 4 exercises.

## Step 4: Formatting rules (copied from Matlab report references.docx)
- Page: A4, 1 inch margins on all sides
- Font: Arial everywhere except the Command/Result labels (Courier New 10)
- Text colour: black
- Header lines: 13pt bold. Exercise headings: 12pt bold. Name/ID/Class table: 11pt, first column bold.
- Keep each exercise's heading, Command and Result together where possible (use keep-with-next)
- No em dashes anywhere. Use commas, periods or parentheses instead.

## Step 5: Build
- Use python-docx.
- Save as Lab1 MATLAB Report.docx in this folder.
- Do not overwrite or edit Matlab report references.docx or any of my screenshots.

## Step 6: Verify before telling me it is done
- Convert the .docx to PDF and look at every page to confirm layout, image sizes and no cut-off content.
- Check that each screenshot is under the right exercise and sized as in the reference.
- Check for em dashes and remove any.
- Report back in 3 lines or fewer: the file name, the page count, and anything that needs my attention (for example the course code or name/ID/class to confirm).

## Folder layout (added later, overrides the paths above)
- Every lab gets its own folder (e.g. `Owner/Lab 1/`) containing `Images/` and `Screenshots/` subfolders. When creating a new lab folder, always create both.
- `Matlab report references.docx` lives in `Reference/`. It is the MATLAB report reference: follow it for the writing and layout of every lab report.
- Lab 1 files now live in `Owner/Lab 1/`: balloons images in `Owner/Lab 1/Images/`, output screenshots in `Owner/Lab 1/Screenshots/`.

## Multiple result images (applies to every lab, added after Lab 2)
- Every result image gets its own table cell. Never stack several images inside one cell.
- Two result images: put them side by side in the Result row (one image in the left cell, the other in a new cell on its right). Size each image to fit its cell so nothing is cluttered or hard to preview.
- More than two: add another column, or add another row below. One image per cell.
- Copy the structure of `Owner/Lab 2/Lab2 MATLAB Report.docx` (Exercises 2 and 3): full-width Command rows (`gridSpan=2`), then a Result row split into two cells.

## Output file names (applies to every lab)
- The final PDF and the MATLAB script (.m) are named `Lab<N>_2025394889_MOHAMAD_AMIR_IZZAT_BIN_ROSDI` with the `.pdf` or `.m` extension, where N is the lab number from the lab PDF (e.g. `Lab2_2025394889_MOHAMAD_AMIR_IZZAT_BIN_ROSDI.pdf`).
- Both files live in the lab's own folder (`Owner/Lab 2/`, `Owner/Lab 3/`). This format keeps its underscores. The earlier "no underscores" renaming only applied to the other files.
- The .docx keeps its current name (`Lab<N> MATLAB Report.docx`).
