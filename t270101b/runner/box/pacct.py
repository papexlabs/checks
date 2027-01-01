"""pacct.py START_EPOCH [--end END_EPOCH] (--uid UID [--tree PID,PID,...] | PID [PID ...]) : read Linux BSD process
accounting (acct v3 records, linux/acct.h) from /var/log/account/pacct* and print how each matching process ended:
the exact exit status or the signal that killed it.
  - PID mode (one process): a record matches if it has one of the PIDs and started at or after START_EPOCH - 5 s.
  - --uid mode (every process of one step; job.py runs each step as the job's throwaway user, one step at a time):
    a record matches if it belongs to that user and started at or after START_EPOCH (whole seconds; no slack), and
    at or before END_EPOCH. A record that started in the very second START_EPOCH is kept only if it is in the process
    tree of the --tree PIDs (the step's processes the sampler saw), because the previous step of the same job may
    have started its last process in that same second. (Version 1 used a 5 s slack here, so a step's list could
    include the previous step's short processes.)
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
    a = sys.argv[1:]
    start0 = int(a.pop(0))
    end, uid, pids, tree = None, None, set(), set()
    while a:
        x = a.pop(0)
        if x == "--end":
            end = int(a.pop(0))
        elif x == "--uid":
            uid = int(a.pop(0))
        elif x == "--tree":
            tree = {int(p) for p in a.pop(0).split(",") if p.strip().isdigit()}
        elif x.isdigit():
            pids.add(int(x))
    start = start0 if uid is not None else start0 - 5
    recs = []
    for f in sorted(glob.glob("/var/log/account/pacct*")):
        data = gzip.open(f).read() if f.endswith(".gz") else open(f, "rb").read()
        for off in range(0, len(data) - SZ + 1, SZ):
            (flag, ver, tty, code, puid, gid, pid, ppid, btime, etime, ut, st, mem, io, rw, minflt, majflt, swaps,
             comm) = struct.unpack_from(FMT, data, off)
            if (ver[0] & 0x7F) != 3 or btime < start or (end is not None and btime > end):
                continue
            if uid is not None:
                if puid != uid:
                    continue
            elif pid not in pids:
                continue
            recs.append((pid, ppid, btime, etime, code, mem, comm))
    if uid is not None:
        s = set(tree)
        changed = True
        while changed:
            changed = False
            for r in recs:
                if r[1] in s and r[0] not in s:
                    s.add(r[0])
                    changed = True
        recs = [r for r in recs if r[2] > start0 or r[0] in s]
    for pid, ppid, btime, etime, code, mem, comm in recs:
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
