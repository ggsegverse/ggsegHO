# Changelog

## ggsegHO 3.0.2

- The package describes itself as part of the ggsegverse

## ggsegHO 3.0.1

- The package describes itself as part of the ggsegverse

## ggsegHO 3.0.0

- `ho_cort`, `ho_sub`, `ho2_cort` and `ho2_sub` are rebuilt with the
  current ggseg.extra pipeline as S7 `ggseg_atlas` objects; `region`
  follows the label/region/display contract and `display` keeps the
  source spelling. The cortical geometry is polished (simplified and
  smoothed) and `ho_sub` keeps only the two slabs that draw every
  structure. Requires ggseg.formats \>= 0.0.4.9073.

## ggsegHO 2.1.0

### Atlas naming

- The FSL Harvard-Oxford atlases are renamed to snake_case, matching the
  HOA-2 atlases and the rest of the ggsegverse:
  [`hoCort()`](https://ggsegverse.github.io/ggsegHO/reference/ggsegHO-deprecated.md)
  is now
  [`ho_cort()`](https://ggsegverse.github.io/ggsegHO/reference/ho_cort.md)
  and
  [`hoSub()`](https://ggsegverse.github.io/ggsegHO/reference/ggsegHO-deprecated.md)
  is now
  [`ho_sub()`](https://ggsegverse.github.io/ggsegHO/reference/ho_sub.md).
  The old names still work and return the same atlas, with a deprecation
  warning.

### Harvard-Oxford Atlas 2.0

- [`ho2_sub()`](https://ggsegverse.github.io/ggsegHO/reference/ho2_sub.md)
  is rebuilt on a **grey-brain anatomical context**, the same route
  [`ho_sub()`](https://ggsegverse.github.io/ggsegHO/reference/ho_sub.md)
  takes: the parcels are embedded in the fsaverage5 `aseg` through
  `ggseg.extra::prepare_subcortical_mni152()`, the slice positions come
  from `subcortical_slabs()` rather than being hard-coded, and the
  surrounding cortex and white matter are drawn as grey context.
  Previously the structures floated on an empty canvas across 12 cramped
  views.

- **`ho2_cereb()` is removed**; its four structures are part of
  [`ho2_sub()`](https://ggsegverse.github.io/ggsegHO/reference/ho2_sub.md).
  HOA-2 divides the cerebellum into grey and white matter only, which is
  a tissue segmentation like the rest of the subcortical volume rather
  than a cerebellar parcellation in the sense of SUIT or Buckner.
  [`ho2_sub()`](https://ggsegverse.github.io/ggsegHO/reference/ho2_sub.md)
  therefore carries 23 structures across 4 views, including a sagittal
  cut that shows the cerebellum along its length. For a parcellated
  cerebellum, use `ggsegCerebellum`.

  The cerebellar structures previously drew as a single undifferentiated
  mass and carried doubled-up labels (`left_Cerebellar_Cortex_Left`);
  they are now named once, from the published HOA-2 lookup table.

- The atlas keeps the colours the HOA-2 authors distribute, in which a
  structure and its contralateral twin share a colour.

- **The sagittal view now shows one hemisphere.** It previously spanned
  the whole head, so both hemispheres flattened onto the same panel and
  every left structure was drawn underneath its right twin — the left
  caudate came out with 8% of it visible.

- **The grey cortex silhouette keeps its gyri.** It is now taken from a
  single slice per view rather than projected through the slab
  (ggseg.extra 1.9.9.9015), which stops every sulcus the slab passes
  through being unioned shut; it is no longer dilated, since a two-pixel
  dilation closes the sulci; and the sagittal slice is now the thinnest
  section of cortex in the slab rather than the densest, which was a
  tangential cut through the medial wall and came back as a solid blob
  (all ggseg.extra 1.9.9.9015).

  The build was also over-smoothing it: `atlas_smooth()` simplifies to
  `keep = 0.05` unless told otherwise and the build called it three
  times, so the silhouette came out on roughly 1% of its vertices and
  smoothed at full strength. It now uses the values the bundled `aseg`
  uses.

  Between them, the silhouette goes from 653 vertices to 19,553, and the
  atlas from 1.46 MB to 1.62 MB.

- Dilation of the structures now happens after the pipeline, through
  `ggseg.extra::atlas_dilate()`, rather than as a build setting.
  Retuning it no longer means rebuilding the atlas.

- **The panels are grouped by plane** - two axial, then the coronal,
  then the sagittal.
  [`atlas_view_gather()`](https://ggsegverse.github.io/ggseg.formats/reference/view_manipulation.html)
  now leaves the geometry rows in layout order (ggseg.formats
  0.0.4.9004), and
  [`ggseg::geom_brain()`](https://ggsegverse.github.io/ggseg/reference/ggbrain.html)
  follows them.

- **Structures are drawn in a symmetric order.**
  [`geom_brain()`](https://ggsegverse.github.io/ggseg/reference/ggbrain.html)
  paints rows in order, and the pipeline’s order put `Thalamus_Right`
  last and `Thalamus_Left` twelve rows earlier, so the right thalamus
  sat in front of the ventral diencephalon and the left one behind it. A
  structure and its contralateral twin are now adjacent, so they share a
  depth.

- The build scripts for every atlas are now in `data-raw/`. The HOA-2
  scripts had never been committed, so those atlases could not be
  reproduced from the repository.

## ggsegHO 2.0.2

- `hoSub` now renders on a **grey-brain anatomical context**. The
  Harvard-Oxford subcortical structures are registered into the
  fsaverage5 `aseg` and the surrounding
  cortex/white-matter/cerebellum/brainstem drawn as grey context, so the
  coloured structures sit inside a recognisable brain silhouette —
  matching the FreeSurfer subcortical atlases. Regenerating requires
  FreeSurfer 7.4.1. Also swaps the brittle `hoSub-2d` vdiffr snapshot
  for structural assertions.

## ggsegHO 2.0.1

- Atlas 2D geometry migrated to the sf-optional `brain_polygons` format
  (`ggseg.formats` 0.0.3). The atlases now render without `sf` and its
  GDAL/GEOS/PROJ system libraries, enabling wasm and air-gapped
  installs. Plots are unchanged.

## ggsegHO 2.0.0

### Breaking changes

- `hoCort` is now a `ggseg_atlas` object (from ggseg.formats) containing
  2D data. This is a 2D-only atlas (no 3D mesh data available).

- Use `ggplot() + ggseg::geom_brain(atlas = hoCort)` for 2D plots.

- `ggseg.formats` is now a hard dependency (in Depends).

- Package URLs updated from `LCBC-UiO` to `ggseg` GitHub organisation.

## ggsegHO 1.0.02

- updated atlases to work with ggseg \>= 1.6.0

## ggsegHO 1.0.01

- Added a `NEWS.md` file to track changes to the package.
