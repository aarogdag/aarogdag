# År & Dag – website (plain HTML)

Ready-made web pages. Nothing needs to be built: what you upload is what people see.

## Put it online

1. Upload **everything in this folder** to the top level of your GitHub repository
   (not inside a sub-folder, and not the zip file itself).
   If the repository still has the files from the Hugo version, delete those first.
2. Go to **Settings → Pages**. Under **Build and deployment → Source** choose
   **Deploy from a branch**, then pick branch **main** and folder **/ (root)** and click **Save**.
3. After a minute or two the site is live. The address appears at the top of the Pages
   settings, e.g. `https://yourname.github.io/repository-name/`.

## Cover images

The covers live in a folder called `images` at the top level (next to `index.html`),
one file per release, named after its folder in `releases`, e.g. `images/spirit.jpg`.
A new release's cover goes there too.

## Where things are

| Page | File |
|---|---|
| Catalog (front page) | `index.html` |
| All releases | the `releases` folder – one folder per release |
| A release, e.g. Spirit | `releases/spirit/index.html` |
| Info / Shop / Newsletter | `info/index.html`, `shop/index.html`, `newsletter/index.html` |
| Look and colours | `css/main.css` |

## Small changes

Open the `.html` file in a text editor (on GitHub: open the file and click the pencil icon),
change the text between the tags, and save/commit. The site updates within a minute.

## Adding a release

1. In the `releases` folder, copy a release folder, e.g. `spirit`, and give it a new name,
   e.g. `new-record`. The folder name becomes the address: `aarogdag.net/releases/new-record/`.
2. In `releases/new-record/index.html` change the title, artist, text, credits, links and cover image.
3. In `index.html` (the catalog) copy one `<div class="portfolio-item">…</div>` block,
   paste it at the top of the list, and change its link (`./releases/new-record/`), cover,
   title and description.

Or just send the release details to Claude and ask for the updated files.
