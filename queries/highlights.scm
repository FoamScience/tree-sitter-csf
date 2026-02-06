; Confluence Storage Format - Syntax Highlighting Queries

; --- Tags ---

; ac: namespace tags (Confluence-specific elements)
(ac_start_tag (ac_tag_name) @tag.builtin)
(ac_end_tag (ac_tag_name) @tag.builtin)
(ac_empty_tag (ac_tag_name) @tag.builtin)

; ri: namespace tags (resource identifiers)
(ri_start_tag (ri_tag_name) @tag.attribute)
(ri_end_tag (ri_tag_name) @tag.attribute)
(ri_empty_tag (ri_tag_name) @tag.attribute)

; Standard XHTML tags
(STag (Name) @tag)
(ETag (Name) @tag)
(EmptyElemTag (Name) @tag)

; --- Tag delimiters ---
"<" @tag.delimiter
"</" @tag.delimiter
">" @tag.delimiter
"/>" @tag.delimiter

; --- Attributes ---
(Attribute (Name) @tag.attribute)
(AttValue) @string

; Highlight ac:name attribute value as a semantic identifier
(Attribute
  (Name) @_attr_name
  (AttValue) @markup.heading
  (#eq? @_attr_name "ac:name"))

; --- CDATA ---
(CDStart) @module
(CDEnd) @module
(CData) @markup.raw

; --- References ---
(EntityRef) @constant
(CharRef) @character

; --- Errors ---
(ErroneousETag) @error

; --- Comments ---
(Comment) @comment

; --- Text content ---
(CharData) @none
