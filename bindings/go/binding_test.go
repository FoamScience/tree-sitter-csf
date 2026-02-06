package tree_sitter_csf_test

import (
	"testing"

	tree_sitter "github.com/tree-sitter/go-tree-sitter"
	tree_sitter_csf "github.com/foamscience/tree-sitter-csf/bindings/go"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_csf.Language())
	if language == nil {
		t.Errorf("Error loading CSF Tree Sitter parser grammar")
	}
}
