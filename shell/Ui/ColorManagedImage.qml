import QtQuick

// An Image that honors the color profile embedded in its file. A plain Image
// ignores it and hands the stored values to the screen as if they were sRGB,
// so a wallpaper saved in Adobe RGB or Display P3 comes out washed out next to
// the same file on macOS or in a browser.
//
// Qt converts a tagged image to sRGB once, while decoding, on the loader
// thread when asynchronous. An untagged or sRGB image is not touched, and
// nothing is done per frame. Qt has no global switch for this, so use this in
// place of a bare Image for anything that shows a file or a picture from an
// app. The startup and shutdown covers keep a plain Image on purpose: they
// must match, pixel for pixel, frames that Plymouth and the console draw
// without color management.
Image {
  colorSpace.namedColorSpace: ColorSpace.SRgb
}
