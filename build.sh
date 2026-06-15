#!/bin/bash

set -e

DOCS_DIR="docs"

rm -rf "$DOCS_DIR"
mkdir -p "$DOCS_DIR"

echo "Building MkDocs structure..."

# Copy the figures folder into the docs directory
if [ -d "figures" ]; then
    cp -r figures "$DOCS_DIR/"
    echo "✔ Figures folder copied to $DOCS_DIR/figures"
elif [ -d "11-performance-evaluation/figures" ]; then
    cp -r 11-performance-evaluation/figures "$DOCS_DIR/"
    echo "✔ Figures folder copied from 11-performance-evaluation to $DOCS_DIR/figures"
else
    echo "⚠ Warning: Could not find a 'figures' folder to copy!"
fi

# Cover page with clean, high-contrast metadata card
cat > "$DOCS_DIR/index.md" <<'EOF'

# The Ghost Whale: Practical Privacy with Selective Disclosure on the Post-Pectra EVM

<div class="author-card">
<table>
  <tr><td><strong>Author:</strong></td><td>Benjamin Ofem</td></tr>
  <tr><td><strong>Protocol:</strong></td><td>GhostShard</td></tr>
  <tr><td><strong>Date:</strong></td><td>June 2026</td></tr>
  <tr><td><strong>X (Twitter):</strong></td><td><a href="https://x.com/@CulturedBadBoy1" target="_blank" rel="noopener noreferrer">@CulturedBadBoy1</a></td></tr>
  <tr><td><strong>LinkedIn:</strong></td><td><a href="https://www.linkedin.com/in/benjamin-ofem-894a5a318" target="_blank" rel="noopener noreferrer">Benjamin Ofem</a></td></tr>
  <tr><td><strong>Repository:</strong></td><td><a href="https://github.com/giantgun/ghost-shard-protocol" target="_blank" rel="noopener noreferrer">GitHub: ghost-shard-protocol</a></td></tr>
</table>
</div>

---

EOF

cat 00-abstract/*.md >> "$DOCS_DIR/index.md"

# Chapters
cat 01-introduction/*.md > "$DOCS_DIR/01-introduction.md"
cat 02-design-rationale/*.md > "$DOCS_DIR/02-design-rationale.md"
cat 03-comparison-with-existing-systems/*.md > "$DOCS_DIR/03-comparison-with-existing-systems.md"
cat 04-system-overview/*.md > "$DOCS_DIR/04-system-overview.md"
cat 05-cryptographic-foundation/*.md > "$DOCS_DIR/05-cryptographic-foundation.md"
cat 06-execution-model/*.md > "$DOCS_DIR/06-execution-model.md"
cat 07-economic-model/*.md > "$DOCS_DIR/07-economic-model.md"
cat 08-privacy-analysis/*.md > "$DOCS_DIR/08-privacy-analysis.md"
cat 09-compliance-and-selective-disclosure/*.md > "$DOCS_DIR/09-compliance-and-selective-disclosure.md"
cat 10-security-analysis/*.md > "$DOCS_DIR/10-security-analysis.md"
cat 11-performance-evaluation/*.md > "$DOCS_DIR/11-performance-evaluation.md"
cat 12-roadmap-and-future-work/*.md > "$DOCS_DIR/12-roadmap-and-future-work.md"
cat 13-conclusion/*.md > "$DOCS_DIR/13-conclusion.md"
cat 14-appendices/*.md > "$DOCS_DIR/14-appendices.md"

# Automatically generate the clean, readable CSS stylesheet
echo "Generating high-contrast stylesheet..."
mkdir -p "$DOCS_DIR/stylesheets"
cat > "$DOCS_DIR/stylesheets/extra.css" <<'EOF'
:root {
  /* Restricts wide screen text flow for better eye tracking */
  --md-text-max-width: 44rem; 
}

/* Brightens page headings against dark backgrounds */
[data-md-color-scheme="slate"] h1, 
[data-md-color-scheme="slate"] h2, 
[data-md-color-scheme="slate"] h3,
[data-md-color-scheme="slate"] h4 {
  color: #ffffff !important;
  font-weight: 700;
  letter-spacing: -0.01em;
  margin-top: 2em !important;
}

/* Optimizes body text reading flow */
[data-md-color-scheme="slate"] .md-typeset {
  color: #e2e8f0 !important;
  line-height: 1.8;
  font-size: 0.85rem;
}

/* --- Navigation Sidebar Readability Fixes --- */

/* Brightens the section titles in the sidebar */
[data-md-color-scheme="slate"] .md-nav__title {
  color: #ffffff !important;
  font-weight: 700;
}

/* Brightens the unread chapter links */
[data-md-color-scheme="slate"] .md-nav__link {
  color: #cbd5e1 !important;
}

/* Highlights the active page link in bright white */
[data-md-color-scheme="slate"] .md-nav__link--active {
  color: #ffffff !important;
  font-weight: bold;
}

/* Brightens the site title in the top left header bar */
[data-md-color-scheme="slate"] .md-header__title {
  color: #ffffff !important;
}

/* Formats the author table on the main cover page */
.author-card {
  background: #1e293b;
  border-left: 4px solid #009688;
  padding: 1.25rem;
  border-radius: 6px;
  margin: 1.5rem 0 2.5rem 0;
}
.author-card table {
  margin: 0 !important;
  background: transparent !important;
  border: none !important;
}
.author-card td {
  border: none !important;
  padding: 0.4rem 1rem 0.4rem 0 !important;
}
EOF

echo "MkDocs build complete."

# Automatically create the MathJax helper configuration file
mkdir -p "$DOCS_DIR/javascripts"
cat > "$DOCS_DIR/javascripts/mathjax.js" <<'EOF'
window.MathJax = {
  tex: {
    // Tells MathJax to read single and double dollar signs
    inlineMath: [["\\(", "\\)"], ["$", "$"]],
    displayMath: [["\\[", "\\]"], ["$$", "$$"]],
    processEscapes: true,
    processEnvironments: true
  },
  options: {
    ignoreHtmlClass: ".*",
    processHtmlClass: "arithmatex"
  }
};
EOF
