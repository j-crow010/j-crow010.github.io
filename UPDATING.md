# Updating the portfolio

Everything is in `index.html`. Each project is one `<article>` block, marked with a
comment like `<!-- ===== 3. BREAKLINE ===== -->`. You can also just ask Claude:
"update Breakline's status on my portfolio to Demo available".

## Change a status
Edit the words inside `<span class="status ...">`. The class sets the color:
`status-live` / `status-proto` (green) or `status-early` / `status-team` (gray).
The `<span class="tag">` next to it is a second short label (for example "Live demo").

## Change a description
Edit the text inside the `<p>` and `<li>` tags in that project's block. Keep sentences short.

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
Change the `href` on the "Try the ... demo" link. Delete the whole `<a class="btn ...">` if a
demo isn't ready.

## Update the resume
Edit `resume-src/resume.html` (the public copy: no phone, street address or references), then print it to
`assets/jaiden-crow-resume.pdf` with Edge:
`msedge --headless=new --no-pdf-header-footer --print-to-pdf=assets\jaiden-crow-resume.pdf resume-srcesume.html`.
Your original resume in Downloads is never changed.

## Preview locally
`python -m http.server 8790` in this folder, then open http://127.0.0.1:8790/

## Publish
The site is meant for a GitHub repo named `j-crow010.github.io` (it serves at
https://j-crow010.github.io/). After changes: `git add -A`, `git commit -m "..."`, `git push`.
