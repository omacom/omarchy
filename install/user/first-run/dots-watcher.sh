#!/bin/bash

# Start the watcher that saves dots edits as they happen. Installing enabled
# dots inside the chroot, where no user manager runs to start it. The watcher
# is optional, so a mise that cannot start it never fails first run.

omarchy-dots-watcher || true
