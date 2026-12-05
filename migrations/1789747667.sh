echo "Install rtkit so PipeWire gets realtime priority"

# PipeWire requests realtime scheduling via RealtimeKit at startup, but rtkit
# is not a dependency of Arch's pipewire packages and the rlimits fallback is
# not configured either (see https://github.com/omacom/omarchy/issues/9390).
# Without it, audio threads run at SCHED_OTHER nice 0 and produce xruns under
# sustained load.
#
# Processes started while rtkit was missing can carry a hard RLIMIT_RTTIME of
# 0, which the kernel enforces with SIGKILL once rtkit makes a thread
# realtime, so omarchy-realtime-repair raises those limits around the install.
# An unfinished repair is a deferral, not a failure: omarchy-realtime-repair
# exits non-zero when anything is left it could not repair or inspect, and this
# turns that into EX_TEMPFAIL (75) so omarchy-migrate keeps this migration
# pending and lets the update continue; the next update retries it.
omarchy-realtime-repair || exit 75
