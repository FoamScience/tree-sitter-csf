; Confluence Storage Format - Conceal Queries
;
; Pattern: use (STag (Name) @_n) @conceal (#eq? @_n "tag") to match on
; the Name child (pure text like "p") and conceal the parent STag node.
; Never use #match? on STag/ETag directly — their text includes delimiters
; (e.g., "<p>" not "p") which breaks anchored regex patterns.

; ══════════════════════════════════════════════════════════════════════
; XHTML Headings: <hN>text</hN> → icon + space + text
; ══════════════════════════════════════════════════════════════════════

; h1
(element (STag "<" @conceal (Name) @_n) (#eq? @_n "h1") (#set! conceal "󰉫"))
(element (STag (Name) @conceal) (#eq? @conceal "h1") (#set! conceal ""))
(element (STag (Name) @_n ">" @conceal) (#eq? @_n "h1") (#set! conceal " "))
(element (ETag (Name) @_n) @conceal (#eq? @_n "h1") (#set! conceal ""))

; h2
(element (STag "<" @conceal (Name) @_n) (#eq? @_n "h2") (#set! conceal "󰉬"))
(element (STag (Name) @conceal) (#eq? @conceal "h2") (#set! conceal ""))
(element (STag (Name) @_n ">" @conceal) (#eq? @_n "h2") (#set! conceal " "))
(element (ETag (Name) @_n) @conceal (#eq? @_n "h2") (#set! conceal ""))

; h3
(element (STag "<" @conceal (Name) @_n) (#eq? @_n "h3") (#set! conceal "󰉭"))
(element (STag (Name) @conceal) (#eq? @conceal "h3") (#set! conceal ""))
(element (STag (Name) @_n ">" @conceal) (#eq? @_n "h3") (#set! conceal " "))
(element (ETag (Name) @_n) @conceal (#eq? @_n "h3") (#set! conceal ""))

; h4
(element (STag "<" @conceal (Name) @_n) (#eq? @_n "h4") (#set! conceal "󰉮"))
(element (STag (Name) @conceal) (#eq? @conceal "h4") (#set! conceal ""))
(element (STag (Name) @_n ">" @conceal) (#eq? @_n "h4") (#set! conceal " "))
(element (ETag (Name) @_n) @conceal (#eq? @_n "h4") (#set! conceal ""))

; h5
(element (STag "<" @conceal (Name) @_n) (#eq? @_n "h5") (#set! conceal "󰉯"))
(element (STag (Name) @conceal) (#eq? @conceal "h5") (#set! conceal ""))
(element (STag (Name) @_n ">" @conceal) (#eq? @_n "h5") (#set! conceal " "))
(element (ETag (Name) @_n) @conceal (#eq? @_n "h5") (#set! conceal ""))

; h6
(element (STag "<" @conceal (Name) @_n) (#eq? @_n "h6") (#set! conceal "󰉰"))
(element (STag (Name) @conceal) (#eq? @conceal "h6") (#set! conceal ""))
(element (STag (Name) @_n ">" @conceal) (#eq? @_n "h6") (#set! conceal " "))
(element (ETag (Name) @_n) @conceal (#eq? @_n "h6") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; Inline formatting: tags hidden, content styled via highlights.scm
; ══════════════════════════════════════════════════════════════════════

(element (STag (Name) @_n) @conceal (#any-of? @_n "strong" "em" "code" "s") (#set! conceal ""))
(element (ETag (Name) @_n) @conceal (#any-of? @_n "strong" "em" "code" "s") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; Invisible tags (structural wrappers)
; ══════════════════════════════════════════════════════════════════════

(element (STag (Name) @_n) @conceal
  (#any-of? @_n "p" "u" "ul" "ol" "table" "tr" "tbody" "thead" "span" "div" "pre" "sup" "sub")
  (#set! conceal ""))
(element (ETag (Name) @_n) @conceal
  (#any-of? @_n "p" "u" "ul" "ol" "table" "tr" "tbody" "thead" "span" "div" "pre" "sup" "sub")
  (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; List items: <li> → bullet
; ══════════════════════════════════════════════════════════════════════

(element (STag (Name) @_n) @conceal (#eq? @_n "li") (#set! conceal "●"))
(element (ETag (Name) @_n) @conceal (#eq? @_n "li") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; Block elements
; ══════════════════════════════════════════════════════════════════════

(element (STag (Name) @_n) @conceal (#eq? @_n "blockquote") (#set! conceal "▎"))
(element (ETag (Name) @_n) @conceal (#eq? @_n "blockquote") (#set! conceal ""))
(element (EmptyElemTag (Name) @_n) @conceal (#eq? @_n "hr") (#set! conceal "─"))
(element (EmptyElemTag (Name) @_n) @conceal (#eq? @_n "br") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; Links & images
; ══════════════════════════════════════════════════════════════════════

(element (STag (Name) @_n) @conceal (#eq? @_n "a") (#set! conceal ""))
(element (ETag (Name) @_n) @conceal (#eq? @_n "a") (#set! conceal ""))
(element (EmptyElemTag (Name) @_n) @conceal (#eq? @_n "img") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; Table cells
; ══════════════════════════════════════════════════════════════════════

(element (STag (Name) @_n) @conceal (#eq? @_n "td") (#set! conceal "│"))
(element (ETag (Name) @_n) @conceal (#eq? @_n "td") (#set! conceal ""))
(element (STag (Name) @_n) @conceal (#eq? @_n "th") (#set! conceal "┃"))
(element (ETag (Name) @_n) @conceal (#eq? @_n "th") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; Metadata comments
; ══════════════════════════════════════════════════════════════════════

(Comment) @conceal (#set! conceal "…")

; ══════════════════════════════════════════════════════════════════════
; AC: Structured macros — conceal start/end tags
; ══════════════════════════════════════════════════════════════════════

; Info panel
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "info") (#set! conceal "ℹ"))

; Warning panel
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "warning") (#set! conceal "⚠"))

; Note panel
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "note") (#set! conceal "✎"))

; Tip panel
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "tip") (#set! conceal "✓"))

; Code block
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "code") (#set! conceal ""))

; Status macro
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "status") (#set! conceal "●"))

; Expand macro
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "expand") (#set! conceal "▶"))

; Panel macro
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "panel") (#set! conceal "▭"))

; Anchor macro
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "anchor") (#set! conceal "⚓"))

; TOC macro
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name") (#match? @_v "toc") (#set! conceal "☰"))

; Math block macros
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name")
  (#match? @_v "mathblock|mathdisplay|mathblock-table|mathblock-ref|easy-math-block|latex")
  (#set! conceal "∑"))

; Math inline macros
(ac_element (ac_start_tag (ac_tag_name) @_t (Attribute (Name) @_a (AttValue) @_v)) @conceal
  (#eq? @_t "ac:structured-macro") (#eq? @_a "ac:name")
  (#match? @_v "mathinline|unit|eazy-math-inline")
  (#set! conceal "∫"))

; All structured-macro closing tags → hidden
(ac_element (ac_end_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:structured-macro") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; AC: Task elements
; ══════════════════════════════════════════════════════════════════════

; Task list wrapper → hidden
(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-list") (#set! conceal ""))
(ac_element (ac_end_tag   (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-list") (#set! conceal ""))

; Task wrapper → hidden
(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task") (#set! conceal ""))
(ac_element (ac_end_tag   (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task") (#set! conceal ""))

; Task ID → hidden (tag + content)
(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-id") (#set! conceal ""))
(ac_element (ac_end_tag   (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-id") (#set! conceal ""))
(ac_element (ac_start_tag (ac_tag_name) @_t) (content (CharData) @conceal) (#eq? @_t "ac:task-id") (#set! conceal ""))

; Task status → checkbox icon
(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-status") (#set! conceal ""))
(ac_element (ac_end_tag   (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-status") (#set! conceal ""))
(ac_element (ac_start_tag (ac_tag_name) @_t) (content (CharData) @conceal)
  (#eq? @_t "ac:task-status") (#eq? @conceal "incomplete") (#set! conceal "○"))
(ac_element (ac_start_tag (ac_tag_name) @_t) (content (CharData) @conceal)
  (#eq? @_t "ac:task-status") (#eq? @conceal "complete") (#set! conceal "☑"))

; Task body → space before content
(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-body") (#set! conceal " "))
(ac_element (ac_end_tag   (ac_tag_name) @_t) @conceal (#eq? @_t "ac:task-body") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; AC: Body and parameter tags → hidden
; ══════════════════════════════════════════════════════════════════════

(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal
  (#any-of? @_t "ac:rich-text-body" "ac:plain-text-body" "ac:parameter") (#set! conceal ""))
(ac_element (ac_end_tag (ac_tag_name) @_t) @conceal
  (#any-of? @_t "ac:rich-text-body" "ac:plain-text-body" "ac:parameter") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; AC: Links and images
; ══════════════════════════════════════════════════════════════════════

(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:link") (#set! conceal "🔗"))
(ac_element (ac_end_tag   (ac_tag_name) @_t) @conceal (#eq? @_t "ac:link") (#set! conceal ""))
(ac_element (ac_start_tag (ac_tag_name) @_t) @conceal (#eq? @_t "ac:image") (#set! conceal "🖼"))
(ac_element (ac_end_tag   (ac_tag_name) @_t) @conceal (#eq? @_t "ac:image") (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; AC: Emoticon
; ══════════════════════════════════════════════════════════════════════

(ac_empty_tag (ac_tag_name) @conceal (#eq? @conceal "ac:emoticon") (#set! conceal "☺"))

; ══════════════════════════════════════════════════════════════════════
; CDATA delimiters → hidden (show only the content)
; ══════════════════════════════════════════════════════════════════════

(CDSect (CDStart) @conceal (#set! conceal ""))
(CDSect (CDEnd) @conceal (#set! conceal ""))

; ══════════════════════════════════════════════════════════════════════
; ri: namespace elements → hidden (resource identifiers are metadata)
; ══════════════════════════════════════════════════════════════════════

(ri_empty_tag) @conceal (#set! conceal "")
(ri_start_tag) @conceal (#set! conceal "")
(ri_end_tag) @conceal (#set! conceal "")
