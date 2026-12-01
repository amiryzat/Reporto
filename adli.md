# Report Generator Instructions: Adli's MATLAB Lab Reports

Same process as `claude.md` (check, read, build, verify), but Adli's format and writing style. Everything below was read from `Lab Adli reference.docx` (the real XML plus a rendered page, not guessed). The owner's rules in `claude.md` (header lines, Command/Result tables, Courier labels, "Exercise N:" headings) and the friend's rules in `friend.md` (bold LAB line, Code/Result labels) do NOT apply here.

## Trigger
When the user says "begin adli" (or asks for Adli's lab report), follow this whole file from top to bottom without asking me to re-explain anything.

## Who the report is for
- Name: MUHAMMAD ADLI FADHLAN BIN AZAME
- Class: CDCS2306B (written exactly like this in the reference, no space)
- Student ID: 2025180775

## Writing style (what makes it his)
- Minimal. The report is the questions plus screenshots. No introduction, no conclusion, no explanation paragraphs, no "Code" or "Result" labels, no captions, no headings, no bold anywhere.
- Questions are a numbered list (1., 2., 3., ...), copied word for word from the lab PDF, including the full stop, with the marks added at the end in brackets after a space: `Create a vector of 5 odd numbers starting from 11. (2 mrks)`. The marks come from the lab PDF ("(5 marks)" in the PDF becomes "(5 mrks)").
- Adli writes the unit as `mrks` (the reference does this on every question). Keep `mrks` to match his style. Mention it once to the user in the final report in case it is a typo and they want `marks`.
- Screenshots are whole MATLAB window captures straight under the question (dark theme in the reference). One screenshot can show the command and its output together, or only the output. Use exactly the screenshots the user supplies, in order, under the right question. If a question has several screenshots, place them one under the other in the same answer.
- The reference has no explanation text, but the user asked for a brief one on Adli's Lab 2 and Lab 3. Add 2 to 3 plain sentences under each question's last screenshot (Normal paragraph, 0.5 inch left indent, 6pt space before, no code font), saying what the code does. If the user pastes explanation text, use it exactly as written.

## Step 1: Check the folder first
List `Adli/Lab N/` and confirm these exist:
- The lab PDF (LAB LESSON ...), for the lab number, the question text and the marks
- `Lab Adli reference.docx` (format reference, read only, never edit it, never copy its screenshots)
- Screenshots for each question

If anything is missing, list exactly what is missing and stop. Loose screenshots in the project root are the user supplying images: match them to questions by content and order, rename and move them (see Folder layout), and tell me what you matched. Do not invent or recreate any screenshot. A `.m` file is not needed for the report, but the user also asked for one per lab, compiled from the code screenshots (see file names). If the user supplies one, rename it per the file names section.

## Step 2: Read the sources
- Lab PDF with pymupdf: question text, marks and lab number.
- Look at every screenshot so it goes under the right question.
- Inspect `Lab Adli reference.docx` with python-docx only if a detail is unclear.

## Step 3: Document layout (copied from the reference)
Top of the page, one paragraph with line breaks (Shift+Enter, `w:br`) between the four lines, plain text, not bold:
```
MUHAMMAD ADLI FADHLAN BIN AZAME
CDCS2306B
2025180775
LAB N
```
N comes from the lab PDF. Then one empty paragraph.

Then the questions, one numbered paragraph each, in lab PDF order:
- Paragraph style `List Paragraph` with the decimal list (`numId 1`, "%1.", 0.5 inch left indent, 0.25 inch hanging). Numbering is automatic, not typed, and runs on without restarting (1, 2, 3, ...).
- Under each question, its screenshots as inline pictures in `List Paragraph` paragraphs without numbering, so they sit at the same 0.5 inch indent as the question text. Left aligned, no border, no table.
- In the reference the first image is sometimes in its own paragraph under the question and sometimes in the same paragraph after a line break (`w:br`). Either is fine. Use a separate paragraph by default.
- One empty `List Paragraph` paragraph after a question's screenshots as the gap before the next question when the screenshots are short. `List Paragraph` has contextual spacing, so without the empty paragraph the next question touches the image.
- Several screenshots for one question may share a paragraph (inline, wrapping onto the next line when they do not fit) or sit in separate paragraphs. Either way they stack, never a table.

## Step 4: Image sizes (from the reference)
Native size is about 120 pixels per inch for small captures, and wide captures are scaled down. Keep aspect ratio always.
- Small capture (about 300 to 600 px wide): native size, 120 px per inch. Reference: 307 px is 2.56 in, 600 px is 5.0 in, 607 px is 5.06 in.
- Wide capture (about 1300 px or more): scale to the full text width of 6.27 inches in the reference (1396 px, 1542 px, 1379 px all became 6.27 in).
- The images start at the 0.5 inch indent, so a 6.27 inch image runs about 0.5 inch past the right margin in the reference. Do not copy that overflow: cap images at 5.77 inches so everything stays inside the margins.
- A tall capture (for example an `imfinfo` struct) may be split by the user into two screenshots. Keep them in order, one under the other.

## Step 5: Formatting rules (from the reference XML)
- Page: A4 (11906 x 16838 twips), 1 inch margins on all sides, header and footer distance 0.49 inch (708 twips).
- Font: the document default, Aptos 12pt (theme minor font), English (Malaysia). No other fonts, no other sizes, no colours.
- Paragraph spacing: default, 8pt after, line spacing 1.16. No custom spacing.
- Page breaks: when a question and its first screenshot would not fit on the rest of the page (a stranded question line at the bottom), put a page break paragraph (`w:br w:type="page"`) before that question, as the reference does before question 4. Otherwise keep going on the same page. No empty pages.
- No em dashes anywhere. Use commas, periods or parentheses.

## Step 6: Build
- Use python-docx from the scratchpad venv (recreate per `begin.md` if missing).
- Start from `Lab Adli reference.docx` as the template: open a copy, delete every body element except the final `sectPr`, then add the new content. This keeps the Aptos defaults, `List Paragraph` style and the numbering definition. Do not copy its screenshots.
- Set `numPr` (ilvl 0, numId 1) on each question paragraph by hand with `OxmlElement`, because python-docx has no list API.
- Save as `Lab<N> MATLAB Report.docx` in `Adli/Lab N/`.
- Never overwrite `Lab Adli reference.docx` or any screenshot.
- Once built, never regenerate the docx. If the user hand-edits it, only append or edit in place (same rule as `claude.md`).

## Step 7: Verify before telling me it is done
- Export to PDF through Word (see `begin.md` tooling notes) and look at every page: layout, image sizes, nothing cut off or past the margin, no empty page, no stranded question line.
- Check each screenshot is under the right question and the question text and marks match the lab PDF.
- Check for em dashes.
- Report back in 3 lines or fewer: file name, page count, anything that needs my attention (for example the `mrks` spelling).

## Folder layout and file names
- Adli's work lives in `Adli/Lab N/` (not mixed with the other students), with `Images/` and `Screenshots/` subfolders. Always create both. Copy the lab PDF in.
- Screenshots: spaces, no underscores, named by question and role: `q1 code.png`, `q1 result.png`, `q3 result image.png`, `q3 result info.png`. Under each question put the code screenshot first, then the results, even when the results were captured earlier. Saved image outputs go in `Images/`.
- The docx: `Lab<N> MATLAB Report.docx`.
- The `.m` is one script compiled verbatim from the code screenshots, with `%% Question N` sections. Never fix or tidy his code.
- The final PDF and any `.m`: `Lab<N>_2025180775_MUHAMMAD_ADLI_FADHLAN_BIN_AZAME.pdf` and `.m`, kept in the lab folder, underscores kept.

## Not in the reference (assumed, confirm if wrong)
- The reference is only Lab 1. Later labs are assumed to follow the same pattern with the same header.
- The `Adli/` folder, the screenshot names and the PDF file name are my choices, not from the reference.
- The 5.77 inch image cap and the page break rule are my fixes for the overflow and stranded lines seen in the reference.
- Explanation text is not in the reference. It is added because the user asked for it.
- Adli's code sometimes uses different images from the handout (Lab 3: coin.jpg and sky.jpg instead of grayrock.jpg and darkbean.jpg). The question text stays as in the handout and the mismatch is flagged to the user.
