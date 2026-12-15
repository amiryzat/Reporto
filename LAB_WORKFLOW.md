# MATLAB Lab Workflow

How to do one MATLAB lab end to end: read the handout, get the images into MATLAB Online, run the code, capture screenshots, and file everything for the report. Follow the steps in order.

Read these first, in this folder:
- `claude.md`: Owner profile rules (default), and the rule that says which profile is active.
- `friend.md`: Friend profile rules.
- `adli.md`: Adli profile rules.

The report format, fonts, folder names and file names come from those files. This document covers only the lab work itself.

## 0. Find the profile and the lab

- Default profile is **Owner** unless the user names another ("friend", "adli"). Owner files go in `Owner/Lab N/`, Friend in `Friend/Lab N/`, Adli in `Adli/Lab N/`.
- The handout is a PDF called `LAB LESSON <NUMBER>.pdf` (for example `LAB LESSON FIVE.pdf`), usually in `~/Downloads`. Some handouts are `.docx`.

## 1. Read the handout

Do not use the Read tool on the PDF. It needs poppler, which is not installed. Extract the text with PDFKit instead:

```bash
mkdir -p "$TMPDIR/pdfread" && cd "$TMPDIR/pdfread" && cat > p.swift <<'EOF'
import PDFKit
let d = PDFDocument(url: URL(fileURLWithPath: CommandLine.arguments[1]))!
print(d.string ?? "")
EOF
swift p.swift "/Users/amirv/Downloads/LAB LESSON FIVE.pdf"
```

From the text, write down:
- Each exercise number, its exact question text, and its marks.
- Every file name the handout mentions, and check whether it exists. The handout often has typos (`angio,jpg`, `skeleton.jpg` when the real file is `Skeleton.tif`, `Noisy1.tif` when the real file is `Noisy 1.jpg`). Use the real file names in code. Copy the question text word for word from the handout.

## 2. Find the images

Images come from `Image.zip`. Check `~/Downloads` and `~/Documents/Sem 6/Image Processing/`. Unzip to a scratch folder and do not run anything from inside it:

```bash
mkdir -p /private/tmp/labimg && cd /private/tmp/labimg && unzip -o -q "<path to Image.zip>"
```

Images that are built into MATLAB do not need uploading: `eight.tif`, `coins.png`, `moon.tif`, `cameraman.tif`, `peppers.png`, `rice.png`.

Every other image has to be uploaded. Copy the ones the lab needs into a folder such as `~/Downloads/labN_upload/`. Check each one with `file <name>` so you know what you have.

## 3. Get images into MATLAB Online

- Open `https://matlab.mathworks.com` in the browser. Use Claude in Chrome (`mcp__claude-in-chrome__*`), or the built-in browser if the user asked for it.
- In the Files panel on the left, right-click an empty area and choose **Upload Files**. This opens a native file picker. An agent cannot operate that picker. The user has to pick the files, or run the upload themselves.
- So: tell the user exactly which files to upload and where they are. Then wait for them to say "uploaded" before running anything.
- Confirm the upload by checking the file names in the Files panel. Do not assume.

## 4. Run the code in MATLAB

- Put the browser tab in the foreground. Click the bottom-left Command Window button (the icon around x=473, y=671 at full size) if the Command Window is hidden.
- Click inside the Command Window, then type a command followed by `Enter`. Run `close all` and `clc` first.
- Type each lab's code as one block with `\n` between lines. Use one `%% Question N` comment line at the top of each block.
- Give every subplot a title. Use plain ASCII titles and avoid long ones, because titles get clipped.
- If MATLAB times out ("Session Timeout" dialog), click **Continue Working** first. If MATLAB resets, the Command Window disappears. Reopen it with the bottom-left button, then run the code again.
- Check every output by eye. If a result is wrong, do not screenshot it as a final result. Fix the code and rerun it. Example: the coin in `eight.tif` only came out right after inverting the threshold, because the coins are darker than the background.

## 5. Take the screenshots

Keep the code and the results separate.

**Code screenshot:** the command block as it was typed, showing the code and the `>>` line after it. Zoom the Command Window to the code lines only and save it. This is a real capture of what ran, so do not retype or redraw it.

**Result screenshot:** the figure window.
1. Drag the splitter between the figure area and the Command Window so the figures fill the window.
2. Move the mouse over the Files panel, away from the figures, so the "..." hover buttons disappear.
3. Wait a second, then zoom the figure area and save it.

If titles are clipped in a wide figure, split the outputs over two figures, for example 4 panels and then 4 panels. Each part becomes its own result screenshot, shown in order.

Run `save_to_disk` on every zoom and screenshot you plan to keep. Note the saved path so you can copy it.

## 6. Crop, name and copy into the lab folder

Crop the saved screenshots so they have no blank margin and no splitter gaps. Use `sips`:

```bash
sips --cropToHeightWidth <height> <width> --cropOffset <y> <x> "<file>.png"
```

Check each crop by opening it. A crop that cuts off the left or right edge of the code or a title is wrong. Redo it.

Put the files here, for the profile in use:
- Owner: `Owner/Lab N/Screenshots/` with `q1 command.png` and `q1 result.png`.
- Friend: `Friend/Lab N/Screenshots/` with `q1 code.png` and `q1 result.png`.
- Adli: `Adli/Lab N/Screenshots/` with `q1 code.png` and `q1 result.png`. If there are several results, use `q1 result image.png` and `q1 result info.png` as in `adli.md`.

For a question with two result images, name them `q2 result part 1.png` and `q2 result part 2.png`.

Also copy the input images into `Images/` and the handout PDF into the lab folder, with the handout file name unchanged.

## 7. Write the code and explanations

- Each profile uses different code. The Owner, Friend and Adli versions of the same lab must not be identical. Use different but valid MATLAB functions or settings, and keep them to what the handout teaches. For example, a 15x15 average filter for Owner, an 11x11 one for Friend, a 9x9 one for Adli. Never invent a function the lab does not cover.
- Save the code the user is supposed to submit as a `.m` file, compiled verbatim from the code screenshots. Name it as the profile rules say. Owner: `Lab<N>_<ID>_<NAME>.m`.
- Explanations describe what the code does and why, in plain words, from the code you actually ran. No em dashes anywhere.
- Explanation length follows the profile's rules file.

## 8. Build the report and check it

- Build the report from the profile's rules file (`claude.md`, `friend.md` or `adli.md`). Do not invent a format.
- Export to PDF through Word. Check every page: layout, image sizes, nothing cut off, no empty pages, no question line stranded at the bottom.
- Check that each screenshot sits under the right question, and that question text and marks match the handout.

## 9. Things that went wrong before (avoid these)

- Reading the PDF with the Read tool. It fails without poppler. Use PDFKit (step 1).
- Clicking **Upload Files** and expecting it to work. It opens a picker that cannot be driven. Ask the user (step 3).
- Running `clc` after the code. It clears the screenshot. Run `clc` first.
- A full-screen screenshot as the result. Crop to the figure instead.
- Thinking the first result is right. Check the output image before you screenshot it.
- Titles clipped in a 1x4 or 2x4 grid. Split the outputs over separate figures.
- Mixing profiles. Each profile has its own name, ID, class and folder. Never copy one profile's header or screenshots into another.
- Leaving the MATLAB session idle long enough for it to time out and reset. Check the Command Window before each run.

## 10. Hand off

When the lab folder is complete (Screenshots, Images, the handout, and the `.m` file), the report build can run in a Claude Code session in the Reporto folder. Start it with the profile name ("begin", "begin friend" or "begin adli"), then give it the lab folder path and the questions and marks.
