class ComputerError(Exception):
  """A failure the caller can read: the message says what went wrong, `code` is the exit status."""

  code = 1

  def __init__(self, message: str, **details):
    super().__init__(message)
    self.details = details


class Usage(ComputerError):
  code = 2


class NotFound(ComputerError):
  """Nothing matched, or more than one thing did: `details["candidates"]` lists them."""

  code = 3
