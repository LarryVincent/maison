# Set up maison for a document

One call in a document's setup chunk: checks the fonts, makes
[`theme_maison()`](https://maison.profvincent.com/reference/theme_maison.md)
the default ggplot2 theme and
[`theme_maison_tt()`](https://maison.profvincent.com/reference/theme_maison_tt.md)
the default tinytable theme. Every chart and table after it picks up the
house style with no further calls.

## Usage

``` r
set_maison(
  base_family = "Hanken Grotesk",
  dark = FALSE,
  background = NULL,
  fallback = TRUE,
  plot_margin = ggplot2::margin(0, 0, 0, 0)
)
```

## Arguments

- base_family:

  The font family for charts. Any installed family works.

- dark:

  `TRUE` sets charts and table rules for dark slides.

- background, fallback, plot_margin:

  Passed to
  [`theme_maison()`](https://maison.profvincent.com/reference/theme_maison.md):
  the chart background (`NULL`, `"transparent"` or a color), whether a
  missing `base_family` falls back to `"sans"`, and the margin around
  every chart (none by default).

## Value

Invisibly, a list with the previous `theme` and `options`, so the call
can be undone with `ggplot2::theme_set(old$theme)` and
`options(old$options)`.

## Details

`set_maison()` sets exactly two pieces of session state: the default
ggplot2 theme, with
[`ggplot2::theme_set()`](https://ggplot2.tidyverse.org/reference/get_theme.html),
and the `tinytable_tt_theme` option. It never calls
[`update_geom_defaults()`](https://ggplot2.tidyverse.org/reference/update_defaults.html)
or sets `ggplot2.*` options; geom defaults and palettes travel inside
the theme.

It warns when the session already has `ggplot2.discrete.*` or
`ggplot2.continuous.*` options set, because ggplot2 lets those override
a theme's palettes. When `base_family` is not available it warns once
per session and, unless `fallback = FALSE`, draws charts in `"sans"`;
see
[`theme_maison()`](https://maison.profvincent.com/reference/theme_maison.md).

## Examples

``` r
old <- set_maison(base_family = "sans")

library(ggplot2)
ggplot(mpg, aes(class, fill = drv)) + geom_bar()

tinytable::tt(head(mtcars[1:4]))

    
      // The table is complete without scripts. Only adapt rules to live theme changes.
      if (window.TinyTableRules) {
        window.TinyTableRules.tables.add("tinytable_qkewu4lgmbegi7it54i5");
        window.addEventListener("load", window.TinyTableRules.watch, { once: true });
      }
    

    #tinytable_qkewu4lgmbegi7it54i5 td.tinytable_css_1, #tinytable_qkewu4lgmbegi7it54i5 th.tinytable_css_1 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.15em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: right }
    #tinytable_qkewu4lgmbegi7it54i5 td.tinytable_css_2, #tinytable_qkewu4lgmbegi7it54i5 th.tinytable_css_2 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #CBCAC9; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: right }
    #tinytable_qkewu4lgmbegi7it54i5 td.tinytable_css_3, #tinytable_qkewu4lgmbegi7it54i5 th.tinytable_css_3 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; font-weight: bold; text-align: right }
    #tinytable_qkewu4lgmbegi7it54i5 td.tinytable_css_4, #tinytable_qkewu4lgmbegi7it54i5 th.tinytable_css_4 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.15em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: left }
    #tinytable_qkewu4lgmbegi7it54i5 td.tinytable_css_5, #tinytable_qkewu4lgmbegi7it54i5 th.tinytable_css_5 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #CBCAC9; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; text-align: left }
    #tinytable_qkewu4lgmbegi7it54i5 td.tinytable_css_6, #tinytable_qkewu4lgmbegi7it54i5 th.tinytable_css_6 {  position: relative; --border-bottom: 1; --border-left: 0; --border-right: 0; --border-top: 0; --line-color-bottom: #28282B; --line-color-left: var(--tt-line-color); --line-color-right: var(--tt-line-color); --line-color-top: var(--tt-line-color); --line-width-bottom: 0.05em; --line-width-left: 0.1em; --line-width-right: 0.1em; --line-width-top: 0.1em; --line-type-bottom: solid; --line-type-left: solid; --line-type-right: solid; --line-type-top: solid; --trim-bottom-left: 0%; --trim-bottom-right: 0%; --trim-left-bottom: 0%; --trim-left-top: 0%; --trim-right-bottom: 0%; --trim-right-top: 0%; --trim-top-left: 0%; --trim-top-right: 0%; ; font-weight: bold; text-align: left }
    

      

mpg
```
