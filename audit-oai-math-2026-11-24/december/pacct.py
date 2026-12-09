"""pacct.py START_EPOCH PID [PID ...] : read Linux BSD process accounting (acct v3 records, linux/acct.h) from
/var/log/account/pacct* and print, for the given PIDs started at or after START_EPOCH - 5 s, how each process ended:
the exact exit status or the signal that killed it. Used by run_cmp.sh because nanoda_bin and lean4export run as
children of the comparator (inside landrun), so their exit status is not visible to our scripts otherwise.
Record layout (64 bytes): ac_flag, ac_version, ac_tty(u16), ac_exitcode, ac_uid, ac_gid, ac_pid, ac_ppid,
ac_btime (u32 each), ac_etime (float, in AHZ = 100 ticks/s), 8 x comp_t, ac_comm[16].
ac_exitcode holds the kernel's exit code of the thread-group leader: (status << 8) for exit(status), or the
signal number (| 0x80 if a core was dumped) for a death by signal."""
import glob, gzip, struct, sys, time

FMT = "<ccHIIIIIIf8H16s"
SZ = struct.calcsize(FMT)  # 64


def comp_t(v):
    return (v & 0x1FFF) << (3 * ((v >> 13) & 7))


def main():
    start = int(sys.argv[1]) - 5
    pids = {int(p) for p in sys.argv[2:] if p.isdigit()}
    files = sorted(glob.glob("/var/log/account/pacct*"))
    for f in files:
        data = gzip.open(f).read() if f.endswith(".gz") else open(f, "rb").read()
        for off in range(0, len(data) - SZ + 1, SZ):
            (flag, ver, tty, code, uid, gid, pid, ppid, btime, etime, ut, st, mem, io, rw, minflt, majflt, swaps,
             comm) = struct.unpack_from(FMT, data, off)
            if (ver[0] & 0x7F) != 3 or pid not in pids or btime < start:
                continue
            name = comm.split(b"\0", 1)[0].decode(errors="replace")
            if code & 0x7F:
                status = "killed by signal %d%s" % (code & 0x7F, " (core dumped)" if code & 0x80 else "")
            else:
                status = "exit %d" % ((code >> 8) & 0xFF)
            print("%s pid=%d ppid=%d started=%s elapsed_s=%.1f status=[%s] raw_exitcode=%d vsize_at_exit_kb=%d" % (
                name, pid, ppid, time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime(btime)), etime / 100.0, status,
                code, comp_t(mem)))


if __name__ == "__main__":
    main()
