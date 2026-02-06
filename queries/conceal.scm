; Confluence Storage Format - Conceal Queries (Neovim-specific)
;
; These queries use Neovim's conceal feature to replace verbose CSF markup
; with compact symbols. Requires `vim.treesitter.start()` with conceal support.

; --- Macro type indicators ---
; Info macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "info")
  (#set! conceal "ℹ"))

; Warning macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "warning")
  (#set! conceal "⚠"))

; Note macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "note")
  (#set! conceal "✎"))

; Tip macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "tip")
  (#set! conceal "✓"))

; Code macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "code")
  (#set! conceal "`"))

; Status macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "status")
  (#set! conceal "●"))

; Expand macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "expand")
  (#set! conceal "▶"))

; Panel macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "panel")
  (#set! conceal "▭"))

; Anchor macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "anchor")
  (#set! conceal "⚓"))

; TOC macro opening tag
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "toc")
  (#set! conceal "☰"))

; Emoticon element
(ac_empty_tag
  (ac_tag_name) @conceal
  (#eq? @conceal "ac:emoticon")
  (#set! conceal "☺"))

; --- LaTeX macros ---
; Block equation macros
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "mathblock|mathdisplay|mathblock-table|mathblock-ref|easy-math-block")
  (#set! conceal "Σ"))

; Inline equation macros
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "mathinline|unit|eazy-math-inline")
  (#set! conceal "∑"))

; Generic LaTeX macros (latex, latex-formatting, orah-latex)
(ac_element
  (ac_start_tag
    (ac_tag_name) @_tag
    (Attribute
      (Name) @_attr
      (AttValue) @_val))
  (#eq? @_tag "ac:structured-macro")
  (#eq? @_attr "ac:name")
  (#match? @_val "latex")
  (#set! conceal "Σ"))

; --- Body tags: conceal to reduce visual noise ---
(ac_start_tag
  (ac_tag_name) @conceal
  (#any-of? @conceal "ac:rich-text-body" "ac:plain-text-body")
  (#set! conceal " "))

(ac_end_tag
  (ac_tag_name) @conceal
  (#any-of? @conceal "ac:rich-text-body" "ac:plain-text-body")
  (#set! conceal " "))

; --- Links and images ---
(ac_start_tag
  (ac_tag_name) @conceal
  (#eq? @conceal "ac:link")
  (#set! conceal "🔗"))

(ac_start_tag
  (ac_tag_name) @conceal
  (#eq? @conceal "ac:image")
  (#set! conceal "🖼"))

; --- Tasks ---
(ac_start_tag
  (ac_tag_name) @conceal
  (#eq? @conceal "ac:task")
  (#set! conceal "☐"))

; --- ri: elements (metadata, conceal entirely) ---
(ri_empty_tag
  (ri_tag_name) @conceal
  (#set! conceal " "))

(ri_start_tag
  (ri_tag_name) @conceal
  (#set! conceal " "))

(ri_end_tag
  (ri_tag_name) @conceal
  (#set! conceal " "))
