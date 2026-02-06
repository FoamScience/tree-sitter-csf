# CSF grammar for TreeSitter

A [tree-sitter](https://tree-sitter.github.io/) grammar for [Confluence storage format](https://confluence.atlassian.com/doc/confluence-storage-format-790796544.html).

## Overview

CSF extends XML with `ri:` and `ac:` namespaces for Conflence-specific macros.
This grammar extends `tree-sitter-xml` with Confluence constructs.

> [!IMPORTANT]
> - This is not meant to have extensive feature support for the format.
> - Just enough things to be able to adequetly write/edit jira tasks in Neovim.

## Installation

### Building from source
```bash
git clone https://github.com/FoamScience/tree-sitter-csf
cd tree-sitter-csf
npm install
tree-sitter generate
tree-sitter parse <your_file>.csf
```

## License

MIT

