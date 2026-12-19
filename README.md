# Keith Head's website

## Set up (once, on a Mac)

1. Install [Homebrew](https://brew.sh) if you don't have it.
2. In Terminal, run:

   ```bash
   brew install ruby
   echo 'export PATH="$(brew --prefix ruby)/bin:$PATH"' >> ~/.zshrc
   ```

3. Open a new Terminal window. Type `cd `, drag this folder into the window, and press Enter. Then run:

   ```bash
   bundle install
   ```

## View the site

1. In Terminal, go to this folder (`cd `, then drag it in) and run:

   ```bash
   bundle exec jekyll serve --config _config.yml,_config.dev.yml
   ```

2. Open <http://localhost:4000> in your browser.
3. Press Ctrl+C in Terminal to stop.

Please don't run this while Eileen is running it too, because Dropbox will create conflicting copies.

## Edit the site

Each tab is a text file in `_pages/`. Save it, then refresh the browser.

| Tab | File |
|---|---|
| Home | `about.md` |
| Publications | `publications.md` |
| In Progress | `research.md` |
| Supplementary Materials | `supplementary.md` |
| Teaching | `teaching.md` |
| Research Advice and blog | `research-advice.md`, `research-advice/`, `blog/` |

PDFs and other files are in `files/`. Text between `<!--` and `-->` is hidden; delete those two marks to show it.
