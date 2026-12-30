# Updating the portfolio

The text is in `index.html`, the look is in `styles.css`, and `script.js` opens the project
descriptions and highlights the sticky nav. You can also just ask Claude: "update Breakline's
status on my portfolio".

## Where each project appears (change all three)
1. The "Projects at a glance" list next to your name (`<nav class="board">`).
2. Its card in the Projects section (`<a class="card" href="#breakline">`).
3. Its full description (`<dialog class="sheet project" id="breakline">`), near the bottom of the file.

A link such as `https://j-crow010.github.io/#compass` opens that description directly.

## Change a status
Edit the words in all three places. The class sets the color: `ok` or none (mint), `early` (sand),
`team` (light blue).

## Replace a screenshot
Save the new image over the old file in `assets/` (`compass.jpg`, `breakline.jpg`,
`market-lens.jpg`), about 1200 px wide. If the height changes, update `width`/`height` on the
`<img>`, and update its `alt` text so it describes what the new screenshot shows.
Use sample or public data only.

## Refresh the Breakline and Market Lens demos
Run `powershell -ExecutionPolicy Bypass -File update-demos.ps1`. It copies only the two demo
HTML files into `demos/` (never source code), then scans them for emails, file paths and keys.
The COMPASS demo lives in its own site (`~/projects/compass-demo`, `publish-demo.ps1`).

## Add or remove a demo button
Change the `href` on the "Try the ... demo" link. It is inside the project's `<dialog>`. Delete the whole `<a class="btn ...">` if a
demo isn't ready.

## Update the resume
Edit `resume-src/resume.html` (the public copy: no street address or references), then print it to
`assets/jaiden-crow-resume.pdf` with Edge:
`msedge --headless=new --no-pdf-header-footer --print-to-pdf=assets\jaiden-crow-resume.pdf resume-src\resume.html`.
Then change the date in `?v=...` on the three resume links in `index.html` (search `jaiden-crow-resume.pdf?v=`),
so browsers fetch the new PDF instead of showing a saved old copy.
Your original resume in Downloads is never changed.

## Preview locally
`python -m http.server 8790` in this folder, then open http://127.0.0.1:8790/

## Publish
The site is meant for a GitHub repo named `j-crow010.github.io` (it serves at
https://j-crow010.github.io/). After changes: `git add -A`, `git commit -m "..."`, `git push`.
