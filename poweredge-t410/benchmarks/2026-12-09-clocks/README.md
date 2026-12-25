# X5650 clock speeds and model-drive reads

One SHA-256 worker pinned to logical CPU 0 reached 3.052 GHz. With 24 MiniCPM5 prompt-processing workers, both sockets typically ran at 2.660 GHz. The hottest core hit 67 °C. The Linux thermal-throttle counters stayed flat.

| MiniCPM5 PP128 | Median busy | Median clock | Samples |
| --- | ---: | ---: | ---: |
| Socket 0 | 96.6% | 2.660 GHz | 33 |
| Socket 1 | 96.3% | 2.660 GHz | 34 |

I sampled Linux once a second on the live T410. For the table I kept samples where the socket was at least 90% busy. Busy comes from per-CPU tick deltas in `/proc/stat`, excluding idle and I/O wait. Clock is the median of Linux's `/proc/cpuinfo` MHz readings across the socket's 12 logical CPUs, then the median across retained samples. The probe columns separately track logical CPU 0 or 1. CPU 0 belongs to socket 1 on this machine. These samples do not identify the active BIOS power profile or an electrical power limit. [Clock trace](clocks.csv) · [llama-bench JSON](pp128.json)

The workload order was five seconds of baseline, seven seconds of repeated SHA-256 on a 64 KiB buffer pinned to CPU 0, then `taskset -c 0-23 llama-bench -m MODEL -ngl 0 -t 24 -p 128 -n 0 -r 2 -o json`. Same MiniCPM5 Q4_K_M and llama.cpp b12847 SSE4.2 build as the [model comparison](../2026-12-08-moe/).

## Existing storage

Three 512 MiB sequential reads from the MiniCPM5 file on the current PERC-backed storage returned 236, 245 and 215 MB/s, in offset order. Direct I/O bypassed the Linux file cache. Controller caching and the live server workload could still affect the results. These are sequential reads, not SSD measurements or chat timings. [Read samples](reads.csv)

```bash
for offset in 0 768 1536; do
  dd if=MiniCPM5-15B-A2.5B-Q4_K_M.gguf of=/dev/null bs=4M skip="$offset" count=128 iflag=direct
done
```
