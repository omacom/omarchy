# AMD's counterparts of nvidia-smi: rocminfo, amd-smi, and rocm-smi-lib, which btop's GPU panel reads AMD cards through.
# Install the HIP runtime with apps that use it, like Ollama and Blender.
if omarchy-hw-x86 && omarchy-hw-pci --class 03 '1002:*'; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add rocminfo amdsmi rocm-smi-lib
fi
