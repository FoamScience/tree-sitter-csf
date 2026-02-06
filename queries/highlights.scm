; Confluence Storage Format - Syntax Highlighting Queries
;
; IMPORTANT: Do NOT add per-token tag delimiter patterns like:
;   "<" @tag.delimiter   ">" @tag.delimiter
; These create child-level extmarks with different highlight groups that
; fragment parent-level conceal into multiple groups, each producing
; its own conceal icon (e.g. "ℹℹℹ" instead of "ℹ").
;
; Tag-level highlights (STag, ETag, etc.) are safe — they sit at the
; same level as @conceal captures and coexist without fragmentation.
; Concealed in normal mode; highlighted in insert mode.

; ══════════════════════════════════════════════════════════════════════
; Tag structure (visible in insert mode when conceal is off)
; ══════════════════════════════════════════════════════════════════════

; XHTML open/close/self-closing tags
(STag) @tag
(ETag) @tag
(EmptyElemTag) @tag

; AC namespace tags (Confluence macros, tasks, links, images)
(ac_start_tag) @tag
(ac_end_tag) @tag
(ac_empty_tag) @tag

; RI namespace tags (resource identifiers)
(ri_start_tag) @tag
(ri_end_tag) @tag
(ri_empty_tag) @tag

; CDATA delimiters
(CDStart) @tag.delimiter
(CDEnd) @tag.delimiter

; --- Content inside formatted elements ---

; Bold text
(element (STag (Name) @_n) (content (CharData) @markup.strong) (#eq? @_n "strong"))

; Italic text
(element (STag (Name) @_n) (content (CharData) @markup.italic) (#eq? @_n "em"))

; Inline code
(element (STag (Name) @_n) (content (CharData) @markup.raw) (#eq? @_n "code"))

; Strikethrough text
(element (STag (Name) @_n) (content (CharData) @markup.strikethrough) (#eq? @_n "s"))

; Heading text
(element (STag (Name) @_n) (content (CharData) @markup.heading.1) (#eq? @_n "h1"))
(element (STag (Name) @_n) (content (CharData) @markup.heading.2) (#eq? @_n "h2"))
(element (STag (Name) @_n) (content (CharData) @markup.heading.3) (#eq? @_n "h3"))
(element (STag (Name) @_n) (content (CharData) @markup.heading.4) (#eq? @_n "h4"))
(element (STag (Name) @_n) (content (CharData) @markup.heading.5) (#eq? @_n "h5"))
(element (STag (Name) @_n) (content (CharData) @markup.heading.6) (#eq? @_n "h6"))

; Link text
(element (STag (Name) @_n) (content (CharData) @markup.link) (#eq? @_n "a"))

; Blockquote text
(element (STag (Name) @_n) (content (CharData) @markup.quote) (#eq? @_n "blockquote"))

; --- CDATA ---
(CDSect (CData) @markup.raw)

; Math content (CDATA body in mathblock, parameter body in mathinline)
(CDSect (CData) @markup.math)

; --- References ---
(EntityRef) @constant
(CharRef) @character

; --- Errors ---
(ErroneousETag) @error

; --- Comments ---
(Comment) @comment

; --- Text content ---
(CharData) @none
