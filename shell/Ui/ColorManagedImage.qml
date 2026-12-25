import QtQuick

// Convert embedded ICC profiles during decode for file-backed photos and raster images.
// Startup and shutdown covers use plain Image to match the console and Plymouth.
Image {
  colorSpace.namedColorSpace: ColorSpace.SRgb
}
