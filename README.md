# RX100 VII Microscope Afocal Adapter - OpenSCAD

This is a simple parametric OpenSCAD adapter for using a Sony RX100 VII on a microscope in **afocal mode**.

It assumes:

- the RX100 VII has a 52 mm filter adapter ring, such as JJC, Kiwifotos, or Lensmate;
- the microscope is used through an eyepiece, not through a true C-mount optical projection path;
- the adapter is a mechanical centering sleeve, not an optical element.

## Main parameters

Edit these at the top of `rx100_microscope_afocal_adapter.scad`:

```scad
eyepiece_outer_diameter = 23.2;
camera_ring_outer_diameter = 52.0;
afocal_gap = 16;
```

Common eyepiece outer diameters:

- 23.2 mm: common biological microscope eyepiece barrel
- 30.0 mm / 30.5 mm: common stereo or widefield eyepieces

## First print recommendation

Use this conservative starting point:

```scad
eyepiece_outer_diameter = 23.2;
eyepiece_clearance = 0.6;
afocal_gap = 16;
```

Print in PLA+ or PETG.

## Hardware

Optional but recommended:

- 3 × M3 nylon-tipped grub screws, or normal M3 screws with felt/rubber pad
- thin felt tape inside the eyepiece collar
- black matte paint or flocking inside if reflections are visible

## How to tune

1. Focus visually through the microscope.
2. Mount the RX100 with the adapter.
3. Start with RX100 zoom around 35-50 mm equivalent.
4. Adjust centering.
5. If vignettage is strong, change `afocal_gap` and reprint or insert temporary spacers.

## Notes

This does not create a real 52 mm photographic thread. It creates a smooth sleeve around the RX100 filter adapter ring. This is intentional: printable fine threads are unreliable unless carefully tuned for a specific printer.

For a stronger version, enable:

```scad
use_camera_set_screws = true;
```

## Export STL

In OpenSCAD:

1. Open the `.scad` file.
2. Press F6 to render.
3. File > Export > Export as STL.

