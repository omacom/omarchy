//go:build linux

package main

import (
	"os"
	"syscall"
)

// ficlone is Linux's FICLONE ioctl (_IOW(0x94, 9, int)) for copy-on-write reflinks.
const ficlone = 0x40049409

func cloneFile(dst, src *os.File) error {
	dstConn, err := dst.SyscallConn()
	if err != nil {
		return err
	}
	srcConn, err := src.SyscallConn()
	if err != nil {
		return err
	}
	var ioctlErr error
	if err := dstConn.Control(func(dstFd uintptr) {
		if err := srcConn.Control(func(srcFd uintptr) {
			for {
				_, _, errno := syscall.Syscall(syscall.SYS_IOCTL, dstFd, ficlone, srcFd)
				if errno == syscall.EINTR {
					continue
				}
				if errno != 0 {
					ioctlErr = errno
				}
				return
			}
		}); err != nil {
			ioctlErr = err
		}
	}); err != nil {
		return err
	}
	return ioctlErr
}
