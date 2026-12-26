describe("ho_cort atlas", {
  it("is a ggseg_atlas", {
    expect_s3_class(ho_cort(), "ggseg_atlas")
    expect_s3_class(ho_cort(), "cortical_atlas")
  })

  it("is valid", {
    expect_true(ggseg.formats::is_ggseg_atlas(ho_cort()))
  })

  it("has expected core rows", {
    expect_gt(nrow(ggseg.formats::atlas_core(ho_cort())), 90)
  })

  it("renders with ggseg", {
    expect_doppelganger("ho_cort-2d", ggseg::brain_test_plot(ho_cort()))
  })
})

describe("ho_sub atlas", {
  it("is a ggseg_atlas", {
    expect_s3_class(ho_sub(), "ggseg_atlas")
    expect_s3_class(ho_sub(), "subcortical_atlas")
  })

  it("is valid", {
    expect_true(ggseg.formats::is_ggseg_atlas(ho_sub()))
  })

  it("has brain_polygons 2D geometry", {
    expect_true(ggseg.formats::is_atlas_polygon(ho_sub()))
  })

  it("has a named palette", {
    pal <- ggseg.formats::atlas_palette(ho_sub())
    expect_type(pal, "character")
    expect_named(pal)
  })

  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    p <- ggplot2::ggplot() +
      ggseg::geom_brain(
        atlas = ho_sub(),
        mapping = ggplot2::aes(fill = label),
        show.legend = FALSE
      ) +
      ggplot2::theme_void()
    expect_s3_class(p, "ggplot")
  })
})

describe("deprecated camelCase names", {
  it("hoCort() warns and returns ho_cort()", {
    expect_snapshot(x <- hoCort())
    expect_identical(x, ho_cort())
  })

  it("hoSub() warns and returns ho_sub()", {
    expect_snapshot(x <- hoSub())
    expect_identical(x, ho_sub())
  })
})

describe("ho2_cort atlas", {
  it("is a ggseg_atlas", {
    expect_s3_class(ho2_cort(), "ggseg_atlas")
    expect_s3_class(ho2_cort(), "cortical_atlas")
  })

  it("is valid", {
    expect_true(ggseg.formats::is_ggseg_atlas(ho2_cort()))
  })

  it("has expected core rows", {
    expect_gt(nrow(ggseg.formats::atlas_core(ho2_cort())), 90)
  })

  it("renders with ggseg", {
    expect_doppelganger("ho2_cort-2d", ggseg::brain_test_plot(ho2_cort()))
  })
})

describe("ho2_sub atlas", {
  it("is a ggseg_atlas", {
    expect_s3_class(ho2_sub(), "ggseg_atlas")
    expect_s3_class(ho2_sub(), "subcortical_atlas")
  })

  it("is valid", {
    expect_true(ggseg.formats::is_ggseg_atlas(ho2_sub()))
  })

  it("keeps the 23 published HOA-2 structures", {
    expect_length(ggseg.formats::atlas_labels(ho2_sub()), 23)
  })

  it("includes the cerebellar grey/white split", {
    expect_setequal(
      grep(
        "Cerebellar",
        ggseg.formats::atlas_labels(ho2_sub()),
        value = TRUE,
        fixed = TRUE
      ),
      c(
        "Cerebellar_Cortex_Left",
        "Cerebellar_Cortex_Right",
        "Cerebellar_White_Matter_Left",
        "Cerebellar_White_Matter_Right"
      )
    )
  })

  it("draws the structures inside grey anatomical context", {
    # Context geometry is not part of core, so it shows up in the geometry
    # rather than in atlas_labels(). The silhouette is named `cortex_` when
    # the pipeline hands over a ribbon and `cortex` when aseg_context() has
    # to punch a solid outline hollow, so match the family, not one spelling.
    drawn <- ggseg.formats::atlas_geom(ho2_sub())$label
    expect_true(any(grepl("^cortex", drawn)))
  })

  it("gives a structure and its twin the same depth", {
    # geom_brain() paints rows in order, so a structure and its contralateral
    # twin must be adjacent or one will be drawn over and the other under the
    # same neighbour.
    labels <- ggseg.formats::atlas_geom(ho2_sub())$label
    paired <- grep("_(Left|Right)$", labels, value = TRUE)
    structure_of <- sub("_(Left|Right)$", "", paired)
    expect_identical(
      rle(structure_of)$lengths,
      rep(2L, length(unique(structure_of)))
    )
  })

  it("draws every structure once per view, in each plane kept", {
    atlas <- ho2_sub()
    planes <- sub("_\\d+$", "", ggseg.formats::atlas_views(atlas))
    expect_setequal(planes, c("axial", "coronal", "sagittal"))
    expect_length(ggseg.formats::atlas_undrawn(atlas), 0)
    expect_false(anyDuplicated(ggseg.formats::atlas_views(atlas)) > 0)
  })

  it("renders with ggseg", {
    expect_doppelganger(
      "ho2_sub-2d",
      ggseg::brain_test_plot(ho2_sub(), position = ggseg::position_brain())
    )
  })
})
