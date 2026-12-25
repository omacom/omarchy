# Storage speed on the T410

I’d store Qwen4’s GGUF files on the Plex volume (`/dev/sdb1`, mounted at `/srv/plex-media`) and keep llama-server running. With a cold model file cache, I got the first text in **108 seconds on Plex** versus **202 seconds on the system volume**, averaged over two launches each. Moving the weights to Plex saved about 94 seconds at startup.

## Qwen4 on each volume

| Run | Weights | Server ready | Launch to first text | Repeated short prompt to first text | New 64-token reply, end | Repeated 64-token reply, end |
| ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | System | 69.4 s | 204.6 s | 6.0 s | 173.1 s | 23.4 s |
| 2 | Plex | 44.0 s | 108.5 s | 5.1 s | 62.5 s | 26.6 s |
| 3 | Plex | 45.0 s | 108.5 s | 5.2 s | 64.6 s | 26.0 s |
| 4 | System | 70.6 s | 200.3 s | 4.6 s | 164.2 s | 23.9 s |

Even after the short arithmetic question, asking for a different reply still touched more of the model. That first 64-token reply averaged 64 seconds on Plex and 169 seconds on the system volume. Repeating it took 26.3 and 23.7 seconds respectively. The server’s Linux I/O counter showed **zero storage bytes read** on every exact repeat, with prompt caching disabled. Once those weights were in RAM, storage speed gave me no advantage on that reply.

Same Qwen4-35B-A3B Q4_K_M shards, same b12977 executable on the system volume, 24 threads, 4,096-token context, thinking off. The Plex copy was temporary and matched all three published SHA-256 hashes. I evicted the model files from the Linux page cache before each launch and verified zero resident bytes. The controller kept its normal cache policy. The short prompt asked for 17 times 19. Every run answered 323. The longer prompt asked the model to count, capped at 64 tokens. This measures these file placements on a live T410. [Raw replies, I/O counters and timings](placement.jsonl) · [Placement test](placement.py)

## RAID volume benchmarks

The Plex volume read a new 2 GiB file at 350 MiB/s. The system volume read at 279 MiB/s and wrote it over 12 times faster than Plex. These are volume-level results on my PERC 6/i. Linux sees two virtual disks and the health collector sees six physical drives.

| fio workload, median of three | System and models (/dev/sda) | Plex (/dev/sdb) |
| --- | ---: | ---: |
| Sequential read, 1 MiB blocks | 278.6 MiB/s | 349.7 MiB/s |
| Sequential write, 1 MiB blocks | 272.8 MiB/s | 22.0 MiB/s |
| Random read, 4 KiB | 159.7 IOPS | 191.5 IOPS |
| Random write, 4 KiB, fdatasync per write | 397.1 IOPS | 22.0 IOPS |

The system directory is on LUKS/Btrfs. Plex is on the NTFS3 mount at `/srv/plex-media`, 92% full at the start. Each test used one worker at queue depth one. I alternated which volume went first between rounds. Each round used a fresh 2 GiB scratch file on each filesystem. Only the Btrfs scratch directory had copy-on-write disabled. fio requested direct I/O, refilled the write buffers, and flushed at the end of each write job. Each random job issued 1,024 operations across the file. Device counters include other I/O on the live server. Controller caching, free space, filesystem and allocation all affect these figures. [All 24 samples and device counters](fio.csv)

## Reproduce the storage test

I built [fio 3.38](https://github.com/axboe/fio/releases/tag/fio-3.38) with `./configure --disable-libnfs && make -j24 fio`. The source archive SHA-256 was `73b3ca18a66fb88a90dae73b9994fdd18d35161d914ffe2089380760af5533cf`. Run the script with directories on the two mounted volumes and a new output file. The script cleans up its temporary directories when it finishes.

```bash
python3 bench.py /path/to/fio /path/on/system-volume /srv/plex-media fio-results.csv
```

## Reproduce the placement test

Run from this report directory with the [Qwen4 model and runner layout](../2026-12-09-qwen4/#repeat-the-run). Allow about 33 GB for the temporary model copy on the second volume. The output directory must be new.

```bash
python3 placement.py /path/to/qwen4-on-system /srv/plex-media /tmp/new-placement-results
```
