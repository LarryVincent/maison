# The maison tinytable theme

The house table: hairline rules between rows, a heavier rule under the
last row, bold column headers, and the first column left-aligned with
the rest right-aligned. Use it for one table with
`tt(df, theme = theme_maison_tt)`, or for every table in a document with
[`set_maison()`](https://maison.profvincent.com/reference/set_maison.md).

## Usage

``` r
theme_maison_tt(x, dark = FALSE, ...)
```

## Arguments

- x:

  A table made by
  [`tinytable::tt()`](https://vincentarelbundock.github.io/tinytable/man/tt.html).

- dark:

  `TRUE` draws the rules in warm_white, for tables on dark slides.

- ...:

  Ignored. Present because tinytable calls a theme as `theme(x, ...)`.

## Value

The styled tinytable.

## Details

The theme draws only what a stylesheet cannot know: where the rules go,
the bold header row and the column alignment. Typeface and size are left
to CSS. In HTML the table carries the classes `tinytable` and
`compact-design-tbl`, which the Tweed and Twill stylesheets set in IBM
Plex Mono; elsewhere the table inherits the document's font.

The rules are placed when the theme is applied, from the table's size at
that moment. Rows added afterwards, for example with
`tinytable::group_tt(i = )`, do not move the heavier closing rule.

To change the alignment, style the table afterwards, for example
`tinytable::style_tt(tab, j = 2, align = "l")`.

## Examples

``` r
library(tinytable)
tt(head(mtcars[1:4]), theme = theme_maison_tt)

    
      // The table is complete without scripts. Only adapt rules to live theme changes.
      if (window.TinyTableRules) {
        window.TinyTableRules.tables.add("tinytable_pr2avmxfvf09xztu4flk");
        window.addEventListener("load", window.TinyTableRules.watch, { once: true });
      }
    

    #tinytable_pr2avmxfvf09xztu4flk td.tinytable_css_1, #tinytable_pr2avmxfvf09xztu4flk th.tinytable_css_1 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.15em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: right }
    #tinytable_pr2avmxfvf09xztu4flk td.tinytable_css_2, #tinytable_pr2avmxfvf09xztu4flk th.tinytable_css_2 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #CBCAC9; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: right }
    #tinytable_pr2avmxfvf09xztu4flk td.tinytable_css_3, #tinytable_pr2avmxfvf09xztu4flk th.tinytable_css_3 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; font-weight: bold; text-align: right }
    #tinytable_pr2avmxfvf09xztu4flk td.tinytable_css_4, #tinytable_pr2avmxfvf09xztu4flk th.tinytable_css_4 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.15em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: left }
    #tinytable_pr2avmxfvf09xztu4flk td.tinytable_css_5, #tinytable_pr2avmxfvf09xztu4flk th.tinytable_css_5 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #CBCAC9; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: left }
    #tinytable_pr2avmxfvf09xztu4flk td.tinytable_css_6, #tinytable_pr2avmxfvf09xztu4flk th.tinytable_css_6 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; font-weight: bold; text-align: left }
    

      

mpg
```
