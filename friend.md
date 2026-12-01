# Report Generator Instructions: Friend's MATLAB Lab Reports

Same process as `claude.md` (check, read, build, verify), but a different document format. The format below was read from `Lab friend reference.docx` (the real XML, not guessed). Everything in `claude.md` about the user's own report (header lines, Command/Result tables, Courier labels, "Exercise N:" headings) does NOT apply here.

## Trigger
When the user says "begin friend" (or asks for a friend's lab report), follow this whole file from top to bottom without asking me to re-explain anything.

## Who the report is for
- Name: NURIN SYAFA IRDINA BINTI ROSIDI
- Student ID: 2025136601
- Class: CDCS230 6B (Labs 4 onward; finished Labs 2 and 3 stay CDCS230 5B)

## Step 1: Check the folder first
List the lab folder and confirm these exist:
- The lab PDF (LAB LESSON ...), for the lab number and the question text
- `Lab friend reference.docx` (the format reference, read only, never edit it, never copy its screenshots)
- The MATLAB script (.m file)
- One Code screenshot and one Result screenshot per question

If anything is missing, list exactly what is missing and stop. If screenshot names differ, match them to questions by name or order and tell me what you matched. Do not invent or recreate any screenshot.

## Step 2: Read the sources
- Lab PDF: question text and lab number.
- .m script: exact code per question.
- Look at every screenshot so it goes under the right question.
- Inspect `Lab friend reference.docx` with python-docx if a detail is unclear.

## Step 3: Document layout (copied from the reference)
Top of the page, in this order, no table, no borders, no header or footer text:
1. `LAB N` (bold). N comes from the lab PDF.
2. One blank paragraph.
3. `NAME: NURIN SYAFA IRDINA BINTI ROSIDI` (bold, whole line)
4. `STUDENT ID: 2025136601` (bold, whole line)
5. `CLASS: CDCS230 6B` (bold, whole line)
6. One blank paragraph.

There is no course title line, no lab title line and no "Exercise" word.

Then one block per question, in lab PDF order. Each block, as separate paragraphs:
1. Question line, plain (not bold): `1. ` followed by the question text copied word for word from the lab PDF, curly quotes kept (`‘trees.tif’`). The number is typed text, not an auto list.
2. Blank paragraph.
3. `Code` (bold, own paragraph).
4. Code screenshot, own paragraph, left aligned.
5. `Result` (bold, own paragraph).
6. Result screenshot, own paragraph, left aligned.
7. Blank paragraph.
8. Explanation paragraph (see below).
9. Two blank paragraphs before the next question's block.

Repeat the block for every question. Do NOT add an introduction, conclusion, title page or extra sections. If a question has no output (command only), keep `Code` and its screenshot and drop `Result` and its screenshot.

## Step 4: Explanation paragraph
- One short plain paragraph under each question's result, left aligned, normal weight. The reference uses 2 to 3 sentences.
- Explains what the code does and why, in plain words. Function and variable names inside the sentence (`trees.tif`, `imshow`) are Courier New 10 (character style `HTML Code`), the rest is body text.
- If the user pastes explanation text, use it exactly as written, same placement. Do not rewrite or extend it.
- Check it matches the code and the screenshots before finishing, and say if it does not.

## Step 5: Formatting rules (from the reference XML)
- Page: A4 (11900 x 16840 twips), 1 inch margins on all sides, header and footer distance 0.5 inch.
- Font: the document default, Aptos 12pt (theme minor font), everywhere. No Arial. No Courier labels. Only inline code words use Courier New 10.
- Text colour: automatic (black).
- Paragraph spacing: default, 8pt after, line spacing 1.16. No keep-with-next, no custom spacing, no centering.
- Question lines carry a right tab stop at 9020 twips and a trailing tab (from the reference, harmless, keep it for a match).
- Spacing is made with empty paragraphs, as in the reference, not with space-before/after.
- Images are inline pictures, no table, no border, no caption, left aligned.
- Image sizes, keep aspect ratio, never wider than the 6.27 inch text width:
  - Code screenshot: about 3.5 inches wide in the reference (3187700 x 723900 EMU). Scale to fit the code, up to the text width for long lines.
  - Result screenshot: about 3.0 inches wide in the reference (2727434 x 2086094 EMU) for a figure window. Output text screenshots may be wider if they need to stay readable.
- No em dashes anywhere. Use commas, periods or parentheses.

## Step 6: Multiple result images
The reference only shows one result per question. For two or more result images, put each image in its own paragraph under the `Result` label, one under the other, in the order they appear in the script. Never put two images in one paragraph. Keep each readable.

## Step 7: Build
- Use python-docx from the scratchpad venv.
- Start from `Lab friend reference.docx` as the template: open a copy, delete every body element except the final `sectPr`, then add the new paragraphs. This keeps the Aptos defaults, the `HTML Code` style and the page setup. Do not copy its screenshots.
- Save as `Lab<N> MATLAB Report.docx` in the friend's lab folder.
- Never overwrite `Lab friend reference.docx` or any screenshot.
- Once built, never regenerate the docx. If the user hand-edits it, only append new questions in place (same rule as `claude.md`).

## Step 8: Verify before telling me it is done
- Export to PDF (Word via AppleScript as in the earlier labs) and look at every page for layout, image sizes and cut-off content.
- Check each screenshot is under the right question, and the question text matches the lab PDF word for word.
- Check for em dashes and remove any.
- Report back in 3 lines or fewer: file name, page count, anything that needs my attention.

## Folder layout and file names
- Friend's work lives in `Friend/Lab N/` (not mixed with my labs), with `Images/` and `Screenshots/` subfolders. Always create both.
- The final PDF and the .m script: `Lab<N>_2025136601_NURIN_SYAFA_IRDINA_BINTI_ROSIDI.pdf` and `.m`, kept in the lab folder, underscores kept.
- The .docx: `Lab<N> MATLAB Report.docx`.
- Screenshot and image names follow my rules: spaces, no underscores, named by question (`q1 code.png`, `q1 result.png`).

## Not in the reference (assumed, confirm if wrong)
- Question blocks after the first are assumed to repeat the same pattern (the reference only has question 1).
- Two blank paragraphs between question blocks (the reference ends with two).
- Each question after the first starts on a new page (page break before the question line). Without it, a `Code` label gets stranded at the bottom of a page, away from its screenshot (happened in Lab 2).
- Stacked result images, the `Friend/` folder, and the friend's file names are my choices, not from the reference.
