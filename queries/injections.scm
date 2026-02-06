; Confluence Storage Format - Language Injection Queries

; Code macro: inject language from ac:parameter[@ac:name="language"] into CDATA
; Dynamic injection: extract language from the parameter value
(ac_element
  (ac_start_tag
    (ac_tag_name) @_macro_tag
    (Attribute
      (Name) @_name_attr
      (AttValue) @_macro_name))
  (content
    (ac_element
      (ac_start_tag
        (ac_tag_name) @_param_tag
        (Attribute
          (Name) @_param_attr
          (AttValue) @_lang_attr))
      (content
        (CharData) @injection.language)
      (ac_end_tag))
    (ac_element
      (ac_start_tag
        (ac_tag_name) @_body_tag)
      (content
        (CDSect
          (CData) @injection.content))
      (ac_end_tag)))
  (#eq? @_macro_tag "ac:structured-macro")
  (#eq? @_name_attr "ac:name")
  (#match? @_macro_name "code")
  (#eq? @_param_tag "ac:parameter")
  (#eq? @_param_attr "ac:name")
  (#match? @_lang_attr "language")
  (#eq? @_body_tag "ac:plain-text-body"))

; HTML macro: inject HTML
(ac_element
  (ac_start_tag
    (ac_tag_name) @_macro_tag
    (Attribute
      (Name) @_name_attr
      (AttValue) @_macro_name))
  (content
    (ac_element
      (ac_start_tag
        (ac_tag_name) @_body_tag)
      (content
        (CDSect
          (CData) @injection.content))
      (ac_end_tag)))
  (#eq? @_macro_tag "ac:structured-macro")
  (#eq? @_name_attr "ac:name")
  (#match? @_macro_name "html")
  (#eq? @_body_tag "ac:plain-text-body")
  (#set! injection.language "html"))

; Noformat macro: plain text (prevents parent language leaking)
(ac_element
  (ac_start_tag
    (ac_tag_name) @_macro_tag
    (Attribute
      (Name) @_name_attr
      (AttValue) @_macro_name))
  (content
    (ac_element
      (ac_start_tag
        (ac_tag_name) @_body_tag)
      (content
        (CDSect
          (CData) @injection.content))
      (ac_end_tag)))
  (#eq? @_macro_tag "ac:structured-macro")
  (#eq? @_name_attr "ac:name")
  (#match? @_macro_name "noformat")
  (#eq? @_body_tag "ac:plain-text-body")
  (#set! injection.language "text"))

; LaTeX macros (Server/DC): equation in ac:plain-text-body CDATA
(ac_element
  (ac_start_tag
    (ac_tag_name) @_macro_tag
    (Attribute
      (Name) @_name_attr
      (AttValue) @_macro_name))
  (content
    (ac_element
      (ac_start_tag
        (ac_tag_name) @_body_tag)
      (content
        (CDSect
          (CData) @injection.content))
      (ac_end_tag)))
  (#eq? @_macro_tag "ac:structured-macro")
  (#eq? @_name_attr "ac:name")
  (#match? @_macro_name "mathinline|mathblock|mathdisplay|unit|latex|orah-latex|latex-formatting")
  (#eq? @_body_tag "ac:plain-text-body")
  (#set! injection.language "latex"))

; LaTeX macros (Cloud): equation in ac:parameter[@ac:name="body"] CharData
(ac_element
  (ac_start_tag
    (ac_tag_name) @_macro_tag
    (Attribute
      (Name) @_name_attr
      (AttValue) @_macro_name))
  (content
    (ac_element
      (ac_start_tag
        (ac_tag_name) @_param_tag
        (Attribute
          (Name) @_param_attr
          (AttValue) @_param_val))
      (content
        (CharData) @injection.content)
      (ac_end_tag)))
  (#eq? @_macro_tag "ac:structured-macro")
  (#eq? @_name_attr "ac:name")
  (#match? @_macro_name "eazy-math-inline|easy-math-block")
  (#eq? @_param_tag "ac:parameter")
  (#eq? @_param_attr "ac:name")
  (#match? @_param_val "body")
  (#set! injection.language "latex"))
