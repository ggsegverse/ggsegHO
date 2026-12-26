# Harvard-Oxford Atlas 2.0 Cortical

Cortical parcellation with 49 regions per hemisphere from the
Harvard-Oxford Atlas 2.0 (HOA-2), based on 50 HCP subjects. Contains 2D
polygon geometry for
[`ggseg::geom_brain()`](https://ggsegverse.github.io/ggseg/reference/ggbrain.html)
and 3D vertex indices for
[`ggseg3d::ggseg3d()`](https://ggsegverse.github.io/ggseg3d/reference/ggseg3d.html).

## Usage

``` r
ho2_cort()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (cortical).

## References

Rushmore RJ, et al. (2022). Frontiers in Neuroanatomy 16:1035420.
([doi:10.3389/fnana.2022.1035420](https://doi.org/10.3389/fnana.2022.1035420)
)

## See also

Other ggseg_atlases:
[`ho2_sub()`](https://ggsegverse.github.io/ggsegHO/reference/ho2_sub.md),
[`ho_cort()`](https://ggsegverse.github.io/ggsegHO/reference/ho_cort.md),
[`ho_sub()`](https://ggsegverse.github.io/ggsegHO/reference/ho_sub.md)

Other cortical_atlases:
[`ho_cort()`](https://ggsegverse.github.io/ggsegHO/reference/ho_cort.md)

## Examples

``` r
ho2_cort()
#> 
#> ── ho2_cortical_cortical ggseg atlas ───────────────────────────────────────────
#> Type: cortical
#> Regions: 49
#> Hemispheres: left, right
#> Views: inferior, lateral, medial, superior
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>    hemi region        label display
#> 1  left     fp   lh_FP_Left      FP
#> 2  left     f1   lh_F1_Left      F1
#> 3  left     f2   lh_F2_Left      F2
#> 4  left    f3t  lh_F3t_Left     F3t
#> 5  left    f3o  lh_F3o_Left     F3o
#> 6  left   foct lh_FOCt_Left    FOCt
#> 7  left     fo   lh_FO_Left      FO
#> 8  left     co   lh_CO_Left      CO
#> 9  left     po   lh_PO_Left      PO
#> 10 left     pp   lh_PP_Left      PP
#> ... with 88 more rows
plot(ho2_cort())
```
