"""See and operate the Omarchy desktop. Every position is in desktop coordinates, the logical
pixels Hyprland lays windows out in, so any point it reports can be handed straight to `click`."""

from .errors import ComputerError, NotFound, Usage

__all__ = ["ComputerError", "NotFound", "Usage"]
