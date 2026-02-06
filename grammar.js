/**
 * @file Confluence Storage Format grammar for Tree Sitter
 * @author Mohammed Elwardi Fadeli <elwardifadeli@gmail.com>
 * @license MIT
 */

/// <reference types="tree-sitter-cli/dsl" />
// @ts-check

const O = optional;

/** @param {GrammarSymbols<any>} $ @param {'"' | "'"} q */
const att_value = ($, q) =>
  seq(q, field('content', repeat(choice(new RegExp(`[^<&${q}]`), $._Reference))), q);

export default grammar({
  name: 'csf',

  externals: $ => [
    $.Comment,
    $.CharData,
    $.CData,
    $._start_tag_name,
    $._end_tag_name,
    $._erroneous_end_name,
    $._ac_start_tag_name,
    $._ac_end_tag_name,
    $._ri_start_tag_name,
    $._ri_end_tag_name,
    $._self_closing_tag_delimiter,
  ],

  extras: _ => [],

  conflicts: $ => [
    [$.content],
  ],

  word: $ => $.Name,

  rules: {
    // CSF is a fragment (no prolog/DOCTYPE), just a sequence of nodes
    document: $ => repeat($._node),

    _node: $ => choice(
      $.element,
      $.ac_element,
      $.ri_element,
      $.CharData,
      $._Reference,
      $.CDSect,
      $.Comment,
      $.ErroneousETag,
      $._S,
    ),

    // --- Standard XHTML elements (p, div, table, h1, etc.) ---
    element: $ => choice(
      $.EmptyElemTag,
      seq($.STag, O($.content), $.ETag),
    ),

    STag: $ => seq(
      '<',
      alias($._start_tag_name, $.Name),
      repeat(seq($._S, $.Attribute)),
      O($._S),
      '>',
    ),

    ETag: $ => seq(
      '</',
      alias($._end_tag_name, $.Name),
      O($._S),
      '>',
    ),

    EmptyElemTag: $ => seq(
      '<',
      alias($._start_tag_name, $.Name),
      repeat(seq($._S, $.Attribute)),
      O($._S),
      alias($._self_closing_tag_delimiter, '/>'),
    ),

    ErroneousETag: $ => seq(
      '</',
      alias($._erroneous_end_name, $.Name),
      O($._S),
      '>',
    ),

    // --- ac: namespace elements ---
    ac_element: $ => choice(
      $.ac_empty_tag,
      seq($.ac_start_tag, O($.content), $.ac_end_tag),
    ),

    ac_start_tag: $ => seq(
      '<',
      alias($._ac_start_tag_name, $.ac_tag_name),
      repeat(seq($._S, $.Attribute)),
      O($._S),
      '>',
    ),

    ac_end_tag: $ => seq(
      '</',
      alias($._ac_end_tag_name, $.ac_tag_name),
      O($._S),
      '>',
    ),

    ac_empty_tag: $ => seq(
      '<',
      alias($._ac_start_tag_name, $.ac_tag_name),
      repeat(seq($._S, $.Attribute)),
      O($._S),
      alias($._self_closing_tag_delimiter, '/>'),
    ),

    // --- ri: namespace elements ---
    ri_element: $ => choice(
      $.ri_empty_tag,
      seq($.ri_start_tag, O($.content), $.ri_end_tag),
    ),

    ri_start_tag: $ => seq(
      '<',
      alias($._ri_start_tag_name, $.ri_tag_name),
      repeat(seq($._S, $.Attribute)),
      O($._S),
      '>',
    ),

    ri_end_tag: $ => seq(
      '</',
      alias($._ri_end_tag_name, $.ri_tag_name),
      O($._S),
      '>',
    ),

    ri_empty_tag: $ => seq(
      '<',
      alias($._ri_start_tag_name, $.ri_tag_name),
      repeat(seq($._S, $.Attribute)),
      O($._S),
      alias($._self_closing_tag_delimiter, '/>'),
    ),

    // --- Shared content ---
    content: $ => repeat1(choice(
      $.CharData,
      $.element,
      $.ac_element,
      $.ri_element,
      $._Reference,
      $.CDSect,
      $.Comment,
      $.ErroneousETag,
    )),

    // --- Attributes ---
    Attribute: $ => seq($.Name, $._Eq, $.AttValue),

    AttValue: $ => choice(
      att_value($, '"'),
      att_value($, "'"),
    ),

    // --- CDATA ---
    CDSect: $ => prec.left(seq(
      $.CDStart,
      O($.CData),
      $.CDEnd,
    )),

    CDStart: _ => '<![CDATA[',
    CDEnd: _ => ']]>',

    // --- References ---
    _Reference: $ => choice($.EntityRef, $.CharRef),

    EntityRef: $ => seq('&', $.Name, ';'),

    CharRef: _ => choice(
      seq('&#', /[0-9]+/, ';'),
      seq('&#x', /[0-9a-fA-F]+/, ';'),
    ),

    // --- Common ---
    _Eq: $ => seq(O($._S), '=', O($._S)),

    _S: _ => /[ \t\r\n]+/,

    Name: _ => /[a-zA-Z_][a-zA-Z0-9_:.·-]*/,
  },
});
