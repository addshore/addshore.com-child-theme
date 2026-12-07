# addshore.com child theme

WordPress styling customisations for addshore.com. This first version is **CSS only**: the repo does not ship a child theme, bundle GeneratePress or WordPress core, or deploy to the site.

## Editing and using the CSS

- The numbered files in `css/` are loaded in filename order. Keep this order if changing the file layout, since CSS cascade order matters.
- Run `sh scripts/build-css.sh` from the repo to generate `dist/additional.css`.
- On GitHub, open the **Build Additional CSS** Actions run. The run summary has copyable CSS and the **additional-css** artifact contains the same file.
- In WordPress, save a backup of the current **Appearance → Customize → Additional CSS** text, then replace the tracked CSS with the built file and preview before publishing. Keep any styles added to WordPress after this initial import.

The workflow builds on pull requests, pushes to `main`, or manual dispatch. It has no WordPress credentials and makes no changes to the site. Visual diffs and a child theme can be added after this baseline is in place.
