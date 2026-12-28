# ToDoList TDL Converter

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE.md)
[![Live Demo](https://img.shields.io/badge/Demo-Online%20at%20ardoid.eu-blue.svg)](https://ardoid.eu/tdl-converter/)
[![XSLT 3.0](https://img.shields.io/badge/XSLT-3.0-orange.svg)](https://www.w3.org/TR/xslt-30/)
[![Engine: SaxonJS 3](https://img.shields.io/badge/Engine-SaxonJS%203-blueviolet.svg)](https://www.saxonica.com/saxonjs/)

A fast, client-side web and CLI converter for [AbstractSpoon ToDoList](https://www.abstractspoon.com/) `.tdl` files. Converts task hierarchies, comments, and file links into clean **HTML** lists or **Markdown** outlines.

🌐 **Try the online tool:** **<https://ardoid.eu/tdl-converter/>**

---

![ToDoList TDL Converter Screenshot](docs/Screenshot.png)

---

## Features

- 🔒 **100% Client-Side & Private:** All conversions execute entirely inside your browser via [SaxonJS](https://www.saxonica.com/saxonjs/). Your `.tdl` files are **never uploaded** to any server.
- 🌳 **Hierarchy Preservation:** Keeps parent/child task nesting intact.
- 📝 **Rich Task Metadata:** Exports task titles, comments, and all file links (`FILEREFPATH`). Markdown also includes categories.
- 🌓 **Dual View & Themes:**
  - **Source View:** Editable raw HTML / Markdown output with instant live preview synchronization.
  - **Preview View:** Formatted visual preview that adapts to Light and Dark themes.
- 📋 **Easy Export:** One-click **Copy to clipboard** and **Download** as `.html` or `.md`.
- 🔤 **Encoding Auto-Detection:** Seamlessly reads UTF-8 as well as Windows UTF-16 (LE and BE with BOM).
- 💻 **CLI Mode:** Converts files on the command line with the same stylesheets (`npx xslt3`).

---

## Supported Conversions

| Format | Stylesheet | Output Description |
|---|---|---|
| **HTML** | `tdl2html.xsl` | Hierarchical nested `<ul>`/`<li>` structure with task titles, comment blocks, and clickable links. |
| **Markdown** | `tdl2md.xsl` | Outline with one heading per task, plus categories, comments, and links. |

A sample task list is included at [`docs/Sample.tdl`](docs/Sample.tdl) for quick testing.

---

## Web App Usage

1. Open **<https://ardoid.eu/tdl-converter/>** in any modern web browser.
2. Load your `.tdl` file by:
   - Clicking **Open .tdl**,
   - Dragging & dropping the file onto the **Input** pane, or
   - Pasting the raw XML directly into the text area.
3. Click **HTML** or **Markdown**.
4. Review the result in **Source** (editable) or **Preview** mode.
5. Click **Copy** or **Download**.

---

## Command Line Usage (CLI)

You can also convert files without the web page. This needs [Node.js](https://nodejs.org/) and a one-time `npm install` in the project folder.

**Convert to HTML:**
```bash
npx xslt3 -xsl:tdl2html.xsl -s:docs/Sample.tdl -o:output.html
```

**Convert to Markdown:**
```bash
npx xslt3 -xsl:tdl2md.xsl -s:docs/Sample.tdl -o:output.md
```

---

## Development & Build

### Prerequisites

- [Node.js](https://nodejs.org/) (v16+) and `npm`

### Setup

```bash
git clone https://github.com/ksowada/TDL-Converter.git
cd TDL-Converter
npm install
```

### Workflow: After Every Change

Run these steps in order from the project folder.

| Step | Command | What it does |
|---|---|---|
| 1. Build | `npm run build` | Compiles the stylesheets and recreates `dist/` |
| 2. Test | `./run.sh dist` | Serves the build at <http://localhost:8000> |
| 3. Save in Git | `git commit`, `git push` | GitHub then runs the build as a check |

To publish the web app, upload the contents of `dist/` to any static web server.

### Scripts in Detail

#### `npm run build`

Runs `build.sh`, which:

1. compiles `tdl2html.xsl` and `tdl2md.xsl` to `todo2html.sef.json` and `todo2md.sef.json`, the files the web page actually uses,
2. deletes `dist/` and fills it again with everything the web page needs.

Changes to the `.xsl` files have no effect on the web page until you build. `npm run build:html` and `npm run build:md` compile a single stylesheet without updating `dist/`.

#### `./run.sh [directory] [port]`

Starts a local test server that only your own computer can reach. Stop it with <kbd>Ctrl</kbd>+<kbd>C</kbd>.

```bash
./run.sh             # project folder at http://localhost:8000
./run.sh dist        # finished build
./run.sh dist 9000   # finished build on another port
```

`npm run serve` and `npm run serve:dist` do the same on port 8000, but other devices in your network can also reach them.

---

## Project Structure

```
├── app.js               # Application logic, event wiring, and theme management
├── index.html           # Main user interface and SEO metadata
├── style.css            # Responsive layout, themes, and viewport management
├── logo.webp            # Application logo
├── tdl2html.xsl         # XSLT 1.0/3.0 stylesheet for HTML conversion
├── tdl2md.xsl           # XSLT 3.0 stylesheet for Markdown conversion
├── build.sh             # Build script, started by npm run build
├── run.sh               # Local test server
├── package.json         # Build dependencies and npm scripts
├── saxonjs3/            # SaxonJS 3 runtime libraries
├── dist/                # Finished web app (generated, not in Git)
└── docs/
    ├── Sample.tdl       # Sample ToDoList file for testing
    └── Screenshot.png   # Application screenshot
```

---

## Privacy Notice

This application processes all data client-side inside the user's browser. No task titles, comments, file paths, or documents are transmitted over the network or saved on any server.

The hosted version at ardoid.eu counts page views with a self-hosted, cookieless Matomo. Other copies of the app do no tracking.

---

## License

This project is licensed under the [MIT License](LICENSE.md).

### Third-Party Software

- **[SaxonJS](https://www.saxonica.com/saxonjs/):** © Saxonica Ltd. Distributed for runtime transformation under Saxonica's license (see [`saxonjs3/LICENSE.txt`](saxonjs3/LICENSE.txt)).
- **[marked](https://github.com/markedjs/marked):** Markdown parser for browser preview.
- **[water.css](https://watercss.kognise.dev/):** Base styling foundation.
