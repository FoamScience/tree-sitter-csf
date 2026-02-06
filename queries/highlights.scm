; Confluence Storage Format - Syntax Highlighting Queries
;
; IMPORTANT: Do NOT add per-token tag delimiter patterns like:
;   "<" @tag.delimiter   ">" @tag.delimiter
; These create child-level extmarks with different highlight groups that
; fragment parent-level conceal into multiple groups, each producing
; its own conceal icon (e.g. "ℹℹℹ" instead of "ℹ").
;
; Tag structure is fully concealed, so highlighting it is unnecessary.
; Only content visible after conceal needs highlighting.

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
