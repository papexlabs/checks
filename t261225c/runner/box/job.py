#!/usr/bin/env python3
"""job.py PLAN.json : run ONE claim (or one control set) of Papex checks on a worker box, and write its record.

Version tr7 (17 December 2026). Lineage: v1 ran batch 1 (2 December 2026); v2 / v2.1 ran batch 1b (3 December 2026,
published with it as batch1b/runner/box/job.py; SHA-256 97116a4f... as written on the machines); tr1 to tr4 are the
versions for the automatic rounds that started on 4 December 2026. Every record names the job.py that wrote it:
result["runner"]["job_py_sha256"] and ["job_py_version"]. The version that ran a round is published with that round,
unchanged.

What tr7 adds to tr6 (stage 3; nothing changes for a plan without these fields):
  - the Comparator recipe (class A) takes a hand plan's build env (LEAN_NUM_THREADS) and stack limit for the README's
    `lake build` before Comparator and for passes 1 and 2, and runs prepare steps placed after the cache step.
  - plan["project_after_prepare"] (class B, a person's hand plan): the Lean project exists only after the repository's
    own script, a prepare step with when "before_project" run from the checkout's root before the project folder is
    read. Then every file of the project folder (outside .lake) is recorded with SHA-256, its Lean files are scanned
    (sorry, admit, axiom, native_decide, ofReduceBool, implemented_by, extern, unsafe, decide +kernel, skipKernelTC),
    the files the plan read for the theorem are compared with their project copies, and the statement is printed with
    full names, with the module and .olean of every constant its type uses (PapexStatementN.lean). publish.py holds
    the row unless all of that is in the record, clean and matching.
  - plan["wrapper_project"] (class B, a person's hand plan): loose Lean files with no project in the repository. The
    runner writes lean-toolchain and lakefile.toml (one lean_lib with the plan's roots, Mathlib at the plan's full SHA)
    into the files' folder from the plan's checked fields, runs `lake update`, and stops the job (runner failure) if
    Lake changed either file or resolved another Mathlib. The author's files are hashed before and after the build;
    the row says Papex wrote the project file around them (rows.py WRAP_DETAIL; publish.py checks it).
What tr8 adds to tr7 (22 Dec 2026; nothing changes for a plan without this field):
  - plan["panic_continues"] (class B, a person's hand plan): this runner starts every step with LEAN_ABORT_ON_PANIC=1, so a
    PANIC line ends Lean with signal 6. Lean's own default prints the line and goes on, and `lake build` leaves that
    default alone (round t261221h, a27fbbfc: a simp PANIC, lean4 issue 14930, stopped a build that the author's own command
    would finish). With the field the two build steps, and no other step, run without the variable; the PANIC lines are
    counted (build_panics) and the row says them (rows.py PANIC_DETAIL; publish.py checks it). The export, the kernels and
    `#print axioms` keep the variable.
What tr6 adds to tr5 (same day, before any round ran tr5; nothing changes for a plan without these fields):
  - a prepare step's "when": "before_cache" (the default) or "after_cache" (eb956312: its script runs `lake exe cache
    get` itself, so it comes after the cache step); recorded with the step.
  - a script step (bash / python3) may write only in the checkout, ~/.cache, ~/.elan and ~/tmp (ReadWritePaths), never
    elsewhere in the job user's home; whether lake-manifest.json changed is recorded (lake_manifest_changed).
  - plan["build_env"] from a hand plan (trigger/hand/) (LEAN_NUM_THREADS only): the build, the module build, the repository's
    commands and `#print axioms` run with it (recorded as build_env).
  - plan["stack_mb"] from a hand plan (trigger/hand/): LimitSTACK for the prepare scripts, the build, the module build, the
    repository's commands and `#print axioms` (recorded as stack_limit).
What tr5 adds to tr4 (nothing changes for a plan without these fields):
  - plan["prepare"] in the build-axioms recipe too (after the toolchain, before the cache step), and, from a person's
    hand plan only (plan["hand_plan"] without auto), the repository's own script at the pinned commit as a step:
    ["bash", "<path>.sh", plain args] or ["python3", "<path>.py", plain args], from the project folder or the
    checkout's root; the file must be a regular file inside the checkout (no link) and its SHA-256 is recorded
    (prepare[].script); env LEAN_NUM_THREADS (digits) only. Like every repository step it runs as the job user with
    its own time limit. A step that cannot run or does not finish stops the job (runner_stop, prepare_failure): the
    runner's failure, no row, never the claim's outcome.
  - plan["cache_get"] false (already read since v1) is what a hand plan sets when the repository builds its
    dependencies itself.
What tr4 adds to tr3 (for group plans: several claims of one repository in one checkout; nothing changes for a plan
without these fields):
  - plan["prepare"]: steps the repository's own instructions run before the cache step (openai/math's Comparator README:
    `lake update`, whose post-update hook applies the repository's compatibility patches to its dependencies). Each runs
    as the job user in the project directory, with its own limit (limit_s), after the clone and before `lake exe cache
    get`; the record keeps its command, exit code, time, log and the SHA-256 of the files named in its "record" list
    before and after (lake-manifest.json: a changed manifest is listed as a deviation). Only `lake` commands are
    accepted. A prepare step that fails or hits its limit ends the job before Comparator (runner_stop): no row.
  - plan["config_limits"] {config: {build, kernel1, kernel2, kernel3, direct, export}}: step limits per config, used
    for that config's pass 1, pass 2, nanoda run directly and pass 3, and recorded with each pass (limits_s). A config
    at its limit ends as no_answer (limit), never as a rejection; the next config starts with its own limits.
  - plan["group"] {claim: {id, problem, title, url, configs}} is copied into the record (result["group"]): which
    claim each config was run for. The configs run one after another in one checkout (the deviation that says so is
    tr3's), cheapest first; the Mac splits the record per claim for the rows.

What tr3 changes from tr2 (comments, this header and the words for what a checker printed; nothing else):
  - nanoda's failed definitional-equality assertion (assert_def_eq in its type checker, src/tc.rs; it names no
    declaration) is recorded as "refused: def_eq assertion", no longer as "refused: type error". Like a type error it
    makes a rejection with a message (kernel_message).
  - The rule for what a checker printed on a failing proof, in one line: a failure printed from the checker's own
    type-check code is a refusal (refused: type error, refused: def_eq assertion); any other failure counts as a crash,
    never as a refusal: a panic outside the type check (nanoda's "declaration not found" in infer_const), lean4lean's
    PANIC in Lean's environment-extension code (Lake runs the checkers with LEAN_ABORT_ON_PANIC=1, so it ends with
    signal 6), a signal. "refused: no message" (a refusal line or exit status with no type-check message; Lean's
    checkers under --silent) is not a refusal under the rule: for Lean's own checkers the runner runs the same binary
    once more on the same export without --silent, and that separate run's words are recorded and marked as its own
    (printed.via).
What tr2 changed from tr1 (after the independent read of tr1's first round):
  - C2 / C3 (`lake check --from-export --paranoid`) run to their own end: `lake check` prints the axioms referred to by
    any constant in the export only after its kernels (Lake Check.lean checkProject: runKernels, then
    checkUsedAxioms; Axioms.lean usedAxioms). The printed list is recorded (axiom_list). If the step limit ends the run
    after every kernel line, the kernel answers stay and the record says no axiom list was printed (and lists that
    stop as a runner deviation).
  - C2 / C3 records say statement_match / axiom_check "not_applicable", with the reason: `lake check` compares no
    statement and does not read the config's permitted axioms. (tr1 copied Comparator's inference into them.)
  - The inference "statement match pass / axiom check pass" names its source per mode, with the tag or commit it was
    read at and the line numbers located in that copy (inference_source): Lake's src/lake/Lake/CLI/Check.lean for
    `lake comparator`, Comparator's Main.lean for a standalone Comparator.
  - result["deviations"] lists the runner's own deviations too: no separate `lake build` before `lake comparator`,
    pass 2 stopped on purpose after nanoda's verdict, and a C2 / C3 run ended by the step limit (the batch summary
    script used to add the first two to the summary only).
  - Every checker of a C step records what it printed (printed: its class in the words above, its message and exit
    status), its other printed lines (notes) and the declaration count it printed, without interpretation.
  - When leanchecker-paranoid does not accept (`--silent`), it runs once more without `--silent`, like Lean's default.
What tr1 added (from 4 December 2026, new runs also replay with the current checkers; earlier records stay as they are):
  - PASS 3, "current checkers", after the recipe's own passes, when the plan carries `current_checkers` (the pins of
    the current Lean release, its bundled checkers and nanoda): the project's OWN exporter (the toolchain's leanexport,
    or the lean4export tag built for that toolchain) exports the challenge and the solution (class A, per config, with
    the same targets the project's Comparator exports) or the listed theorems (class B, per module). Then, on those
    exports:
      C1  the current toolchain's `lake comparator --challenge-from-export --solution-from-export` (class A: its own
          statement match and axiom check, then the current Lean kernel) or `lake check --from-export` (class B), plus,
          for class B, nanoda (the pinned current commit) run directly on the export;
      C2  `lake check --from-export SOLUTION --paranoid` of the current toolchain (leanchecker-paranoid, lean4lean,
          nanoda, con-leche, con-ron as it bundles them, then Lean's default kernel, which C1 already counted, then
          the axiom list); a replay of the solution export only, with no statement match;
      C3  for a project whose own toolchain has `--paranoid` (v4.35.0-rc2 or later) and is not the current one: C2 with
          the project's toolchain.
    When a C step's Lean kernel does not accept without a kernel message (`--silent`), leanchecker runs once more on
    the same export without `--silent`, directly, so a rejection carries the kernel's own words.
    Pass 1 hands only the solution export to a kernel process, so only that export is captured and compared with pass
    3's (same_bytes_as_pass1_capture); the challenge export is read inside Lake and has no pass-1 copy.
  - A kernel of a toolchain other than the project's that does not accept the project's export is recorded as
    no_answer with its message, never as a rejection (an export from another toolchain can fail for version reasons),
    and is flagged `needs_look`. The project's own toolchain and nanoda keep the batch-1b rule (a rejection with a
    message is a rejection).
  - Every kernel's version is recorded: toolchain and `lean --version`, the bundled checkers' pins (from the plan) and
    each binary's SHA-256 (from the exec log), nanoda's commit and SHA-256.
  - New step limits: export (each export) and kernel3 (each C step's kernel phase).
  - Nothing else changes: passes 1 and 2, the vocabulary, the classification rules and the result fields of v2.1.
What v2 / v2.1 changed from v1 (for batch 1b, after the second read of batch 1):
  - lake-comparator follows the repository's own order when the plan gives one (plan["build_before_comparator"]:
    the README's `lake build` after the cache step and before `lake comparator`). A README `lake build` the runner
    does not run is recorded in deviations. (Batch 1 ran no `lake build`; one claim then failed in the sandbox.)
  - Saved exports are readable, not writable, by the job's user: /srv/chk1/exports 711, the job's folder
    root:<job group> 750, files root:<job group> 640. Their SHA-256 and readability are checked again before pass 2
    uses them. (Batch 1 saved them root-only, so pass 2 from export could not read them.)
  - A pass the runner stops records stopped_by_runner = true and exit_code = null. A pass that ends on its own is never
    marked stopped: the stop counts only if the process ended after the runner's signal was sent. (Batch 1 marked
    13 natural endings as stopped and recorded exit code 0 for 7 real stops.)
  - Every step records the binary of each kernel-like process (path and SHA-256 of /proc/PID/exe, polled every
    0.1 s). Every pass that can run nanoda records which nanoda the runner set and whether the one seen matches.
  - When the repository pins no Comparator and the runner's pick cannot parse the shipped config because a key is
    missing, pass 1 runs again with the minimal key added (enable_nanoda: false), recorded as a runner deviation.
  - The kernel phase of a step starts at a "Running ... kernel" line, at the first kernel process, or when both
    exports have finished (old Comparators print buffered and run Lean's kernel inside their own process).
  - plan["pass2"] = "same-checkout": pass 2 runs in pass 1's checkout (no second full build; a deviation).
  - plan["pass2_stop_after_nanoda_exit"]: a standalone pass 2 stops 5 s after nanoda exits 0 (read from process
    accounting), because Comparator's own lines stay in its buffer until it exits.
  - job.py's SHA-256 is in every result, controls included. The process list comes from process accounting by
    the job user's uid, so short processes the sampler missed are listed too.
  - v2.1 (same day, before any claim ran): an exec log from fanotify (FAN_OPEN_EXEC on the box's filesystems) gives
    the exact path and SHA-256 of every kernel-like file a step executes, even for processes that end in
    milliseconds (the 0.1 s poll misses those; v2's first control runs showed it). Process accounting's window for
    a step no longer reaches 5 s back into the previous step (pacct.py --tree).

Runs as root inside its own transient systemd unit (started by the controller over SSH). Every step that
touches the claimed repository runs as a throwaway unprivileged user created for this job only (no sudo, home
700, uid 20000-29999, blocked by iptables from the instance metadata service and the VPC), in its own transient
systemd unit (PrivateTmp, ProtectSystem=strict, NoNewPrivileges, MemoryMax, TasksMax, a time limit). The runner
and the results are owned by root: /srv/chk1/out/<CID>.a<N>/ is root 700. At the end the user, its processes
and its files are removed.

Recipes (chosen per claim when the plan is written):
  lake-comparator        toolchain >= v4.35: `lake comparator --config CFG` (Lean's own, bwrap sandbox)
  standalone-comparator  older toolchains: leanprover/comparator + lean4export + landrun (+ nanoda), run as
                         `lake env COMPARATOR CFG` under systemd-run with RestrictAddressFamilies=~AF_UNIX
  build-axioms           `lake exe cache get` (if Mathlib), `lake build`, then `#print axioms` of the theorems
  not-run                write the reason only
Class A: pass 1 = the config as shipped; pass 2 = nanoda on (ammkrn/nanoda_lib 7aa17cf6), Comparator stopped
5 s after nanoda's verdict; if nanoda overflowed a worker-thread stack, nanoda once more directly on the same
export with stack_size_bytes = 1 GiB (labelled `direct`).
Output vocabulary is fixed (see VOCAB); a crash, a time limit or a kill is never a rejection."""
import ctypes, hashlib, json, os, pwd, re, shutil, struct, subprocess, sys, threading, time

JOB_PY_VERSION = "tr8 2026-12-22 (tr7 + a class-B hand plan may let the build go on after a Lean PANIC, as Lean does by default)"
CHK = "/opt/chk1"
BIN = CHK + "/bin"
OUTROOT = os.environ.get("CHK1_TEST_ROOT", "/srv/chk1") + "/out"
EXPROOT = os.environ.get("CHK1_TEST_ROOT", "/srv/chk1") + "/exports"
ELAN_ROOT = "/opt/elan"
NANODA_NEW = BIN + "/nanoda_bin-7aa17cf6"
NANODA_NEW_ID = {"repo": "https://github.com/ammkrn/nanoda_lib.git", "commit": "7aa17cf6d5aca6a298db935f5a317076db2d1e25"}
LANDRUN = BIN + "/landrun-811cfff"
STD_AXIOMS = {"propext", "Quot.sound", "Classical.choice"}
LOG_CAP = 200 * 1024 * 1024
VOCAB = {"build": ["built", "build_failed", "no_answer", "not_run"],
         "kernel": ["accepts", "rejects", "no_answer", "not_run"],
         "check": ["pass", "fail", "not_reached", "not_run", "not shown in the log"]}
# processes whose binary is recorded (comm is at most 15 characters)
KERNEL_COMM = re.compile(r"^(nanoda|leanchecker|lean4lean|con-ron|con-leche|lean4export|leanexport|comparator)")
CAPTURE_COMM = re.compile(r"^(nanoda|leanchecker|lean4lean|con-ron|con-leche)")
EXPORT_COMM = ("lean4export", "leanexport")
# Comparator commits that run `nanoda_bin` from PATH (no COMPARATOR_NANODA): Main.lean `cmd := "nanoda_bin"`
CMP_NANODA_ON_PATH = ("7a0cae3", "71b52ec")
CFG_PARSE = re.compile(r"uncaught exception: Comparator\.Config\.(\w+): (\w+) expected")
MINIMAL_KEYS = {"enable_nanoda": False}

plan = json.load(open(sys.argv[1]))
CID = plan["claim_id"]
ATT = int(plan.get("attempt", 1))
OUT = os.path.join(OUTROOT, f"{CID}.a{ATT}")
os.makedirs(OUT + "/steps", exist_ok=True)
os.chmod(OUT, 0o700)
os.makedirs(EXPROOT, exist_ok=True)
os.chmod(EXPROOT, 0o711)
EXP = os.path.join(EXPROOT, f"{CID}.a{ATT}")
os.makedirs(EXP, exist_ok=True)
os.chmod(EXP, 0o700)          # root:<job group> 750 once the job user exists (make_user)
USER = "j" + re.sub(r"[^a-z0-9]", "", CID.lower())[:14] + "x" + hashlib.sha1(f"{CID}.a{ATT}".encode()).hexdigest()[:10]
HOME = "/home/" + USER
JOB_UID = None
JOB_GID = None
LIM = dict(clone=1800, cache=3600, build=6 * 3600, kernel1=16 * 3600, kernel2=8 * 3600, axioms=3600, direct=8 * 3600,
           export=3600, kernel3=4 * 3600)
LIM.update(plan.get("limits", {}))
MEM_MAX = plan.get("mem_max", "90%")
step_no = [0]
result = dict(schema="papex-chk1-result/v2", claim_id=CID, attempt=ATT, kind=plan.get("kind", "claim"),
              title=plan.get("title"), claim_url=plan.get("url"), statement_path=plan.get("statementPath"),
              cls=plan.get("cls"), recipe=plan.get("recipe"), repo=plan.get("repo"),
              commit_requested=plan.get("commit"), commit_source=plan.get("commit_source"), project_dir=plan.get("project_dir", "."),
              repo_instructions=plan.get("repo_instructions"), deviations=list(plan.get("deviations", [])),
              config_choice=plan.get("config_choice"), started_utc=None, finished_utc=None, steps=[], passes=[],
              build=dict(outcome="not_run"), axioms=None, notes=list(plan.get("notes", [])), limits_s=LIM,
              plan_sha256=hashlib.sha256(open(sys.argv[1], "rb").read()).hexdigest())
if plan.get("group"):
    result["group"] = plan["group"]
BASE_LIM = dict(LIM)
result["limits_s"] = BASE_LIM          # tr4: LIM changes per config of a group plan; the record keeps the plan's own
if plan.get("config_limits"):
    result["config_limits_s"] = plan["config_limits"]


def set_limits(cfg_rel):
    """tr4: the step limits for one config of a group plan (plan["config_limits"]); the plan's own limits otherwise"""
    LIM.clear()
    LIM.update(BASE_LIM)
    LIM.update(((plan.get("config_limits") or {}).get(cfg_rel)) or {})
    return dict(LIM)
_hash_cache = {}
_hash_lock = threading.Lock()


def now():
    return time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(1 << 22), b""):
            h.update(b)
    return h.hexdigest()


def hash_fd(fd, rec):
    """SHA-256 of an open file (a process's /proc/PID/exe), cached by device, inode, size and mtime"""
    try:
        st = os.fstat(fd)
        key = (st.st_dev, st.st_ino, st.st_size, st.st_mtime_ns)
        with _hash_lock:
            hit = _hash_cache.get(key)
        if hit is None:
            h = hashlib.sha256()
            os.lseek(fd, 0, 0)
            while True:
                b = os.read(fd, 1 << 22)
                if not b:
                    break
                h.update(b)
            hit = h.hexdigest()
            with _hash_lock:
                _hash_cache[key] = hit
        rec["sha256"] = hit
        rec["bytes"] = st.st_size
    except Exception as e:
        rec["error"] = f"hash failed: {str(e)[:120]}"
    finally:
        try:
            os.close(fd)
        except Exception:
            pass


def save():
    tmp = OUT + "/result.json.tmp"
    json.dump(result, open(tmp, "w"), indent=1, sort_keys=False)
    os.replace(tmp, OUT + "/result.json")


def progress(msg):
    with open(OUT + "/progress.log", "a") as f:
        f.write(f"{now()} {msg}\n")


def sh(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, **kw)


# ---------------------------------------------------------------- exec log (fanotify)
FAN_CLASS_NOTIF, FAN_CLOEXEC, FAN_OPEN_EXEC, FAN_Q_OVERFLOW = 0x0, 0x1, 0x1000, 0x4000
FAN_MARK_ADD, FAN_MARK_FILESYSTEM = 0x1, 0x100
FAN_EVENT = struct.Struct("=IBBHQii")   # struct fanotify_event_metadata: event_len, vers, reserved, metadata_len, mask, fd, pid


class ExecLog:
    """every exec of a kernel-like file (KERNEL_COMM names) on the box's filesystems, from fanotify FAN_OPEN_EXEC.
    The event carries an open descriptor of the executed file, so its path and SHA-256 are exact even when the
    process ends within milliseconds. Events come from the whole box (other jobs too): a step keeps only the pids
    that process accounting lists for its own user in its own time window."""

    def __init__(self, paths):
        self.events, self.error, self.overflow, self.fd = [], None, 0, None
        self.lock = threading.Lock()
        try:
            libc = ctypes.CDLL(None, use_errno=True)
            libc.fanotify_init.argtypes = [ctypes.c_uint, ctypes.c_uint]
            libc.fanotify_mark.argtypes = [ctypes.c_int, ctypes.c_uint, ctypes.c_uint64, ctypes.c_int, ctypes.c_char_p]
            fd = libc.fanotify_init(FAN_CLASS_NOTIF | FAN_CLOEXEC, os.O_RDONLY | getattr(os, "O_LARGEFILE", 0))
            if fd < 0:
                raise OSError(ctypes.get_errno(), "fanotify_init failed")
            self.marked = []
            for pth in paths:
                if os.path.exists(pth):
                    if libc.fanotify_mark(fd, FAN_MARK_ADD | FAN_MARK_FILESYSTEM, FAN_OPEN_EXEC, -100, pth.encode()) < 0:
                        raise OSError(ctypes.get_errno(), "fanotify_mark failed on " + pth)
                    self.marked.append(pth)
            self.fd = fd
            threading.Thread(target=self.reader, daemon=True).start()
        except Exception as e:
            self.error = str(e)[:200]

    def reader(self):
        while True:
            try:
                data = os.read(self.fd, 1 << 16)
            except InterruptedError:
                continue
            except Exception as e:
                self.error = "reader stopped: " + str(e)[:160]
                return
            off = 0
            while off + FAN_EVENT.size <= len(data):
                ev_len, _, _, _, mask, efd, pid = FAN_EVENT.unpack_from(data, off)
                off += ev_len or FAN_EVENT.size
                if mask & FAN_Q_OVERFLOW:
                    self.overflow += 1
                if efd < 0:
                    continue
                try:
                    path = os.readlink(f"/proc/self/fd/{efd}")
                except Exception:
                    path = "?"
                if KERNEL_COMM.match(os.path.basename(path)):
                    rec = dict(pid=pid, path=path, t=time.time())
                    hash_fd(efd, rec)          # closes efd
                    with self.lock:
                        self.events.append(rec)
                else:
                    os.close(efd)

    def for_step(self, pids, t0, t1):
        with self.lock:
            return [dict(pid=e["pid"], path=e["path"], sha256=e.get("sha256"), bytes=e.get("bytes"), t_s=round(e["t"] - t0, 1),
                         **({"error": e["error"]} if e.get("error") else {}))
                    for e in self.events if e["pid"] in pids and t0 - 1 <= e["t"] <= t1 + 2]

    def status(self):
        return dict(source="fanotify FAN_OPEN_EXEC, FAN_MARK_FILESYSTEM on " + ", ".join(getattr(self, "marked", []) or ["nothing"]),
                    working=self.fd is not None and self.error is None, error=self.error, queue_overflows=self.overflow)


EXECLOG = None


def pacct_status(pid, t0):
    """the exit status of one process from process accounting ("exit N" / "killed by signal N"), or None"""
    r = sh(["python3", "-I", CHK + "/pacct.py", str(int(t0)), str(pid)])
    m = re.search(r"status=\[([^\]]*)\]", r.stdout)
    return m.group(1) if m else None


# ---------------------------------------------------------------- the throwaway user
def make_user():
    global JOB_UID, JOB_GID
    sh(["pkill", "-KILL", "-u", USER])
    sh(["userdel", "-r", USER])
    r = sh(["useradd", "--create-home", "--home-dir", HOME, "--shell", "/bin/bash", "--user-group",
            "-K", "UID_MIN=20000", "-K", "UID_MAX=29999", "-K", "GID_MIN=20000", "-K", "GID_MAX=29999", USER])
    if r.returncode:
        raise SystemExit("useradd failed: " + r.stderr)
    os.chmod(HOME, 0o700)
    pw = pwd.getpwnam(USER)
    JOB_UID, JOB_GID = pw.pw_uid, pw.pw_gid
    os.chown(EXP, 0, JOB_GID)
    os.chmod(EXP, 0o750)
    for d in ("tmp", ".elan/bin", ".elan/toolchains", ".cache"):
        os.makedirs(os.path.join(HOME, d), exist_ok=True)
    sh(["chown", "-R", f"{USER}:{USER}", HOME])
    groups = sh(["id", USER]).stdout.strip()
    sudo = sh(["sudo", "-l", "-U", USER]).stdout
    result["isolation"] = dict(
        user=USER, uid=pw.pw_uid, id_output=groups,
        sudo=("none" if "not allowed" in sudo else sudo.strip()[:300]),
        home_mode="700", results_owner="root (dir mode 700, pulled by the controller with sudo rsync)",
        exports="/srv/chk1/exports 711 root; this job's export folder root:<job group> 750; saved exports root:<job group> 640 "
                "(the job user can read them, not change them)",
        unit_properties="PrivateTmp=yes ProtectSystem=strict ReadWritePaths=HOME NoNewPrivileges=yes "
                        "MemoryMax TasksMax=16384 RuntimeMaxSec OOMScoreAdjust=800",
        network="iptables: uid 20000-29999 may not reach 169.254.0.0/16 (instance metadata) or 172.31.0.0/16 (VPC)",
        box_credentials="the box has no IAM role, no AWS credentials and no SSH private key",
        one_job_per_user=True)


def drop_user():
    sh(["pkill", "-KILL", "-u", USER])
    time.sleep(2)
    sh(["pkill", "-KILL", "-u", USER])
    r = sh(["userdel", "-r", USER])
    shutil.rmtree(HOME, ignore_errors=True)
    shutil.rmtree(EXP, ignore_errors=True)
    result["cleanup"] = dict(userdel_rc=r.returncode, home_removed=not os.path.exists(HOME), exports_removed=not os.path.exists(EXP))


# ---------------------------------------------------------------- toolchains (installed by root, read-only to the job)
TC_RE = re.compile(r"^leanprover/lean4:(v\d+\.\d+\.\d+(-rc\d+)?|nightly-\d{4}-\d\d-\d\d)$")


def toolchain_dir(tc):
    return os.path.join(ELAN_ROOT, "toolchains", tc.replace("/", "--").replace(":", "---"))


def install_toolchain(tc):
    if not TC_RE.match(tc):
        raise SystemExit(f"toolchain string not accepted for a root install: {tc!r}")
    with open(CHK + "/elan.lock", "w") as lk:
        import fcntl
        fcntl.flock(lk, fcntl.LOCK_EX)
        if not os.path.isdir(toolchain_dir(tc)):
            r = sh([ELAN_ROOT + "/bin/elan", "toolchain", "install", tc], env=dict(os.environ, ELAN_HOME=ELAN_ROOT))
            progress(f"elan toolchain install {tc} rc={r.returncode} {r.stderr[-300:]}")
    d = toolchain_dir(tc)
    if not os.path.isdir(d):
        raise SystemExit(f"toolchain {tc} could not be installed")
    link = os.path.join(HOME, ".elan/toolchains", os.path.basename(d))
    if not os.path.exists(link):
        os.symlink(d, link)
    for b in os.listdir(ELAN_ROOT + "/bin"):
        dst = os.path.join(HOME, ".elan/bin", b)
        if not os.path.exists(dst):
            shutil.copy2(os.path.join(ELAN_ROOT, "bin", b), dst)
    sh(["chown", "-hR", f"{USER}:{USER}", HOME + "/.elan"])
    return d


def bundled_nanoda(tcbin):
    bn = os.path.join(tcbin, "nanoda_bin")
    return dict(binary=bn, sha256=sha256(bn)) if os.path.exists(bn) else "not present in this toolchain's bin/"


# ---------------------------------------------------------------- one step = one transient unit as the job user
class Step:
    def __init__(self, name, argv, cwd, limit_s, env=None, phase_limits=None, stop_on=None, stop_after_exit=None,
                 watch_kernels=False, extra_props=(), as_root=False, rw=None):
        step_no[0] += 1
        self.n = step_no[0]
        self.name = name
        self.unit = f"chk1-{CID}-a{ATT}-{self.n:02d}-{name}"[:200]
        self.argv, self.cwd, self.limit = argv, cwd, limit_s
        self.env = dict(env or {})
        self.phase_limits = phase_limits or {}
        self.stop_on = stop_on
        self.stop_after_exit = stop_after_exit
        self.watch_kernels = watch_kernels
        self.extra_props = list(extra_props)
        self.rw = list(rw) if rw else [HOME]       # tr6: a prepare script may write only in the checkout and the caches
        self.as_root = as_root
        self.log = f"{OUT}/steps/{self.n:02d}-{name}.log"
        self.phases = []
        self.hwm = {}
        self.seen_pids = {}
        self.comm_of = {}
        self.binaries = []
        self.exit_events = []
        self.export_exits = 0
        self.kernel_t = None
        self.kernel_t_why = None
        self.exports = []
        self.killed = None
        self.stop_kind = None
        self.stop_note = None
        self.stopped_by_runner = False
        self.kill_sent_t = None
        self.done = False
        self.threads = []
        self.lines = 0

    def base_env(self):
        tcbin = self.env.pop("_TCBIN", "")
        e = {"HOME": HOME, "USER": USER, "LOGNAME": USER, "TMPDIR": HOME + "/tmp", "ELAN_HOME": HOME + "/.elan",
             "PATH": ":".join(x for x in [tcbin, HOME + "/.elan/bin", "/usr/local/bin", "/usr/bin", "/bin"] if x),
             "LANG": "C.UTF-8", "GIT_TERMINAL_PROMPT": "0", "LEAN_ABORT_ON_PANIC": "1"}
        e.update(self.env)
        return {k: v for k, v in e.items() if v is not None}     # tr8: None takes a variable away (build_panic_env)

    def run(self):
        env = self.base_env()
        cmd = ["systemd-run", "--unit=" + self.unit, "--wait", "--pipe", "--collect", "--service-type=exec",
               "--working-directory=" + self.cwd, "-p", f"RuntimeMaxSec={int(self.limit)}", "-p", "TasksMax=16384",
               "-p", f"MemoryMax={MEM_MAX}", "-p", "OOMScoreAdjust=800", "-p", "KillMode=control-group"]
        if not self.as_root:
            cmd += ["--uid=" + USER, "--gid=" + USER, "-p", "PrivateTmp=yes", "-p", "ProtectSystem=strict",
                    "-p", "ReadWritePaths=" + " ".join(self.rw), "-p", "NoNewPrivileges=yes"]
        for p in self.extra_props:
            cmd += ["-p", p]
        for k, v in env.items():
            cmd += ["-E", f"{k}={v}"]
        argv = list(self.argv)
        if "/" not in argv[0]:
            # systemd-run looks executables up in its own search path, not in -E PATH: resolve with the job's PATH
            w = shutil.which(argv[0], path=env.get("PATH"))
            if w:
                argv[0] = w
        cmd += ["--"] + argv
        self.command = " ".join(self.argv)
        self.started = now()
        t0 = time.time()
        progress(f"step {self.n} {self.name}: {self.command[:300]}")
        with open(self.log, "wb") as lf:
            lf.write(f"# step {self.n} {self.name} started {self.started} as {'root' if self.as_root else USER} in {self.cwd}\n# command: {self.command}\n".encode())
            p = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL)
            self.t0 = t0
            stop = threading.Event()
            th = threading.Thread(target=self.sampler, args=(stop,), daemon=True)
            th.start()
            written = 0
            tail = []
            for raw in p.stdout:
                self.lines += 1
                if written < LOG_CAP:
                    lf.write(raw)
                    written += len(raw)
                    if written >= LOG_CAP:
                        lf.write(b"\n# [log capped at 200 MB by the runner; the rest of the output was discarded]\n")
                line = raw.decode("utf-8", "replace").rstrip("\n")
                tail = (tail + [line])[-40:]
                self.on_line(line)
            rc = p.wait()
            t_end = time.time()
            self.done = True
            stop.set()
            th.join(10)
        for t in self.threads:
            t.join(900)
        self.ended = now()
        self.seconds = round(t_end - t0, 1)
        summary = {}
        for l in tail:
            m = re.match(r"^(Finished with result|Main processes terminated with|Service runtime|CPU time consumed|Memory peak|Memory swap peak|IP traffic received|IP traffic sent|IO bytes read|IO bytes written): (.*)$", l)
            if m:
                summary[m.group(1)] = m.group(2)
        self.systemd = summary
        main = summary.get("Main processes terminated with", "")
        fin = summary.get("Finished with result", "")
        # stopped by the runner only if the process ended after the runner's signal was sent
        if self.killed is not None:
            if self.kill_sent_t is not None and t_end >= self.kill_sent_t - 0.5:
                self.stopped_by_runner = True
            else:
                self.stop_note = (f"the runner had set a stop ({self.killed}) but the process ended on its own before the "
                                  f"runner's signal was sent (systemd: {fin or '?'}; {main or '?'})")
                self.killed = None
                self.stop_kind = None
        elif fin == "timeout":
            self.killed = f"the unit's time limit RuntimeMaxSec={int(self.limit)} s was reached; systemd stopped it"
            self.stop_kind = "unit_time_limit"
            self.stopped_by_runner = True
        m = re.match(r"code=exited/status=(\d+)", main)
        if self.stopped_by_runner:
            self.rc = None
        elif m:
            self.rc = int(m.group(1))
        elif main.startswith("code=killed") or fin.startswith("oom"):
            self.rc = None
        else:
            self.rc = rc
        self.log_sha256 = sha256(self.log)
        plines, pcount = self.pacct()
        apids = {int(m.group(1)) for m in (re.search(r" pid=(\d+) ", l) for l in plines) if m} | set(self.seen_pids)
        self.execs = EXECLOG.for_step(apids, t0, t_end) if EXECLOG else []
        rec = dict(n=self.n, name=self.name, unit=self.unit, user="root" if self.as_root else USER, cwd=self.cwd,
                   command=self.command, env={k: v for k, v in env.items() if k not in ("HOME", "USER", "LOGNAME", "LANG")},
                   limit_s=self.limit, started_utc=self.started, ended_utc=self.ended, wall_s=self.seconds,
                   exit_code=self.rc, stopped_by_runner=self.stopped_by_runner, stop_kind=self.stop_kind,
                   killed_by_runner=self.killed, stop_note=self.stop_note, systemd=summary,
                   kernel_phase_start=(dict(t_s=round(self.kernel_t, 1), why=self.kernel_t_why) if self.kernel_t is not None else None),
                   phases=self.phases, binaries=self.binaries, execs=self.execs, exit_events=self.exit_events,
                   peak_rss_kb_per_process=sorted(({"comm": c, "pid": pid, "peak_rss_kb": v} for (pid, c), v in self.hwm.items()),
                                                  key=lambda x: -x["peak_rss_kb"])[:40],
                   process_exit_status=plines, process_count=pcount, log=os.path.relpath(self.log, OUT), log_sha256=self.log_sha256,
                   log_bytes=os.path.getsize(self.log), output_lines=self.lines)
        json.dump(rec, open(self.log[:-4] + ".json", "w"), indent=1)
        result["steps"].append({k: rec[k] for k in ("n", "name", "command", "wall_s", "exit_code", "stopped_by_runner", "killed_by_runner", "log", "log_sha256")})
        save()
        self.rec = rec
        return self

    # phase lines: the first time each pattern is seen, and every kernel start / verdict
    def on_line(self, line):
        el = round(time.time() - self.t0, 1)
        s = line.strip()
        keep = False
        if re.match(r"^(Running .+ kernel on solution|.+ kernel (accepts|rejects|rejected) the solution|Error while interacting with .+|Your solution is okay!|uncaught exception:|error:|Build completed successfully|Resolving dependencies|Building and exporting|Exporting|Uses (no )?axioms)", s):
            keep = True
        elif re.match(r"^Building \S+$", s) and not any(p["line"] == s for p in self.phases):
            keep = True
        if keep and len(self.phases) < 400:
            self.phases.append(dict(t_utc=now(), t_s=el, line=s[:400]))
        if self.stop_on and self.killed is None and re.search(self.stop_on, s):
            self.killed = f"stopped by the runner 5 s after the line {s[:200]!r} (the remaining kernels of this pass are not waited for)"
            self.stop_kind = "after_line"
            threading.Timer(5, self.kill, args=("SIGTERM",)).start()

    def kill(self, sig="SIGTERM"):
        if self.done:
            return
        if sig == "SIGTERM" and self.kill_sent_t is None:
            self.kill_sent_t = time.time()
        sh(["systemctl", "kill", "--kill-whom=all", "--signal=" + sig, self.unit + ".service"])
        if sig == "SIGTERM":
            threading.Timer(30, self.kill, args=("SIGKILL",)).start()

    def cgroup_pids(self):
        try:
            return [int(x) for x in open(f"/sys/fs/cgroup/system.slice/{self.unit}.service/cgroup.procs").read().split()]
        except Exception:
            return []

    def note_binary(self, pid, comm, el):
        rec = dict(comm=comm, pid=pid, t_s=round(el, 1))
        try:
            rec["exe"] = os.readlink(f"/proc/{pid}/exe")
            fd = os.open(f"/proc/{pid}/exe", os.O_RDONLY)
        except Exception as e:
            rec["error"] = f"exe not readable: {str(e)[:120]}"
            self.binaries.append(rec)
            return
        self.binaries.append(rec)
        t = threading.Thread(target=hash_fd, args=(fd, rec), daemon=True)
        t.start()
        self.threads.append(t)

    def on_exit(self, pid, el, alive):
        comm = self.comm_of.get(pid, "?")
        if comm in EXPORT_COMM:
            self.export_exits += 1
        if self.stop_after_exit and self.killed is None and re.match(self.stop_after_exit, comm):
            st = None
            for _ in range(10):
                st = pacct_status(pid, self.t0)
                if st:
                    break
                time.sleep(0.2)
            still = bool(self.cgroup_pids())
            self.exit_events.append(dict(comm=comm, pid=pid, t_s=round(el, 1), status=st, others_still_running=still))
            if st == "exit 0" and still:
                self.killed = (f"stopped by the runner 5 s after {comm} (pid {pid}) exited 0 (process accounting) while "
                               "Comparator was still running")
                self.stop_kind = "after_exit"
                threading.Timer(5, self.kill, args=("SIGTERM",)).start()

    def sampler(self, stop):
        tick = 0
        alive = set()
        while not stop.wait(0.1):
            tick += 1
            el = time.time() - self.t0
            pids = self.cgroup_pids()
            cur = set(pids)
            for pid in pids:
                try:
                    comm = open(f"/proc/{pid}/comm").read().strip()
                except Exception:
                    continue
                if self.comm_of.get(pid) != comm:
                    self.comm_of[pid] = comm
                    self.seen_pids.setdefault(pid, comm)
                    if KERNEL_COMM.match(comm):
                        self.note_binary(pid, comm, el)
                        if self.watch_kernels and CAPTURE_COMM.match(comm):
                            t = threading.Thread(target=self.capture_export, args=(pid, comm), daemon=True)
                            t.start()
                            self.threads.append(t)
            for pid in alive - cur:
                self.on_exit(pid, el, cur)
            alive = cur
            if tick % 20 == 0:
                for pid in pids:
                    try:
                        st = open(f"/proc/{pid}/status").read()
                    except Exception:
                        continue
                    comm = re.search(r"^Name:\s*(\S+)", st, re.M)
                    comm = comm.group(1) if comm else "?"
                    hw = re.search(r"^VmHWM:\s*(\d+)", st, re.M)
                    hw = int(hw.group(1)) if hw else 0
                    key = (pid, comm)
                    if hw > self.hwm.get(key, -1):
                        self.hwm[key] = hw
            if self.kernel_t is None:
                why = None
                if any(p["line"].startswith("Running ") for p in self.phases):
                    why = "a 'Running ... kernel on solution' line"
                elif any(CAPTURE_COMM.match(b["comm"]) for b in self.binaries):
                    why = "a kernel process started"
                elif self.export_exits >= 2 and not any(self.comm_of.get(x) in EXPORT_COMM for x in cur):
                    why = "both exports had finished"
                if why:
                    self.kernel_t, self.kernel_t_why = el, why
            lim_b = self.phase_limits.get("build")
            lim_k = self.phase_limits.get("kernel")
            if self.killed is None and lim_b and self.kernel_t is None and el > lim_b:
                self.killed = f"build/export phase time limit {lim_b} s reached (no kernel had started); SIGTERM by the runner"
                self.stop_kind = "time_limit"
                self.kill()
            if self.killed is None and lim_k and self.kernel_t is not None and el - self.kernel_t > lim_k:
                self.killed = f"kernel phase time limit {lim_k} s reached; SIGTERM by the runner"
                self.stop_kind = "time_limit"
                self.kill()

    def capture_export(self, pid, comm):
        try:
            args = open(f"/proc/{pid}/cmdline", "rb").read().split(b"\0")
            args = [a.decode() for a in args if a]
        except Exception:
            return
        path = None
        cfg = None
        last = args[-1] if args else ""
        if last.endswith(".json") or comm.startswith("nanoda"):
            try:
                cfg = json.load(open(last))
                path = cfg.get("export_file_path")
            except Exception:
                path = None
            if cfg is not None and not path:
                return          # nanoda reads the export from stdin (older Comparators): no file to save
        if not path and os.path.isfile(last):
            path = last
        if not path or not os.path.isfile(path):
            return
        dst = os.path.join(EXP, f"step{self.n:02d}-{comm}-{pid}.export")
        try:
            shutil.copyfile(path, dst)
            os.chown(dst, 0, JOB_GID)
            os.chmod(dst, 0o640)
            info = dict(kernel_process=comm, pid=pid, source=path, copy=dst, bytes=os.path.getsize(dst), sha256=sha256(dst),
                        captured_utc=now(), mode="root:<job group> 640")
            if cfg is not None:
                cj = dst[:-7] + ".kernel-config.json"
                json.dump(cfg, open(cj, "w"))
                os.chown(cj, 0, JOB_GID)
                os.chmod(cj, 0o640)
                info["kernel_config"] = cfg
            self.exports.append(info)
        except Exception as e:
            self.exports.append(dict(kernel_process=comm, source=path, error=str(e)[:200]))

    def pacct(self):
        """every process of this step from process accounting: by the job user's uid in the step's time window
        (root steps: by the pids the sampler saw); kernel-like processes first"""
        a = ["python3", "-I", CHK + "/pacct.py", str(int(self.t0)), "--end", str(int(time.time()) + 2)]
        if self.as_root or JOB_UID is None:
            pids = [str(p) for p in self.seen_pids][:400]
            if not pids:
                return [], 0
            a += pids
        else:
            a += ["--uid", str(JOB_UID), "--tree", ",".join(str(p) for p in self.seen_pids) or "0"]
        r = sh(a)
        lines = [l for l in r.stdout.splitlines() if l]
        lines.sort(key=lambda l: 0 if KERNEL_COMM.match(l) else 1)
        return lines[:400], len(lines)


# ---------------------------------------------------------------- classification (fixed vocabulary)
MATCH_FAIL = re.compile(r"(Const not found in (challenge|solution)|Const does not match between challenge and target|"
                        r"constant kind don't match|theorem statement do not match|Challenge constant is not a definition|"
                        r"Solution constant is not a definition)")
AXIOM_FAIL = re.compile(r"(Illegal axiom detected|Solution constant is not a theorem|Constant not found in solution)")
LOST = "not shown in the log (output lost when the process was killed)"


def read_log(path):
    return open(path, encoding="utf-8", errors="replace").read().splitlines()


def segment(lines, start_pat, end_pat):
    out, on = [], False
    for l in lines:
        if not on and re.search(start_pat, l):
            on = True
            continue
        if on:
            if re.search(end_pat, l):
                break
            out.append(l)
    return out


def ended_by_kill(step):
    fin = step.systemd.get("Finished with result", "")
    return step.stopped_by_runner or fin.startswith("oom") or step.systemd.get("Main processes terminated with", "").startswith("code=killed")


def kill_reason(step):
    fin = step.systemd.get("Finished with result", "")
    if fin.startswith("oom"):
        return f"killed for memory (systemd: {fin}; unit memory peak {step.systemd.get('Memory peak', '?')}; MemoryMax {MEM_MAX})"
    if step.killed:
        return step.killed
    return f"killed ({step.systemd.get('Main processes terminated with', '?')})"


def classify_pass(step, cfg_used, extra=None, source=None):
    """source: inference_source() of the Comparator that ran (tr2: the inference line names it, with tag and lines)"""
    src_short = (source or {}).get("short") or "source not recorded"
    lines = read_log(step.log)
    text = "\n".join(lines)
    kernels = {}
    order = []
    for l in lines:
        m = re.match(r"^Running (.+?) kernel on solution", l.strip())
        if m and m.group(1) not in order:
            order.append(m.group(1))
    reached_kernels = bool(order)
    kproc = [b for b in step.binaries if CAPTURE_COMM.match(b["comm"])]
    # build: a kernel line, a check line, a kernel process, or both exports finished (the solution was built)
    build_ok = (reached_kernels or bool(kproc) or step.kernel_t_why == "both exports had finished"
                or bool(re.search(r"Challenge and solution|Const |Illegal axiom|Your solution is okay", text)))
    built = "built" if build_ok else "build_failed"
    build_line = None
    if not build_ok:
        if ended_by_kill(step):
            built = "no_answer"
            build_line = kill_reason(step) + " (during the build or export)"
        else:
            errs = [l for l in lines if re.search(r"(error|Error|uncaught exception|failed)", l)]
            build_line = (errs[-1] if errs else (lines[-1] if lines else ""))[:400]
    # statement match / axioms
    m_line = next((l for l in lines if MATCH_FAIL.search(l)), None)
    a_line = next((l for l in lines if AXIOM_FAIL.search(l)), None)
    first_run = next((l.strip() for l in lines if re.match(r"^Running .+ kernel on solution", l.strip())), None)
    if m_line:
        sm, sm_line, ax, ax_line = "fail", m_line.strip()[:400], "not_reached", None
    elif a_line:
        sm, sm_line, ax, ax_line = "pass", "(no mismatch line; Comparator checks the statements before the axioms)", "fail", a_line.strip()[:400]
    elif reached_kernels:
        basis = (f"pass (inferred from Comparator's order of work: it prints {first_run!r} only after the statement match and the "
                 f"axiom check succeed; {src_short})")
        sm, sm_line, ax, ax_line = "pass", basis, "pass", basis
    elif build_ok and ended_by_kill(step):
        basis = (f"the run was killed before Comparator's buffered output reached the log; the kernel phase had begun "
                 f"({step.kernel_t_why}); Comparator starts a kernel only after both checks succeed ({src_short})")
        sm, sm_line, ax, ax_line = LOST, basis, LOST, basis
    else:
        sm, sm_line, ax, ax_line = "not_reached", None, "not_reached", None
    # kernels
    for k in order:
        seg = segment(lines, r"^Running " + re.escape(k) + r" kernel on solution", r"(?i)^(Running .+ kernel on solution|" + re.escape(k) + r" kernel (accepts|rejects|rejected) the solution)")
        verdict_line = next((l.strip() for l in lines if re.match("^" + re.escape(k) + r" kernel (accepts|rejects|rejected) the solution", l.strip(), re.I)), None)
        err_line = next((l.strip() for l in lines if l.strip().startswith(f"Error while interacting with {k}")), None)
        is_nanoda = "noda" in k
        if is_nanoda:
            # nanoda's stderr (Rust panics) reaches the log before Comparator's buffered stdout lines, so its messages are
            # looked for in the whole pass log; only nanoda (Rust) prints "panicked at" / "has overflowed its stack" here
            seg = [l for l in lines if re.search(r"panicked at|assertion failed|has overflowed its stack|^note: run with|memory allocation of", l)] + seg
        segtxt = "\n".join(seg)
        if verdict_line and " accepts " in verdict_line:
            kernels[k] = dict(outcome="accepts", line=verdict_line)
            continue
        reason = None
        if err_line:
            reason = f"Comparator could not run the kernel: {err_line[:300]}"
        elif re.search(r"has overflowed its stack", segtxt):
            th = re.search(r"thread '([^']*)'[^\n]*has overflowed its stack", segtxt)
            reason = f"stack overflow in thread '{th.group(1) if th else '?'}'"
        elif is_nanoda and re.search(r"assertion failed: self\.def_eq\(u, v\)", segtxt):
            pl = next((l.strip() for l in seg if "panicked at" in l), "")
            kernels[k] = dict(outcome="rejects", line=verdict_line, kernel_message=(pl + " | assertion failed: self.def_eq(u, v)")[:400])
            continue
        elif not is_nanoda:
            after = []
            if verdict_line:
                vi = next(i for i, l in enumerate(lines) if l.strip() == verdict_line)
                after = lines[vi + 1: vi + 8]
            km = [l.strip() for l in (seg + after) if re.search(r"(\(kernel\)|while replaying declaration|kernel exception)", l)]
            if km and not re.search(r"(stack overflow|out of memory|Killed|signal|deep recursion|maximum recursion)", " ".join(km), re.I):
                idx = [i for i, l in enumerate(seg + after) if re.search(r"(\(kernel\)|while replaying declaration|kernel exception)", l)]
                ctx = [(seg + after)[j].strip() for i in idx for j in (i, i + 1) if j < len(seg + after)]
                kernels[k] = dict(outcome="rejects", line=verdict_line, kernel_message=" | ".join(dict.fromkeys(ctx))[:600])
                continue
        if reason is None:
            pm = next((l.strip() for l in seg if "panicked at" in l), None)
            if pm:
                nxt = seg[seg.index(next(l for l in seg if "panicked at" in l)) + 1:][:1]
                reason = "panic (not a type-error message this runner recognises): " + (pm + " " + " ".join(x.strip() for x in nxt))[:300]
        if reason is None and step.killed and not verdict_line:
            reason = step.killed
        if reason is None and re.search(r"(out of memory|memory allocation of)", segtxt):
            reason = "out of memory (message in the log)"
        if reason is None and step.systemd.get("Finished with result", "").startswith("oom"):
            reason = "killed for memory (systemd result: " + step.systemd.get("Finished with result") + ")"
        if reason is None and verdict_line:
            reason = f"the kernel exited without a type-error message: {verdict_line}; exit status in process_exit_status"
        if reason is None:
            reason = "no verdict line (the run ended before this kernel finished): " + (step.killed or f"exit {step.rc}, systemd {step.systemd.get('Finished with result', '?')}")
        kernels[k] = dict(outcome="no_answer", reason=reason, line=verdict_line)
    if not order and build_ok and ended_by_kill(step) and step.kernel_t is not None:
        # the run was killed in its kernel phase and Comparator's buffered lines were lost: name what was running
        why = kill_reason(step)
        nan = [b for b in step.binaries if b["comm"].startswith("nanoda")]
        lc = [b for b in step.binaries if b["comm"].startswith("leanchecker")]
        if nan and not any(e.get("comm", "").startswith("nanoda") and e.get("status") == "exit 0" for e in step.exit_events):
            kernels["nanoda"] = dict(outcome="no_answer", reason=f"{why}; the nanoda process was running (seen at {nan[0]['t_s']} s)", line=None,
                                     inferred_from="process record (Comparator's own lines were lost)")
        elif lc:
            kernels["Lean default"] = dict(outcome="no_answer", reason=f"{why}; leanchecker was running (seen at {lc[0]['t_s']} s)", line=None,
                                           inferred_from="process record (Comparator's own lines were lost)")
        elif result.get("recipe") == "standalone-comparator":
            kernels["Lean default"] = dict(outcome="no_answer", reason=f"{why}; the kernel phase had begun ({step.kernel_t_why}) and "
                                           "this Comparator runs Lean's kernel inside its own process", line=None,
                                           inferred_from="process record (Comparator's own lines were lost)")
    okay = sum(1 for l in lines if l.strip() == "Your solution is okay!")
    ex = (extra or {})
    return dict(build=built, build_failure_line=build_line, statement_match=sm, statement_match_line=sm_line,
                axiom_check=ax, axiom_check_line=ax_line, kernels=kernels, kernel_order=order,
                okay_lines=okay, exit_code=step.rc, stopped_by_runner=step.stopped_by_runner, stop_kind=step.stop_kind,
                stop_reason=(step.killed if step.stopped_by_runner else None), stop_note=step.stop_note,
                killed_by_runner=(step.killed if step.stopped_by_runner else None),
                systemd=step.systemd, wall_s=step.seconds, phases=step.phases, exports=step.exports,
                kernel_phase_start=step.rec.get("kernel_phase_start"), binaries=step.binaries, exit_events=step.exit_events,
                peak_rss_kb_per_process=step.rec["peak_rss_kb_per_process"][:12],
                process_exit_status=step.rec["process_exit_status"][:60], process_count=step.rec["process_count"],
                command=step.command, log=os.path.relpath(step.log, OUT), log_sha256=step.log_sha256, config_used=cfg_used, **ex)


# ---------------------------------------------------------------- steps shared by the recipes
def git_clone():
    repo_url = f"https://github.com/{plan['repo']}.git"
    script = (f"set -e; git -c init.defaultBranch=main init -q {HOME}/repo; cd {HOME}/repo; git remote add origin {repo_url}; "
              f"git fetch -q --depth 1 origin {plan['commit']}; git checkout -q --detach FETCH_HEAD; "
              "if [ -f .gitmodules ]; then git submodule update -q --init --recursive --depth 1; fi; "
              "git rev-parse HEAD; git status --porcelain | head -50")
    s = Step("clone", ["bash", "-c", script], HOME, LIM["clone"]).run()
    head = sh(["git", "-c", f"safe.directory={HOME}/repo", "-C", HOME + "/repo", "rev-parse", "HEAD"]).stdout.strip()
    result["commit_checked_out"] = head or None
    if s.rc != 0 or not head:
        raise Fatal("clone failed (exit %s)" % s.rc)
    if head != plan["commit"]:
        result["deviations"].append(f"checked-out commit {head} differs from the requested {plan['commit']}")
    if os.path.exists(HOME + "/repo/.gitmodules"):
        result["notes"].append("the repository has git submodules; they were checked out with `git submodule update --init --recursive --depth 1`")


class Fatal(Exception):
    pass


def setup_source():
    """the claim's repository, or (kind=control) a negative-control project from /opt/chk1/controls*"""
    if plan.get("kind") != "control":
        return git_clone()
    cdname = plan.get("control_dir", "controls")
    if not re.fullmatch(r"controls(-[a-z0-9]+)?", cdname):
        raise Fatal(f"control_dir not accepted: {cdname!r}")
    cdir = os.path.join(CHK, cdname)
    install_toolchain(plan["toolchain"])
    shutil.copytree(cdir, HOME + "/repo", ignore=shutil.ignore_patterns("._*", ".DS_Store"))
    open(HOME + "/repo/lean-toolchain", "w").write(plan["toolchain"] + "\n")
    sh(["chown", "-R", f"{USER}:{USER}", HOME + "/repo"])
    files = {}
    for root, _, fs in os.walk(HOME + "/repo"):
        for fn in fs:
            pth = os.path.join(root, fn)
            files[os.path.relpath(pth, HOME + "/repo")] = sha256(pth)
    result["commit_checked_out"] = f"negative-control project /opt/chk1/{cdname} (no git); file hashes in control_files"
    result["control_files"] = files
    result["control_expectations"] = json.load(open(cdir + "/controls.json"))
    s = Step("lake-update", ["lake", "update"], HOME + "/repo", 1800, env={"_TCBIN": ""}).run()
    result["notes"].append(f"control project: `lake update` (writes lake-manifest.json, which `lake comparator` requires; builds nothing) exit {s.rc}")


def project_path():
    p = os.path.normpath(os.path.join(HOME, "repo", plan.get("project_dir", ".")))
    if not p.startswith(HOME + "/repo"):
        raise Fatal("project_dir outside the repository")
    return p


def read_toolchain(proj):
    f = os.path.join(proj, "lean-toolchain")
    if not os.path.isfile(f) or os.path.islink(f):
        raise Fatal("no lean-toolchain file in the project directory")
    tc = open(f).read(200).strip()
    result["toolchain"] = tc
    d = install_toolchain(tc)
    v = sh([d + "/bin/lean", "--version"]).stdout.strip()
    result["lean_version"] = v
    return tc, d


def uses_mathlib(proj):
    try:
        m = json.load(open(os.path.join(proj, "lake-manifest.json")))
        return any(p.get("name", "").lower() == "mathlib" for p in m.get("packages", []))
    except Exception:
        return False


def cache_get(proj, tcbin):
    if plan.get("cache_get") is False or not uses_mathlib(proj):
        result["cache_get"] = "not run (" + ("plan says no" if plan.get("cache_get") is False else "Mathlib is not a dependency in lake-manifest.json") + ")"
        return
    s = Step("cache-get", ["lake", "exe", "cache", "get"], proj, LIM["cache"], env={"_TCBIN": ""}).run()
    result["cache_get"] = dict(command="lake exe cache get", exit_code=s.rc, wall_s=s.seconds, log=os.path.relpath(s.log, OUT))
    if s.rc != 0:
        result["notes"].append(f"`lake exe cache get` exited {s.rc}; the build then compiles what the cache did not give")


def copy_tree(src, dst):
    s = Step("copy-for-pass2", ["cp", "-a", src, dst], HOME, 3600).run()
    if s.rc != 0:
        raise Fatal("copy of the project for pass 2 failed")


def file_hashes(proj, cfg):
    out = {}
    try:
        c = json.load(open(cfg))
    except Exception as e:
        return dict(config_error=str(e)[:200])
    out["config_sha256"] = sha256(cfg)
    for k in ("challenge_module", "solution_module"):
        mod = c.get(k)
        if not isinstance(mod, str):
            continue
        f = os.path.join(proj, *mod.split(".")) + ".lean"
        if os.path.isfile(f):
            out[k.split("_")[0] + "_file"] = os.path.relpath(f, HOME + "/repo")
            out[k.split("_")[0] + "_sha256"] = sha256(f)
        else:
            out[k.split("_")[0] + "_file"] = f"{os.path.relpath(f, HOME + '/repo')} (not found at this path; lake resolves the module through the lakefile)"
    out["config"] = c
    return out


def nanoda_overflow_direct(pass_rec, tcdir):
    """after a worker-thread stack overflow: nanoda once more directly on the same export, 1 GiB worker stacks"""
    ex = next((e for e in pass_rec.get("exports", []) if e.get("kernel_process", "").startswith("nanoda") and e.get("copy")), None)
    if not ex or "kernel_config" not in ex:
        return None
    c = dict(ex["kernel_config"])
    cpath = os.path.join(HOME, "tmp", "nanoda-direct.json")
    shutil.copyfile(ex["copy"], HOME + "/tmp/direct.export")
    c["export_file_path"] = HOME + "/tmp/direct.export"
    c["stack_size_bytes"] = 1073741824
    json.dump(c, open(cpath, "w"))
    sh(["chown", "-R", f"{USER}:{USER}", HOME + "/tmp"])
    s = Step("nanoda-direct-bigworker", [NANODA_NEW, cpath], HOME + "/tmp", LIM["direct"], extra_props=["LimitSTACK=infinity"]).run()
    lines = read_log(s.log)
    txt = "\n".join(lines)
    if s.rc == 0:
        out = dict(outcome="accepts", reason=None)
    elif re.search(r"assertion failed: self\.def_eq\(u, v\)", txt):
        out = dict(outcome="rejects", kernel_message=next((l for l in lines if "panicked at" in l), "") + " | assertion failed: self.def_eq(u, v)")
    else:
        why = s.killed or ("stack overflow" if "overflowed its stack" in txt else None)
        if why is None and s.systemd.get("Finished with result", "").startswith("oom"):
            why = kill_reason(s)
        pm = next((l.strip() for l in lines if "panicked at" in l), None)
        out = dict(outcome="no_answer", reason=why or (f"panic: {pm}" if pm else f"exit {s.rc}, systemd {s.systemd.get('Finished with result', '?')}"))
    out.update(label="direct run (not through Comparator): nanoda_bin on the same export bytes with Comparator's nanoda config plus stack_size_bytes = 1 GiB",
               command=s.command, config=c, export_sha256=sha256(HOME + "/tmp/direct.export"), exit_code=s.rc, wall_s=s.seconds,
               binaries=s.binaries, peak_rss_kb_per_process=s.rec["peak_rss_kb_per_process"][:4], log=os.path.relpath(s.log, OUT), log_sha256=s.log_sha256)
    return out


def nanoda_label(path):
    rp = os.path.realpath(path)
    if rp == os.path.realpath(NANODA_NEW):
        return "ammkrn/nanoda_lib 7aa17cf6"
    m = re.search(r"nanoda_bin-([0-9a-f]{7,})$", rp)
    if m:
        n1 = (plan.get("tools") or {}).get("nanoda_pass1") or {}
        repo = (n1.get("repo") or "").replace("https://github.com/", "").replace(".git", "") if isinstance(n1, dict) else ""
        return f"{repo or 'nanoda_lib'} {m.group(1)[:7]}"
    return f"nanoda bundled with the toolchain ({rp})"


def nanoda_setting(lake_native, pass_no, tcbin, n1bin, cmp_commit):
    """the nanoda binary the runner's setup makes this pass run, and how"""
    bundled = os.path.join(tcbin, "nanoda_bin")
    has_b = os.path.exists(bundled)
    if lake_native:
        if pass_no == 1 and has_b:
            path, how = bundled, "lake comparator resolves `nanoda_bin` on PATH; the toolchain's bin/ comes first and holds one"
        elif pass_no == 1:
            path, how = NANODA_NEW, ("this toolchain bundles no nanoda_bin; the runner's link HOME/nbin/nanoda_bin -> "
                                     "/opt/chk1/bin/nanoda_bin-7aa17cf6 is on PATH after the toolchain's bin/")
        else:
            path, how = NANODA_NEW, "external_kernels.nanoda = /opt/chk1/bin/nanoda_bin-7aa17cf6 (an absolute path)"
    else:
        nb = n1bin if pass_no == 1 else NANODA_NEW
        on_path = (cmp_commit or "").startswith(CMP_NANODA_ON_PATH)
        if on_path and has_b:
            path, how = bundled, (f"this Comparator runs `nanoda_bin` from PATH; the toolchain's bin/ comes first and holds one, "
                                  f"so it is used instead of the runner's link to {nb}")
        elif on_path:
            path, how = nb, f"this Comparator runs `nanoda_bin` from PATH; the runner's link tbin-p{pass_no}/nanoda_bin -> {nb} (the toolchain's bin/ holds none)"
        else:
            path, how = nb, f"COMPARATOR_NANODA={nb}"
    return dict(expected_path=path, expected_realpath=os.path.realpath(path), expected_sha256=sha256(path),
                build=nanoda_label(path), how=how)


def nanoda_check(step, setting):
    ex = [e for e in getattr(step, "execs", []) if os.path.basename(e["path"]).startswith("nanoda")]
    if ex:
        shas = {e.get("sha256") for e in ex}
        paths = sorted({e["path"] for e in ex})
        if shas == {setting["expected_sha256"]}:
            chk = (f"matches the runner's setting: {setting['build']} (exec log: {len(ex)} exec(s) of {', '.join(paths)}, "
                   f"sha256 {setting['expected_sha256'][:12]}...)")
        else:
            chk = (f"DIFFERS from the runner's setting {setting['build']} (sha256 {setting['expected_sha256'][:12]}...): exec log: " +
                   ", ".join(sorted({f"{e['path']} sha256 {str(e.get('sha256'))[:12]}..." for e in ex})))
        return dict(nanoda_binaries=ex, nanoda_check=chk)
    seen = [b for b in step.binaries if b["comm"].startswith("nanoda")]
    acct = [l for l in step.rec.get("process_exit_status", []) if l.startswith("nanoda")]
    if not seen:
        return dict(nanoda_binaries=[], nanoda_check=("no nanoda exec in the exec log and no nanoda process seen by the 0.1 s poll" +
                    (f"; process accounting lists {len(acct)} nanoda process(es): " + " | ".join(acct[:3]) if acct else
                     "; process accounting lists none (nanoda did not run)")))
    shas = {b.get("sha256") for b in seen}
    if shas == {setting["expected_sha256"]}:
        chk = f"matches the runner's setting: {setting['build']} (sha256 {setting['expected_sha256'][:12]}...)"
    else:
        chk = f"DIFFERS from the runner's setting {setting['build']} (sha256 {setting['expected_sha256'][:12]}...): seen " + ", ".join(
            f"{b.get('exe')} sha256 {str(b.get('sha256'))[:12]}..." for b in seen)
    return dict(nanoda_binaries=seen, nanoda_check=chk)


def comparator_pinned():
    if "comparator_pinned_by_repo" in plan:
        return bool(plan["comparator_pinned_by_repo"])
    if plan.get("kind") == "control":
        return False
    src = (((plan.get("tools") or {}).get("comparator") or {}).get("source")) or ""
    return not src.startswith("no pin")


# ---------------------------------------------------------------- recipes
PREP_INTERP = {"bash": ".sh", "python3": ".py"}
PREP_ENV = {"LEAN_NUM_THREADS": re.compile(r"[1-9][0-9]{0,2}")}


def prep_fail(msg):
    """a prepare step that cannot run or did not finish: the job stops (runner_stop), never the claim's outcome"""
    result["prepare_failure"] = msg
    save()
    raise Fatal(msg)


def stack_props():
    """tr6: a hand plan (trigger/hand/) may ask for a stack limit (plan["stack_mb"], 8..1024 MiB; 0f4769c3's own route runs
    `ulimit -s 65536`): applied to every repository step of the build (prepare, build, modules, repo commands, axioms)"""
    mb = plan.get("stack_mb")
    if mb is None:
        return []
    if not (isinstance(mb, int) and 8 <= mb <= 1024 and plan.get("hand_plan") and not plan["hand_plan"].get("auto")):
        raise Fatal(f"stack_mb {mb!r} not accepted (8..1024, from a hand plan (trigger/hand/) only)")
    result["stack_limit"] = dict(LimitSTACK=f"{mb}M", why="the hand plan asks for it (the repository's own build raises the stack limit)")
    return [f"LimitSTACK={mb}M"]


def build_env():
    """tr6: a hand plan (trigger/hand/)'s build env (plan["build_env"]; LEAN_NUM_THREADS, digits, only: 00f9679c's README builds
    with one thread for memory) for the build, the module build, the repository's commands and `#print axioms`"""
    be = plan.get("build_env") or {}
    if be and not (plan.get("hand_plan") and not plan["hand_plan"].get("auto")):
        raise Fatal("build_env from a hand plan (trigger/hand/) only")
    for k, v in be.items():
        if k not in PREP_ENV or not isinstance(v, str) or not PREP_ENV[k].fullmatch(v):
            raise Fatal(f"build_env {k}={v!r} not accepted (only LEAN_NUM_THREADS, digits)")
    if be:
        result["build_env"] = dict(be)
    return dict(be)


def build_panic_env(benv):
    """tr8: the env of the two build steps of a class-B hand plan with panic_continues: LEAN_ABORT_ON_PANIC is not set, so
    Lean prints a PANIC and goes on, as it does by default"""
    if not plan.get("panic_continues"):
        return benv
    if plan["panic_continues"] is not True or plan.get("cls") != "B" or not plan.get("hand_plan") or plan["hand_plan"].get("auto"):
        raise Fatal("panic_continues: true from a person's class-B hand plan (trigger/hand/) only")
    result["build_panics"] = dict(setting="LEAN_ABORT_ON_PANIC is not set for the build steps (Lean's default); every other step has it",
                                  count=0, lines=[], logs=[])
    return dict(benv, LEAN_ABORT_ON_PANIC=None)


def count_panics(step, lines):
    """tr8: the PANIC lines a build step printed (Lake prints a module's log again when it is up to date: distinct lines)"""
    bp = result.get("build_panics")
    if bp is None:
        return
    hit = [l.strip()[:300] for l in lines if re.search(r"\bPANIC at ", l)]
    bp["logs"].append(dict(step=step.name, count=len(hit)))
    bp["count"] = max(bp["count"], len(hit))
    bp["lines"] = list(dict.fromkeys(bp["lines"] + hit))[:20]


def prepare_steps(proj, then="Comparator", when="before_cache"):
    """tr4: plan["prepare"], the repository's own steps before the cache step (e.g. `lake update`), as the job user.
    tr5 (17 Dec 2026): a hand plan (trigger/hand/) (plan["hand_plan"] without auto) may also name the repository's own script
    at the pinned commit, ["bash", "<path>.sh", args] or ["python3", "<path>.py", args], run from the project folder
    (cwd "project") or the checkout's root (cwd "repo"); the file must be a regular file inside the checkout (no link);
    its SHA-256 is recorded; env: LEAN_NUM_THREADS only. Nothing but lake, bash <script> and python3 <script>."""
    pre = plan.get("prepare") or []
    if not pre:
        return
    hand_ok = bool(plan.get("hand_plan")) and not (plan.get("hand_plan") or {}).get("auto")
    out = result.setdefault("prepare", [])
    repo = os.path.realpath(HOME + "/repo")
    for i, x in enumerate(pre):
        if x.get("when") not in (None, "before_cache", "after_cache", "before_project"):
            prep_fail(f"prepare step {i}: when {x.get('when')!r} is not before_cache, after_cache or before_project")
        if x.get("when") == "before_project" and not plan.get("project_after_prepare"):
            prep_fail(f"prepare step {i}: before_project without project_after_prepare")
        if (x.get("when") or "before_cache") != when:
            continue
        argv = list(x.get("argv") or [])
        if not argv or not all(isinstance(a, str) and re.fullmatch(r"[\w.:/@+=-]+", a) for a in argv):
            prep_fail(f"prepare step {i} not accepted (plain words only): {argv!r}")
        cwd = proj
        script = None
        if argv[0] in PREP_INTERP:
            k = 2 if argv[0] == "python3" and len(argv) > 1 and re.fullmatch(r"-[IBSEs]+", argv[1]) else 1   # tr7: `python3 -IBS x.py`
            if not hand_ok or len(argv) <= k:
                prep_fail(f"prepare step {i} not accepted (a script runs only from a hand plan (trigger/hand/)): {argv!r}")
            cwd = proj if (x.get("cwd") or "project") == "project" else HOME + "/repo"
            sp = os.path.normpath(os.path.join(cwd, argv[k]))
            rp = os.path.realpath(sp)
            if (argv[k].startswith("/") or os.path.islink(sp) or rp != sp or not rp.startswith(repo + "/") or not os.path.isfile(rp)
                    or not rp.endswith(PREP_INTERP[argv[0]])):
                prep_fail(f"prepare step {i}: {argv[k]} is not a regular {PREP_INTERP[argv[0]]} file inside the checkout")
            script = dict(path=os.path.relpath(rp, repo), sha256=sha256(rp), interpreter=argv[0])
        elif argv[0] != "lake":
            prep_fail(f"prepare step {i} not accepted (only `lake`, `bash <script>.sh`, `python3 <script>.py`): {argv!r}")
        env = {"_TCBIN": ""}
        for k, v in (x.get("env") or {}).items():
            if k not in PREP_ENV or not isinstance(v, str) or not PREP_ENV[k].fullmatch(v):
                prep_fail(f"prepare step {i}: env {k} not accepted (only LEAN_NUM_THREADS, digits)")
            env[k] = v
        files = [f for f in (x.get("record") or []) if re.fullmatch(r"[\w.-]+", f)] if when != "before_project" else []
        before = {f: (sha256(os.path.join(proj, f)) if os.path.isfile(os.path.join(proj, f)) else None) for f in files}
        # tr6: a script writes only in the checkout and the caches (lake's, elan's, its own tmp), never elsewhere in HOME
        rw = [HOME + "/repo", "-" + HOME + "/.cache", "-" + HOME + "/.elan", HOME + "/tmp"] if script else None
        s = Step(f"prepare-{i}", argv, cwd, int(x.get("limit_s") or 1800), env=env, rw=rw,
                 extra_props=stack_props() if script else ()).run()
        after = {f: (sha256(os.path.join(proj, f)) if os.path.isfile(os.path.join(proj, f)) else None) for f in files}
        lines = read_log(s.log)
        rec = dict(command=" ".join(argv), source=x.get("source"), exit_code=s.rc, wall_s=s.seconds, limit_s=int(x.get("limit_s") or 1800),
                   stopped_by_runner=s.stopped_by_runner, killed=s.killed, log=os.path.relpath(s.log, OUT), log_sha256=s.log_sha256,
                   files_before=before, files_after=after,
                   files_changed=[f for f in files if before.get(f) != after.get(f)],
                   **({"script": script, "cwd": os.path.relpath(cwd, HOME + "/repo"), "env_set": {k: v for k, v in env.items() if k != "_TCBIN"} or None,
                       "when": when, "writable": ["the checkout", "~/.cache", "~/.elan", "~/tmp"],
                       "lake_manifest_changed": (before.get("lake-manifest.json") != after.get("lake-manifest.json")) if "lake-manifest.json" in files else None}
                      if script else {}))
        out.append(rec)
        save()
        if s.rc != 0 or s.killed or s.stopped_by_runner:
            rec["failure_line"] = next((l.strip()[:400] for l in reversed(lines) if re.search(r"\berror\b", l, re.I)), (lines[-1] if lines else "")[:400])
            prep_fail(f"the repository's prepare step `{rec['command']}` did not finish (exit {s.rc}"
                      + (f", {s.killed}" if s.killed else "") + f"): {then} was not run")
        for f in rec["files_changed"]:
            result["deviations"].append(f"the repository's `{rec['command']}` changed {f} (SHA-256 {str(before.get(f))[:12]} -> "
                                        f"{str(after.get(f))[:12]}): the dependencies built are the updated ones, not the committed ones")
    done = [r for r in out if (r.get("when") or "before_cache") == when]
    if done and when == "before_project":
        result["notes"].append("the runner followed the repository's order: " + "; ".join(f"`{r['command']}` ({r['wall_s']:.0f} s)" for r in done)
                               + " made the Lean project folder, then the cache step, then " + then)
    elif done:
        result["notes"].append("the runner followed the repository's order: " + "; ".join(f"`{r['command']}` ({r['wall_s']:.0f} s)" for r in done)
                               + (f", then the cache step, then {then}" if when == "before_cache" else f", after the cache step, then {then}"))


def build_before_comparator(proj, env=None, props=()):
    """the repository's own `lake build` step between the cache step and Comparator (README order), if the plan has one.
    tr7: env / props are a hand plan's build env and stack limit"""
    pre = plan.get("build_before_comparator")
    readme_build = bool(re.search(r"`lake build", plan.get("repo_instructions") or ""))
    if not pre:
        if readme_build and plan.get("kind") != "control":
            result["deviations"].append("the repository's instructions run `lake build` before Comparator; the runner did not "
                                        "(Comparator builds the modules it needs inside its own sandbox)")
        return True
    ps = Step("lake-build", pre["argv"], proj, LIM["build"], env=dict({"_TCBIN": ""}, **(env or {})), extra_props=list(props)).run()
    plines = read_log(ps.log)
    fin = ps.systemd.get("Finished with result", "")
    if ps.rc == 0 and not ps.killed:
        outcome, fl = "built", None
    elif fin.startswith("oom") or ps.stopped_by_runner:
        outcome, fl = "no_answer", kill_reason(ps)
    else:
        outcome = "build_failed"
        fl = next((l.strip()[:400] for l in reversed(plines) if re.search(r"\berror\b", l, re.I)), (plines[-1] if plines else "")[:400])
    result["build_before_comparator"] = dict(outcome=outcome, command=ps.command, source=pre.get("source"), exit_code=ps.rc,
                                             wall_s=ps.seconds, stopped_by_runner=ps.stopped_by_runner, systemd=ps.systemd,
                                             failure_line=fl, peak_rss_kb_per_process=ps.rec["peak_rss_kb_per_process"][:6],
                                             log=os.path.relpath(ps.log, OUT), log_sha256=ps.log_sha256)
    result["notes"].append(f"the runner followed the repository's order: cache step, `{ps.command}`, then Comparator ({pre.get('source')})")
    save()
    if outcome != "built":
        result["build"] = dict(outcome=outcome, failure_line=fl,
                               how=f"the repository's own `{ps.command}` before Comparator ({pre.get('source')}); Comparator was not run")
        return False
    return True


def pass_deviations(lake_native):
    """tr2: the runner's own deviations in passes 1 and 2, in the record (v2.1 left them to summarize.py, so result.json
    said "deviations": [] while the summary listed them). The words are summarize.py's, so its summary shows each once
    more only where it adds its own line again (pass 2; the row and public-summary steps list it once)."""
    dev = result["deviations"]
    if (lake_native and plan.get("kind") != "control" and not result.get("build_before_comparator")
            and not any(re.search(r"lake build.*before", d) for d in dev)):
        dev.append("the runner ran no `lake build` before `lake comparator`")
    p2s = [p for p in result["passes"] if p.get("pass_no") == 2 and p.get("log") and p.get("stopped_by_runner")]
    if p2s:
        if all(p.get("stop_kind") in ("after_line", "after_exit") for p in p2s):
            zero = any(st.get("name", "").startswith("pass2") and st.get("exit_code") == 0 and (st.get("stopped_by_runner") or st.get("killed_by_runner"))
                       for st in result["steps"])
            d = ("pass 2 was stopped by the runner after nanoda's verdict, so that pass has no Comparator exit code"
                 + (" (the step record's exit_code 0 is systemd's 'success' for a SIGTERM stop)" if zero else
                    " (the step record has exit_code null and stopped_by_runner true)"))
        else:
            d = ("pass 2 was ended by the runner (" + "; ".join(sorted({p.get("stop_kind") or "?" for p in p2s})) +
                 "), so that pass has no Comparator exit code: " + "; ".join((p.get("stop_reason") or "")[:160] for p in p2s))
        if d not in dev:
            dev.append(d)
    save()


def recipe_comparator(lake_native):
    setup_source()
    proj = project_path()
    tc, tcdir = read_toolchain(proj)
    tcbin = tcdir + "/bin"
    tools = dict(nanoda_pass2=dict(NANODA_NEW_ID, binary=NANODA_NEW, sha256=sha256(NANODA_NEW)),
                 nanoda_bundled_with_toolchain=bundled_nanoda(tcbin))
    nbin_dir = None
    n1bin = None
    cmp_commit = None
    if lake_native:
        h = sh([tcbin + "/lake", "help", "comparator"])
        if h.returncode != 0:
            raise Fatal(f"this toolchain's lake has no `comparator` command ({tc})")
        tools["comparator"] = dict(kind="lake comparator (part of the toolchain)", lake=sh([tcbin + "/lake", "--version"]).stdout.strip(),
                                   built_with_lean=result.get("lean_version"))
        tools["sandbox"] = dict(kind="bwrap", version=sh(["bwrap", "--version"]).stdout.strip(), path=shutil.which("bwrap"))
        tools["leanchecker"] = dict(binary=tcbin + "/leanchecker", sha256=sha256(tcbin + "/leanchecker")) if os.path.exists(tcbin + "/leanchecker") else None
        if not os.path.exists(tcbin + "/nanoda_bin"):
            nbin_dir = HOME + "/nbin"
            os.makedirs(nbin_dir, exist_ok=True)
            os.symlink(NANODA_NEW, nbin_dir + "/nanoda_bin")
            sh(["chown", "-hR", f"{USER}:{USER}", nbin_dir])
    else:
        t = plan["tools"]
        cmpb = build_tool_comparator(t["comparator"])
        cmp_commit = cmpb["commit"]
        l4e = build_tool_lean4export(t["lean4export"], tc)
        tools["comparator"] = cmpb
        tools["lean4export"] = l4e
        lr = t.get("landrun") or {}
        if lr.get("commit") and not lr["commit"].startswith("811cfff"):
            lrbin = build_tool_landrun(lr["commit"])
        else:
            lrbin = LANDRUN
        tools["landrun"] = dict(commit=lr.get("commit") or "811cfff51ceaf3d9843708aa6d22e9b84ccac8b4", binary=lrbin, sha256=sha256(lrbin),
                                why=lr.get("why") or lr.get("source") or "this runner's default landrun")
        n1 = t.get("nanoda_pass1")
        if n1 == "7aa17cf6" or n1 is None:
            tools["nanoda_pass1"] = dict(NANODA_NEW_ID, binary=NANODA_NEW, sha256=sha256(NANODA_NEW), note="used only if the config pass 1 runs enables nanoda")
            n1bin = NANODA_NEW
        else:
            n1bin = build_tool_nanoda(n1)
            tools["nanoda_pass1"] = dict(n1, binary=n1bin, sha256=sha256(n1bin), note="used only if the config pass 1 runs enables nanoda")
        # older Comparators find landrun, lean4export and nanoda_bin on PATH instead of COMPARATOR_* variables
        pathdirs = {}
        for tag, nb in (("p1", n1bin), ("p2", NANODA_NEW)):
            dd = f"{HOME}/tbin-{tag}"
            os.makedirs(dd, exist_ok=True)
            for nm, tgt in (("landrun", lrbin), ("lean4export", l4e["binary"]), ("nanoda_bin", nb)):
                os.symlink(tgt, f"{dd}/{nm}")
            sh(["chown", "-hR", f"{USER}:{USER}", dd])
            pathdirs[tag] = dd
    result["tools"] = tools
    # tr2: the source the statement-match / axiom-check inference rests on, with the tag or commit and the lines
    src_p = (inference_source("lake", tcdir + "/src/lean/lake/Lake/CLI/Check.lean", tc.split(":")[-1]) if lake_native else
             inference_source("standalone", os.path.join(BIN, f"comparator-{(cmp_commit or '')[:10]}", "Main.lean"), cmp_commit))
    result.setdefault("inference_source", {})["passes 1 and 2"] = src_p
    save()
    stk, benv = stack_props(), build_env()          # tr7: a class-A hand plan's stack limit and build env
    prepare_steps(proj)
    cache_get(proj, tcbin)
    prepare_steps(proj, when="after_cache")
    if not build_before_comparator(proj, benv, stk):
        return
    configs = plan["configs"]
    mode2 = plan.get("pass2", "full")
    if len(configs) > 1:
        result["deviations"].append("several configs run one after another in the same checkout (pass 1) and the same pass-2 copy: "
                                    "configs after the first find the modules the earlier Comparator runs built (Comparator's "
                                    "assumption 2 holds strictly only for the first config)")
    if mode2 == "same-checkout":
        result["deviations"].append("pass 2 runs in pass 1's checkout (plan: pass2=same-checkout), so it reuses the modules pass 1 "
                                    "built instead of building them again in a fresh copy; the kernels still check the whole export")
    proj2 = proj.replace(HOME + "/repo", HOME + "/repo-pass2", 1)
    if mode2 == "full":
        copy_tree(HOME + "/repo", HOME + "/repo-pass2")

    def pass1_step(i, cfgpath, suffix=""):
        if lake_native:
            argv = ["lake", "comparator", "--config", cfgpath]
            env = {"_TCBIN": tcbin + (":" + nbin_dir if nbin_dir else "")}
            props = []
        else:
            argv = ["lake", "env", tools["comparator"]["binary"], cfgpath]
            env = {"_TCBIN": tcbin + ":" + pathdirs["p1"], "COMPARATOR_LANDRUN": lrbin, "COMPARATOR_LEAN4EXPORT": tools["lean4export"]["binary"],
                   "COMPARATOR_NANODA": n1bin}
            props = ["RestrictAddressFamilies=~AF_UNIX"]
        env.update(benv)
        props = props + stk
        s = Step(f"pass1-{i}{suffix}", argv, proj, LIM["build"] + LIM["kernel1"] + 600, env=env, extra_props=props,
                 phase_limits=dict(build=LIM["build"], kernel=LIM["kernel1"]), watch_kernels=True).run()
        return s, env, props

    for i, cfg_rel in enumerate(configs):
        lim_used = set_limits(cfg_rel)
        cfg = os.path.join(proj, cfg_rel)
        if not os.path.isfile(cfg):
            result["passes"].append(dict(config=cfg_rel, error="config file not found"))
            continue
        fh = file_hashes(proj, cfg)
        shipped = fh.get("config", {})
        if lake_native and nbin_dir and (shipped.get("enable_nanoda") or "nanoda" in (shipped.get("external_kernels") or {})):
            result["deviations"].append("the shipped config asks for nanoda_bin but this toolchain bundles none; "
                                        "pass 1 found ammkrn/nanoda_lib 7aa17cf6 as nanoda_bin on PATH")
        # pass 1: the config as shipped
        s1, env, props = pass1_step(i, cfg)
        cfg1, c1, added, first_try = cfg, dict(shipped), None, None
        m = CFG_PARSE.search("\n".join(read_log(s1.log)))
        if m and m.group(1) not in shipped and m.group(1) in MINIMAL_KEYS and not comparator_pinned():
            first_try = classify_pass(s1, cfg_rel, dict(label="pass1, first try: the config as shipped", parse_error=m.group(0)), source=src_p)
            added = {m.group(1): MINIMAL_KEYS[m.group(1)]}
            c1 = dict(shipped, **added)
            cfg1 = os.path.join(HOME, "tmp", f"pass1-{i}.json")
            json.dump(c1, open(cfg1, "w"), indent=2)
            sh(["chown", f"{USER}:{USER}", cfg1])
            name = tools["comparator"].get("tag") or (tools["comparator"].get("commit") or "?")[:7]
            result["deviations"].append(f"runner deviation: the repository pins no Comparator, and the runner's pick (Comparator {name}) "
                                        f"cannot read the shipped config {cfg_rel} without `{m.group(1)}` ('{m.group(0)}'); the runner "
                                        f"added `\"{m.group(1)}\": {json.dumps(added[m.group(1)])}` (the minimal key, keeping the shipped "
                                        f"behaviour) and ran pass 1 again")
            s1, env, props = pass1_step(i, cfg1, "-key")
        st1 = nanoda_setting(lake_native, 1, tcbin, n1bin, cmp_commit) if (c1.get("enable_nanoda") or "nanoda" in (c1.get("external_kernels") or {})) else None
        p1 = classify_pass(s1, cfg_rel, dict(label="pass1: config as shipped" + (" plus the runner's minimal key" if added else ""), pass_no=1,
                                              enable_nanoda_in_config=shipped.get("enable_nanoda"), external_kernels_in_config=shipped.get("external_kernels"),
                                              config_key_added=added, config_run=(os.path.relpath(cfg1, HOME) if added else cfg_rel),
                                              config_run_sha256=sha256(cfg1), first_try=first_try, nanoda_setting=st1,
                                              **{k: v for k, v in fh.items() if k != "config"}), source=src_p)
        if st1:
            p1.update(nanoda_check(s1, st1))
        if plan.get("config_limits"):
            p1["limits_s"] = lim_used
        result["passes"].append(p1)
        save()
        # pass 2 would only repeat pass 1 when the config already enables nanoda and pass 1 ran 7aa17cf6
        nanoda_on = bool(c1.get("enable_nanoda"))
        same = nanoda_on and st1 is not None and st1["expected_realpath"] == os.path.realpath(NANODA_NEW)
        if same:
            nk1 = next((v for k, v in p1["kernels"].items() if "noda" in k), None)
            p2 = dict(label="pass2: not run separately: the config already enables nanoda and pass 1 ran ammkrn/nanoda_lib "
                            "7aa17cf6, so a second pass would repeat pass 1; the nanoda cell is pass 1's", pass_no=2, config=cfg_rel,
                      same_as_pass1=True, kernels={"nanoda": dict(nk1) if nk1 else dict(outcome="not_run", reason="nanoda did not run in pass 1")})
            if nk1 and nk1.get("outcome") == "no_answer" and "stack overflow in thread 'thread_" in (nk1.get("reason") or ""):
                d = nanoda_overflow_direct(p1, tcdir)
                if d:
                    p2["nanoda_direct"] = d
            result["passes"].append(p2)
            save()
            for e in p1.get("exports", []):
                if e.get("copy") and os.path.exists(e["copy"]):
                    os.unlink(e["copy"])
            continue
        # pass 2: nanoda on, current nanoda
        cfg2 = os.path.join(HOME, "tmp", f"pass2-{i}.json")
        c2 = dict(c1)
        lean1 = next((v for k, v in p1["kernels"].items() if k.startswith("Lean")), {})
        want_verbose = lake_native and lean1.get("outcome") == "no_answer" and "rejected" in (lean1.get("line") or "")
        if lake_native:
            c2.pop("enable_nanoda", None)
            c2["external_kernels"] = {"nanoda": [NANODA_NEW]}
            if want_verbose:
                # lake comparator runs leanchecker with --silent, so a rejection carries no kernel message: in pass 2 the
                # same leanchecker runs once more without --silent, as an extra external kernel
                c2["external_kernels"]["lean-unsilenced"] = [tcbin + "/leanchecker", "--from-export"]
        else:
            c2["enable_nanoda"] = True
        json.dump(c2, open(cfg2, "w"), indent=2)
        sh(["chown", f"{USER}:{USER}", cfg2])
        export_check = None
        if mode2 in ("full", "same-checkout"):
            if lake_native:
                argv2 = ["lake", "comparator", "--config", cfg2]
                env2 = {"_TCBIN": tcbin}
            else:
                argv2 = ["lake", "env", tools["comparator"]["binary"], cfg2]
                env2 = dict(env, COMPARATOR_NANODA=NANODA_NEW, _TCBIN=tcbin + ":" + pathdirs["p2"])
            if mode2 == "full":
                cwd2 = proj2
                label = "pass2: nanoda on (ammkrn/nanoda_lib 7aa17cf6), in a copy of the checkout made before pass 1"
            else:
                cwd2 = proj
                label = "pass2: nanoda on (ammkrn/nanoda_lib 7aa17cf6), in pass 1's checkout (plan: pass2=same-checkout)"
        else:
            # big repositories: judge the export pass 1 built (lake comparator only)
            ch = next((e for e in p1.get("exports", []) if e.get("copy")), None)
            argv2 = None
            label = "pass2: not run as a second Comparator pass (plan: pass2=export)"
            why_not = "no solution export from pass 1"
            if lake_native and ch:
                ok_hash = os.path.exists(ch["copy"]) and sha256(ch["copy"]) == ch["sha256"]
                readable = sh(["runuser", "-u", USER, "--", "test", "-r", ch["copy"]]).returncode == 0
                export_check = dict(path=ch["copy"], sha256=ch["sha256"], sha256_matches_capture=ok_hash, readable_by_job_user=readable)
                if ok_hash and readable:
                    argv2 = ["lake", "comparator", "--config", cfg2, "--solution-from-export", ch["copy"]]
                    label = "pass2: nanoda on, `lake comparator --solution-from-export` with the solution export pass 1 built"
                else:
                    why_not = "the saved export failed its check before use: " + json.dumps(export_check)
            env2, cwd2 = {"_TCBIN": tcbin}, proj
        if argv2 is None:
            result["passes"].append(dict(label=label, pass_no=2, config=cfg_rel, export_check=export_check,
                                         kernels={"nanoda": dict(outcome="not_run", reason=why_not)}))
            save()
            continue
        # every external kernel has finished once Comparator starts Lean's own kernel, which pass 1 already ran
        stop = r"(?i)^Running Lean default kernel on solution"
        sae = r"^nanoda" if (not lake_native and plan.get("pass2_stop_after_nanoda_exit")) else None
        s2 = Step(f"pass2-{i}", argv2, cwd2, LIM["build"] + LIM["kernel2"] + 600, env=dict(env2, **benv), extra_props=props,
                  phase_limits=dict(build=LIM["build"], kernel=LIM["kernel2"]), stop_on=stop, stop_after_exit=sae, watch_kernels=True).run()
        st2 = nanoda_setting(lake_native, 2, tcbin, n1bin, cmp_commit)
        p2 = classify_pass(s2, os.path.relpath(cfg2, HOME), dict(label=label, pass_no=2, config_pass2=c2, config_pass2_sha256=sha256(cfg2),
                                                                 export_check=export_check, nanoda_setting=st2,
                                                                 stop_after_nanoda_exit=bool(sae)), source=src_p)
        p2.update(nanoda_check(s2, st2))
        if s2.stopped_by_runner and s2.stop_kind == "after_exit":
            ev = next((e for e in s2.exit_events if e.get("status") == "exit 0"), None)
            p2["kernels"]["nanoda"] = dict(outcome="accepts", line=None, basis="process_exit",
                                           reason=None, evidence=ev,
                                           note="nanoda exited 0 (process accounting) and Comparator was still running; this Comparator "
                                                "counts exit 0 as acceptance (Main.lean runNanoda: `if ret != 0 then throw`); its own "
                                                "accept line was in its output buffer, lost when the runner stopped the pass")
        # the Lean kernel is not waited for in pass 2
        for k in list(p2["kernels"]):
            if not ("noda" in k):
                if p2["kernels"][k]["outcome"] == "no_answer" and s2.stopped_by_runner and s2.stop_kind in ("after_line", "after_exit"):
                    p2["kernels"][k] = dict(outcome="not_run", reason="pass 2 stops after nanoda's verdict; the Lean kernel ran in pass 1")
        if not any("noda" in k for k in p2["kernels"]):
            if p2["statement_match"] == "pass" and p2["axiom_check"] == "pass":
                p2["kernels"]["nanoda"] = dict(outcome="no_answer", reason="nanoda did not start: " + (s2.killed or f"exit {s2.rc}"))
            elif p2["statement_match"] == LOST:
                p2["kernels"]["nanoda"] = dict(outcome="no_answer", reason="the run was killed before nanoda started: " + kill_reason(s2))
            else:
                p2["kernels"]["nanoda"] = dict(outcome="not_run", reason=f"Comparator stopped before the kernels (statement match {p2['statement_match']}, axiom check {p2['axiom_check']})")
        lv = p2["kernels"].get("lean-unsilenced")
        if lv:
            lean1["unsilenced_rerun_in_pass2"] = dict(lv, note="leanchecker --from-export without --silent on pass 2's solution export")
        nk = p2["kernels"].get("nanoda", {})
        if nk.get("outcome") == "no_answer" and "stack overflow in thread 'thread_" in (nk.get("reason") or ""):
            d = nanoda_overflow_direct(p2, tcdir)
            if d:
                p2["nanoda_direct"] = d
        if plan.get("config_limits"):
            p2["limits_s"] = lim_used
        result["passes"].append(p2)
        save()
        # exports are large: keep only their hashes
        for e in p1.get("exports", []) + p2.get("exports", []):
            if e.get("copy") and os.path.exists(e["copy"]):
                os.unlink(e["copy"])
    set_limits(None)
    pass_deviations(lake_native)
    if CUR:
        current_pass_A(proj, tc, tcdir, tools, configs, lake_native, cmp_commit)
        set_limits(None)
    # build outcome of the claim: the repository's `lake build` (if run), then the builds Comparator ran in pass 1
    b = [p.get("build") for p in result["passes"] if p.get("pass_no") == 1]
    pre = result.get("build_before_comparator")
    if b and all(x == "built" for x in b):
        out = "built"
    elif b:
        out = next(x for x in b if x != "built")
    else:
        out = "not_run"
    result["build"] = dict(outcome=out, how=(f"`{pre['command']}` (README order), then " if pre else "") +
                           "the builds Comparator runs in its sandbox in pass 1" +
                           (" (pass 1 with the runner's minimal config key, see deviations)" if any(p.get("config_key_added") for p in result["passes"]) else ""))


def build_tool_comparator(t):
    """leanprover/comparator at a commit, built by root with its own lean-toolchain (trusted upstream code)"""
    commit = t["commit"]
    d = f"{BIN}/comparator-{commit[:10]}"
    with open(CHK + "/tools.lock", "w") as lk:
        import fcntl
        fcntl.flock(lk, fcntl.LOCK_EX)
        b = d + "/.lake/build/bin/comparator"
        if not os.path.exists(b):
            r = sh(["bash", CHK + "/build_tool.sh", "comparator", commit, d], env=dict(os.environ, ELAN_HOME=ELAN_ROOT, PATH=ELAN_ROOT + "/bin:" + os.environ["PATH"]))
            open(CHK + "/tool-builds.log", "a").write(r.stdout + r.stderr)
        if not os.path.exists(b):
            raise Fatal(f"comparator {commit} did not build")
    tc = open(d + "/lean-toolchain").read().strip()
    install_toolchain(tc)
    return dict(repo="https://github.com/leanprover/comparator.git", commit=commit, tag=t.get("tag"), binary=b, sha256=sha256(b),
                built_with_toolchain=tc, built_with_lean=sh([toolchain_dir(tc) + "/bin/lean", "--version"]).stdout.strip(),
                source_of_pin=t.get("source"))


def build_tool_lean4export(t, tc):
    commit = t["commit"]
    d = f"{BIN}/lean4export-{commit[:10]}-{tc.split(':')[-1]}"
    with open(CHK + "/tools.lock", "w") as lk:
        import fcntl
        fcntl.flock(lk, fcntl.LOCK_EX)
        b = d + "/.lake/build/bin/lean4export"
        if not os.path.exists(b):
            install_toolchain(tc)
            r = sh(["bash", CHK + "/build_tool.sh", "lean4export", commit, d, tc], env=dict(os.environ, ELAN_HOME=ELAN_ROOT, PATH=ELAN_ROOT + "/bin:" + os.environ["PATH"]))
            open(CHK + "/tool-builds.log", "a").write(r.stdout + r.stderr)
        if not os.path.exists(b):
            raise Fatal(f"lean4export {commit} did not build with {tc}")
    return dict(repo="https://github.com/leanprover/lean4export.git", commit=commit, tag=t.get("tag"), binary=b, sha256=sha256(b),
                built_with_toolchain=tc, own_toolchain_file=open(d + "/lean-toolchain").read().strip(), source_of_pin=t.get("source"))


def build_tool_landrun(commit):
    b = f"{BIN}/landrun-{commit[:7]}"
    with open(CHK + "/tools.lock", "w") as lk:
        import fcntl
        fcntl.flock(lk, fcntl.LOCK_EX)
        if not os.path.exists(b):
            r = sh(["bash", CHK + "/build_tool.sh", "landrun", commit, b])
            open(CHK + "/tool-builds.log", "a").write(r.stdout + r.stderr)
        if not os.path.exists(b):
            raise Fatal(f"landrun {commit} did not build")
    return b


def build_tool_nanoda(t):
    commit = t["commit"]
    b = f"{BIN}/nanoda_bin-{commit[:8]}"
    with open(CHK + "/tools.lock", "w") as lk:
        import fcntl
        fcntl.flock(lk, fcntl.LOCK_EX)
        if not os.path.exists(b):
            r = sh(["bash", CHK + "/build_tool.sh", "nanoda", commit, b, t.get("repo", "https://github.com/ammkrn/nanoda_lib.git")])
            open(CHK + "/tool-builds.log", "a").write(r.stdout + r.stderr)
        if not os.path.exists(b):
            raise Fatal(f"nanoda {commit} did not build")
    return b


def build_failure_line(step, lines):
    res = step.systemd.get("Finished with result", "")
    if res.startswith("oom"):
        return f"killed for memory (systemd: {res}; MemoryMax {MEM_MAX} of the box; memory peak {step.systemd.get('Memory peak', '?')})"
    if step.killed:
        return step.killed
    return next((l.strip()[:400] for l in reversed(lines) if re.search(r"\berror\b", l, re.I)), (lines[-1] if lines else "")[:400])


LEAN_SCAN = [("sorry", re.compile(r"\bsorry\b")), ("admit", re.compile(r"\badmit\b")),
             ("axiom", re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|unsafe|partial)\s+)*axiom\b")),
             ("native_decide", re.compile(r"\bnative_decide\b")), ("ofReduceBool", re.compile(r"\bofReduce(?:Bool|Nat)\b")),
             ("implemented_by", re.compile(r"\bimplemented_by\b")), ("extern", re.compile(r"@\[\s*extern\b|\bextern\b")),
             ("unsafe", re.compile(r"\bunsafe\b")), ("decide +kernel", re.compile(r"\bdecide\s*\+\s*kernel\b")),
             ("skipKernelTC", re.compile(r"\bskipKernelTC\b"))]
PROJECT_FILES_MAX = 20000


def lean_code_only(src):
    """Lean source with comments (nested /- -/ blocks, -- lines) and string contents blanked, newlines kept"""
    out, i, n, depth = [], 0, len(src), 0
    while i < n:
        c2 = src[i:i + 2]
        if depth:
            if c2 == "/-":
                depth += 1; i += 2; continue
            if c2 == "-/":
                depth -= 1; i += 2; continue
            out.append("\n" if src[i] == "\n" else " "); i += 1; continue
        if c2 == "/-":
            depth = 1; i += 2; continue
        if c2 == "--":
            j = src.find("\n", i)
            i = n if j < 0 else j
            continue
        if src[i] == '"':
            out.append('"'); i += 1
            while i < n and src[i] != '"':
                if src[i] == "\\":
                    i += 1
                out.append("\n" if i < n and src[i] == "\n" else " "); i += 1
            out.append('"'); i += 1
            continue
        out.append(src[i]); i += 1
    return "".join(out)


def project_after_prepare(proj, pap):
    """tr7: the project the repository's own script made (plan["project_after_prepare"]): the folder must be a real folder
    inside the checkout with the plan's toolchain; every file outside .lake / .git is recorded with SHA-256; the Lean files
    are scanned (LEAN_SCAN, comments and strings blanked); the commit's files the plan read for each theorem module are
    compared with the project's copies. A missing folder or another toolchain stops the job (runner_stop: the plan's
    reading, never the claim's); scan hits or a changed module file are recorded for publish.py, which holds the row."""
    repo = os.path.realpath(HOME + "/repo")
    if not os.path.isdir(proj) or os.path.islink(proj) or os.path.realpath(proj) != proj or not proj.startswith(repo + "/"):
        prep_fail(f"the repository's script did not make the project folder {pap.get('dir')} inside the checkout")
    tcf = os.path.join(proj, "lean-toolchain")
    tc = open(tcf).read(200).strip() if os.path.isfile(tcf) and not os.path.islink(tcf) else None
    if tc != pap.get("toolchain"):
        prep_fail(f"the project the script made names toolchain {tc!r}, the plan {pap.get('toolchain')!r}: the plan needs a new reading")
    files, links, hits, truncated = [], [], [], False
    for root, dirs, fs in os.walk(proj):
        dirs[:] = sorted(d for d in dirs if not (root == proj and d in (".lake", ".git")))
        for fn in sorted(fs):
            pth = os.path.join(root, fn)
            rel = os.path.relpath(pth, proj)
            if os.path.islink(pth):
                links.append(dict(path=rel, target=os.readlink(pth)))
                continue
            if len(files) >= PROJECT_FILES_MAX:
                truncated = True
                continue
            files.append(dict(path=rel, sha256=sha256(pth), bytes=os.path.getsize(pth)))
            if fn.endswith(".lean"):
                code = lean_code_only(open(pth, encoding="utf-8", errors="replace").read())
                for k, line in enumerate(code.splitlines(), 1):
                    for word, rx in LEAN_SCAN:
                        if rx.search(line):
                            hits.append(dict(file=rel, line=k, word=word))
    listing = "\n".join(f"{f['sha256']}  {f['path']}" for f in files) + "\n"
    mods = []
    for mod, src in sorted((pap.get("module_sources") or {}).items()):
        sp, pp_ = os.path.join(repo, src), os.path.join(proj, *mod.split(".")) + ".lean"
        a = sha256(sp) if os.path.isfile(sp) and not os.path.islink(sp) else None
        b = sha256(pp_) if os.path.isfile(pp_) and not os.path.islink(pp_) else None
        mods.append(dict(module=mod, commit_file=src, commit_sha256=a, project_file=os.path.relpath(pp_, proj), project_sha256=b,
                         same=bool(a) and a == b))
    rec = dict(dir=pap.get("dir"), toolchain=tc, files=files, file_count=len(files), truncated=truncated, symlinks=links,
               listing_sha256=hashlib.sha256(listing.encode()).hexdigest(),
               lean_files=sum(1 for f in files if f["path"].endswith(".lean")),
               scan=dict(words=[w for w, _ in LEAN_SCAN], method="every .lean file of the folder outside .lake, comments and strings blanked",
                         hits=hits[:500], hit_count=len(hits), outcome="clean" if not hits else "hits"),
               module_sources=mods)
    result["project_after_prepare"] = rec
    if hits:
        result["notes"].append(f"the scan of the project the script made found {len(hits)} line(s) with "
                               + ", ".join(sorted({h['word'] for h in hits})) + " (project_after_prepare.scan): the row waits for a reading")
    save()


STATEMENT_EVAL = """import Lean
import {mod}
open Lean Elab Command Meta in
#eval show CommandElabM Unit from do
  let env ← getEnv
  for nm in [{names}] do
    IO.println s!"PAPEX-STATEMENT-BEGIN {{nm}}"
    match env.find? nm with
    | none => IO.println s!"PAPEX-STATEMENT-MISSING {{nm}}"
    | some ci =>
      let fmt ← liftTermElabM <| withOptions (fun o => o.setBool `pp.fullNames true) <| ppExpr ci.type
      IO.println s!"PAPEX-STATEMENT-TYPE {{fmt.pretty 100000}}"
      for c in ci.type.getUsedConstants do
        match env.getModuleIdxFor? c with
        | some i =>
          let mn := env.header.moduleNames[i]!
          let p ← try pure (toString (← findOLean mn)) catch _ => pure "?"
          IO.println s!"PAPEX-STATEMENT-CONST {{c}} {{mn}} {{p}}"
        | none => IO.println s!"PAPEX-STATEMENT-CONST {{c}} ? ?"
    IO.println s!"PAPEX-STATEMENT-END {{nm}}"
"""


def print_statements(proj, thms, benv, stk):
    """tr7, project_after_prepare only: each theorem's statement printed with full names (pp.fullNames), with the module
    and .olean of every constant its type uses; a constant whose .olean is the project's own build (.lake/build) is
    listed as a project constant (a generated module could define a name the statement then means)"""
    out = []
    groups = {}
    for t in thms:
        groups.setdefault(t.get("module") or "", []).append(t)
    build = os.path.realpath(os.path.join(proj, ".lake", "build")) + "/"
    for gi, (mod, ts) in enumerate(sorted(groups.items())):
        body = STATEMENT_EVAL.format(mod=mod, names=", ".join("`" + t["name"] for t in ts))
        body += "".join(f"set_option pp.fullNames true in\n#check @{t['name']}\n" for t in ts)
        f = os.path.join(HOME, "tmp", f"PapexStatement{gi}.lean")
        open(f, "w").write(body)
        sh(["chown", f"{USER}:{USER}", f])
        a = Step(f"print-statement-{gi}", ["lake", "env", "lean", f], proj, LIM["axioms"], env=benv, extra_props=stk).run()
        lines = read_log(a.log)
        for t in ts:
            nm, cur, typ, consts, seen = t["name"], False, [], [], False
            for l in lines:
                l = l.rstrip("\n")
                if l == f"PAPEX-STATEMENT-BEGIN {nm}":
                    cur, seen = True, True
                    continue
                if not cur:
                    continue
                if l == f"PAPEX-STATEMENT-END {nm}":
                    break
                m = re.match(r"PAPEX-STATEMENT-CONST (\S+) (\S+) (.+)$", l)
                if m:
                    op = m.group(3)
                    consts.append(dict(name=m.group(1), module=m.group(2), project=os.path.realpath(op).startswith(build) if op != "?" else None))
                elif l.startswith("PAPEX-STATEMENT-TYPE "):
                    typ.append(l[len("PAPEX-STATEMENT-TYPE "):])
                elif typ and not consts:
                    typ.append(l)
            printed = "\n".join(typ) if typ else None
            out.append(dict(theorem=nm, module=mod, printed_full_names=printed, constants=consts,
                            project_constants=sorted(c["name"] for c in consts if c["project"]),
                            unknown_origin=sorted(c["name"] for c in consts if c["project"] is None),
                            outcome=("printed" if printed and a.rc == 0 else "not_printed"),
                            command=a.command, exit_code=a.rc, log=os.path.relpath(a.log, OUT), log_sha256=a.log_sha256,
                            file=body, found=seen))
        save()
    result["statement_full_names"] = out
    save()


WRAPPER_UPDATE_S = 3600
WRAP_ROOT = re.compile(r"[A-Z][A-Za-z0-9_]*")


def wrapper_project(proj, w):
    """tr7: Papex's own project file around the author's unchanged loose Lean files (plan["wrapper_project"]). The text is
    built here from the plan's checked fields only. Any refusal or a Lake change to the written files stops the job
    (runner_stop): the wrapper is Papex's, so its failure is never the claim's.
    22 Dec 2026: mathlib_rev null = core Lean only: the author's own lean-toolchain is kept (it must be the plan's), Papex
    writes lakefile.toml alone, there is no `lake update`, and every import must be another root or Lean's own library."""
    repo = os.path.realpath(HOME + "/repo")
    tc, rev, roots = str(w.get("toolchain") or ""), str(w.get("mathlib_rev") or ""), list(w.get("roots") or [])
    core = "mathlib_rev" in w and w["mathlib_rev"] is None
    if not (re.fullmatch(r"leanprover/lean4:v\d+\.\d+\.\d+(-rc\d+)?", tc) and (core or re.fullmatch(r"[0-9a-f]{40}", rev)) and roots
            and all(WRAP_ROOT.fullmatch(r) for r in roots)):
        prep_fail("wrapper_project fields not accepted")
    if not os.path.isdir(proj) or os.path.islink(proj) or os.path.realpath(proj) != proj or not proj.startswith(repo + "/"):
        prep_fail(f"the wrapper folder {w.get('dir')} is not a folder of the checkout")
    for root, dirs, fs in os.walk(repo):
        dirs[:] = [d for d in dirs if d != ".git"]
        bad = [f for f in fs if re.fullmatch(r"lakefile\.(lean|toml)|lake-manifest\.json" + ("" if core else "|lean-toolchain"), f)]
        if bad:
            prep_fail(f"the checkout has {os.path.relpath(os.path.join(root, bad[0]), repo)}: a wrapper is for loose files only")
    src = {}
    for r in roots:
        f = os.path.join(proj, r + ".lean")
        if not os.path.isfile(f) or os.path.islink(f):
            prep_fail(f"the wrapper's root {r}.lean is not a file of the checkout")
        src[r + ".lean"] = sha256(f)
    if core:
        f = os.path.join(proj, "lean-toolchain")
        if not os.path.isfile(f) or os.path.islink(f) or open(f).read(200).strip() != tc:
            prep_fail(f"{w.get('dir')}/lean-toolchain is not the wrapper's toolchain {tc}")
        src["lean-toolchain"] = sha256(f)
        for r in roots:
            text = re.sub(r"/-.*?-/|--[^\n]*", " ", open(os.path.join(proj, r + ".lean"), encoding="utf-8").read(), flags=re.S)
            for i in re.findall(r"^\s*(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?(\S+)", text, re.M):
                if i not in roots and i.split(".")[0] not in ("Init", "Std", "Lean"):
                    prep_fail(f"{r}.lean imports {i}: not a root of the wrapper and not Lean's own library")
    files = {"lean-toolchain": tc + "\n",
             "lakefile.toml": ('# written by the Papex runner around the repository\'s unchanged Lean files (plan wrapper_project)\n'
                               'name = "papex_wrapper"\n\n[[require]]\nname = "mathlib"\n'
                               'git = "https://github.com/leanprover-community/mathlib4.git"\n'
                               f'rev = "{rev}"\n\n[[lean_lib]]\nname = "PapexWrapper"\nroots = [' + ", ".join(f'"{r}"' for r in roots) + ']\n')}
    if core:
        files = {"lakefile.toml": ('# written by the Papex runner around the repository\'s unchanged Lean files (plan wrapper_project)\n'
                                   'name = "papex_wrapper"\n\n[[lean_lib]]\nname = "PapexWrapper"\nroots = ['
                                   + ", ".join(f'"{r}"' for r in roots) + ']\n')}
    written = {}
    for fn, text in files.items():
        f = os.path.join(proj, fn)
        with open(f, "x") as fh:
            fh.write(text)
        sh(["chown", f"{USER}:{USER}", f])
        written[fn] = dict(sha256=sha256(f), text=text)
    rec = dict(dir=w.get("dir"), source=w.get("source"), source_line=w.get("source_line"), toolchain=tc, mathlib_rev=None if core else rev, roots=roots,
               written_by_papex=written, author_files_before=src,
               note=f"Papex wrote {' and '.join(files)}; the author's files are not changed")
    result["wrapper_project"] = rec
    save()
    if core:
        result["notes"].append(f"Papex wrote lakefile.toml (no Mathlib, lean_lib roots {', '.join(roots)}) around the repository's "
                               f"unchanged files in {w.get('dir')}; the toolchain is the folder's own lean-toolchain ({tc})")
        save()
        return
    # 19 Dec 2026 (afac87f4): the job user has no `lake` before a toolchain is installed; here the wrapper's `lake update`
    # is the first Lean command of the job, ahead of read_toolchain(), so the wrapper's own toolchain goes in first
    install_toolchain(tc)
    s = Step("wrapper-update", ["lake", "update"], proj, WRAPPER_UPDATE_S, env={"_TCBIN": ""}).run()
    rec["lake_update"] = dict(command="lake update", exit_code=s.rc, wall_s=s.seconds, killed=s.killed, stopped_by_runner=s.stopped_by_runner,
                              log=os.path.relpath(s.log, OUT), log_sha256=s.log_sha256)
    save()
    if s.rc != 0 or s.killed or s.stopped_by_runner:
        prep_fail(f"`lake update` of Papex's wrapper project did not finish (exit {s.rc}): the build was not run")
    changed = [fn for fn in files if sha256(os.path.join(proj, fn)) != written[fn]["sha256"]]
    if changed:
        prep_fail(f"`lake update` changed Papex's {', '.join(changed)}: the wrapper is not the one the plan names")
    try:
        man = json.load(open(os.path.join(proj, "lake-manifest.json")))
        mrev = next(p_.get("rev") for p_ in man.get("packages", []) if p_.get("name", "").lower() == "mathlib")
    except Exception:
        mrev = None
    rec["manifest"] = dict(mathlib_rev=mrev, sha256=sha256(os.path.join(proj, "lake-manifest.json")) if mrev else None)
    if mrev != rev:
        prep_fail(f"Lake resolved Mathlib {str(mrev)[:12]}, the wrapper names {rev[:12]}")
    result["notes"].append(f"Papex wrote lean-toolchain ({tc}) and lakefile.toml (Mathlib {rev[:12]}, lean_lib roots "
                           f"{', '.join(roots)}) around the repository's unchanged files in {w.get('dir')}, as {w.get('source')} names them")
    save()


def wrapper_after_build(proj):
    """tr7: the author's files after the build, byte for byte (publish.py holds the row otherwise)"""
    rec = result.get("wrapper_project")
    if not rec:
        return
    after = {fn: (sha256(os.path.join(proj, fn)) if os.path.isfile(os.path.join(proj, fn)) else None) for fn in rec["author_files_before"]}
    rec["author_files_after"] = after
    rec["author_files_unchanged"] = after == rec["author_files_before"]
    save()


def recipe_build_axioms():
    setup_source()
    pap = plan.get("project_after_prepare")
    if pap:
        if plan.get("cls") != "B" or not plan.get("hand_plan") or plan["hand_plan"].get("auto"):
            raise Fatal("project_after_prepare from a person's class-B hand plan (trigger/hand/) only")
        prepare_steps(HOME + "/repo", then="the build", when="before_project")
    proj = project_path()
    if pap:
        project_after_prepare(proj, pap)
    if plan.get("wrapper_project"):
        if plan.get("cls") != "B" or not plan.get("hand_plan") or plan["hand_plan"].get("auto") or pap:
            raise Fatal("wrapper_project from a person's class-B hand plan (trigger/hand/) only")
        wrapper_project(proj, plan["wrapper_project"])
    tc, tcdir = read_toolchain(proj)
    result["tools"] = dict(lean=result.get("lean_version"), method="`lake build`, then `#print axioms` in a file importing the theorem's module, run with `lake env lean`")
    stk = stack_props()
    benv = dict({"_TCBIN": ""}, **build_env())
    prepare_steps(proj, then="the build")        # tr5: a hand plan's prepare steps (the repository's own script) first
    cache_get(proj, tcdir + "/bin")
    prepare_steps(proj, then="the build", when="after_cache")   # tr6: a script the hand plan places after the cache step
    targets = plan.get("build_targets") or []
    pre = plan.get("prebuild")
    if pre:
        # the repository's own documented build script, run as the job user from the repository root
        ps = Step("prebuild", pre["argv"], os.path.normpath(os.path.join(HOME, "repo", pre.get("cwd", "."))), LIM["build"], env={"_TCBIN": ""}).run()
        plines = read_log(ps.log)
        result["prebuild"] = dict(command=ps.command, why=pre.get("why"), exit_code=ps.rc, wall_s=ps.seconds, killed_by_runner=ps.killed,
                                  systemd=ps.systemd, peak_rss_kb_per_process=ps.rec["peak_rss_kb_per_process"][:6],
                                  log=os.path.relpath(ps.log, OUT), log_sha256=ps.log_sha256)
        save()
        if ps.rc != 0 or ps.killed:
            result["build"] = dict(outcome="build_failed", command=ps.command, exit_code=ps.rc, killed_by_runner=ps.killed, systemd=ps.systemd,
                                   failure_line=build_failure_line(ps, plines), log=os.path.relpath(ps.log, OUT), log_sha256=ps.log_sha256)
            result["axioms"] = dict(outcome="not_run", reason="build_failed")
            return
    penv = build_panic_env(benv)
    s = Step("build", ["lake", "build"] + targets, proj, LIM["build"], env=penv, extra_props=stk).run()
    lines = read_log(s.log)
    count_panics(s, lines)
    sorry_warn = sum(1 for l in lines if "declaration uses 'sorry'" in l)
    ok = s.rc == 0 and not s.killed
    result["build"] = dict(outcome="built" if ok else "build_failed", command="lake build" + (" " + " ".join(targets) if targets else ""),
                           exit_code=s.rc, wall_s=s.seconds, killed_by_runner=s.killed, systemd=s.systemd,
                           warnings_declaration_uses_sorry=sorry_warn,
                           failure_line=None if ok else build_failure_line(s, lines),
                           peak_rss_kb_per_process=s.rec["peak_rss_kb_per_process"][:6], log=os.path.relpath(s.log, OUT), log_sha256=s.log_sha256)
    save()
    thms = plan.get("theorems") or []
    mods = sorted({t["module"] for t in thms if t.get("module")})
    bmods = [m for m in mods if "«" not in m]
    if any("«" in m for m in mods):
        result["notes"].append("modules whose names need «» quoting were not passed to `lake build` on the command line; "
                               "the default build and the import in the axioms file cover them")
    if ok and bmods:
        s2 = Step("build-modules", ["lake", "build"] + bmods, proj, LIM["build"], env=penv, extra_props=stk).run()
        count_panics(s2, read_log(s2.log))
        result["build"]["modules_build"] = dict(command="lake build " + " ".join(bmods), exit_code=s2.rc, wall_s=s2.seconds,
                                                killed_by_runner=s2.killed, log=os.path.relpath(s2.log, OUT), log_sha256=s2.log_sha256,
                                                note="builds the module(s) holding the theorem(s), in case the default targets do not include them")
        if s2.rc != 0:
            result["build"]["outcome"] = "build_failed"
            result["build"]["failure_line"] = next((l.strip()[:400] for l in reversed(read_log(s2.log)) if re.search(r"error", l, re.I)), "")
        save()
    # the repository's own documented checking commands (Lean only: argv starting with lake or lean)
    rc_out = []
    for i, argv in enumerate(plan.get("repo_commands") or []):
        if not argv or argv[0] not in ("lake", "lean"):
            rc_out.append(dict(command=argv, outcome="not_run", reason="only lake/lean commands are run by this runner"))
            continue
        if not ok:
            rc_out.append(dict(command=" ".join(argv), outcome="not_run", reason="build_failed"))
            continue
        renv = {k: str(v) for k, v in (plan.get("repo_env") or {}).items() if re.fullmatch(r"[A-Z_][A-Z0-9_]*", k) and k not in ("PATH", "HOME", "USER")}
        c = Step(f"repo-cmd-{i}", argv, proj, LIM["build"], env=dict(benv, **renv),
                 extra_props=(["LimitSTACK=infinity"] if plan.get("repo_stack_unlimited") else stk)).run()
        lines = read_log(c.log)
        joined = " ".join(l.strip() for l in lines)
        deps = re.findall(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", joined)
        rc_out.append(dict(command=c.command, env_set=renv or None, stack_unlimited=bool(plan.get("repo_stack_unlimited")),
                           exit_code=c.rc, wall_s=c.seconds, killed_by_runner=c.killed,
                           print_axioms_lines=[dict(theorem=n, axioms=[x.strip() for x in a.split(",") if x.strip()]) for n, a in deps][:400],
                           error_lines=[l.strip()[:300] for l in lines if re.search(r"\berror\b", l)][:20],
                           log=os.path.relpath(c.log, OUT), log_sha256=c.log_sha256))
    result["repo_commands"] = rc_out
    save()
    if not thms:
        result["axioms"] = dict(outcome="not_run", reason="theorem not identified", detail=plan.get("theorem_note"))
        return
    # one file per module: two modules may declare the same name, so they are never imported together
    groups = {}
    for t in thms:
        groups.setdefault(t.get("module") or "", []).append(t)
    runs, outs = [], {}
    for gi, (mod, ts) in enumerate(sorted(groups.items())):
        body = (f"import {mod}\n" if mod else "") + "\n" + "".join(f"#print axioms {t['name']}\n" for t in ts)
        f = os.path.join(HOME, "tmp", f"PapexAxioms{gi}.lean")
        open(f, "w").write(body)
        sh(["chown", f"{USER}:{USER}", f])
        a = Step(f"print-axioms-{gi}", ["lake", "env", "lean", f], proj, LIM["axioms"], env=benv, extra_props=stk).run()
        outs[mod] = read_log(a.log)
        runs.append(dict(module=mod, file=body, command=a.command, exit_code=a.rc, wall_s=a.seconds, killed_by_runner=a.killed,
                         log=os.path.relpath(a.log, OUT), log_sha256=a.log_sha256))
        save()
    per = []
    for t in thms:
        out = outs.get(t.get("module") or "", [])
        nm = t["name"]
        # depends-on lists wrap over several lines, so the log is read as one joined text
        joined = " ".join(l.strip() for l in out)
        m = re.search(r"'" + re.escape(nm) + r"' (depends on axioms: \[[^\]]*\]|does not depend on any axioms)", joined)
        ln = m.group(0) if m else None
        if ln is None:
            err = next((l.strip()[:300] for l in out if "error" in l and (nm.split(".")[-1] in l or "unknown" in l)), None)
            per.append(dict(theorem=nm, module=t.get("module"), outcome="not_run", reason="no `#print axioms` line for this name" + (f"; Lean said: {err}" if err else ""), line=None))
            continue
        axs = [] if "does not depend on any axioms" in ln else [x.strip() for x in re.search(r"\[([^\]]*)\]", ln).group(1).split(",") if x.strip()]
        extra = [x for x in axs if x not in STD_AXIOMS]
        per.append(dict(theorem=nm, module=t.get("module"), axioms=axs, sorryAx="sorryAx" in axs,
                        outside_standard_three=[x for x in extra], line=ln[:600],
                        outcome=("only standard axioms" if not extra else "axioms outside propext / Quot.sound / Classical.choice: " + ", ".join(extra))))
    if pap and result["build"].get("outcome") == "built":
        print_statements(proj, thms, benv, stk)
    wrapper_after_build(proj)
    result["axioms"] = dict(method="per module: `lake env lean PapexAxiomsN.lean` in the project; the file imports that module and runs "
                                   "`#print axioms` on the theorem(s); the listing runs inside the repository's own Lean environment "
                                   "(not an adversarial check)",
                            runs=runs, theorems=per, theorem_source=plan.get("theorem_note"))
    if CUR and result["build"].get("outcome") == "built":
        current_pass_B(proj, tc, tcdir, thms)


# ---------------------------------------------------------------- tr1/tr2: pass 3, current checkers
CUR = plan.get("current_checkers") or None
STD3 = ["propext", "Quot.sound", "Classical.choice"]
BUNDLED = ("leanchecker-paranoid", "lean4lean", "nanoda_bin", "con-leche", "con-ron")
KMSG = re.compile(r"(\(kernel\)|while replaying declaration|kernel exception)")
NOT_A_TYPE_ERROR = re.compile(r"(stack overflow|out of memory|Killed|signal|deep recursion|maximum recursion)", re.I)
# the binary behind each kernel name in `lake comparator` / `lake check` logs (Lake Check.lean bundledKernels and
# runBuiltinKernel: "Lean default" is `leanchecker --silent`, "Lean paranoid" is `leanchecker-paranoid --silent`)
KERNEL_BIN = {"Lean default": "leanchecker", "Lean paranoid": "leanchecker-paranoid", "lean4lean": "lean4lean", "nanoda": "nanoda_bin",
              "con-leche": "con-leche", "con-ron": "con-ron"}

# ---- tr2 / tr3: what a checker printed. These PRINTED_* constants and the printed_* functions use `re` only: the
# row step reads them out of this file (ast) to read records written before tr2 from their logs, so the box and the
# row step use the same words. The rule: a failure printed from the checker's own type-check code is a refusal
# (PRINTED_TYPE_ERROR: a kernel type error; PRINTED_DEFEQ: nanoda's def_eq assertion); any other failure is a crash.
PRINTED_TYPE_ERROR = re.compile(r"(\(kernel\)|while replaying declaration|kernel exception|\btype mismatch\b)")
PRINTED_DEFEQ = re.compile(r"assertion failed: self\.def_eq\(u, v\)")
PRINTED_CRASH = re.compile(r"(^PANIC\b|panicked (at|while)|has overflowed its stack|Segmentation fault|core dumped|"
                           r"memory allocation of \S+ bytes failed|killed by signal)", re.I)
PRINTED_SKIP = re.compile(r"^(\S+\(\+0x[0-9a-f]+\) \[0x[0-9a-f]+\]|backtrace:|note: run with `RUST_BACKTRACE.*|Running .+ kernel on solution\.?|"
                          r".+ kernel (accepts|rejects|rejected) the solution|error: .+ exited with -?\d+|Error while interacting with .+|"
                          r"#.*|Running as unit: .+|Finished with result: .+|Main processes terminated with: .+|Service runtime: .+|"
                          r"CPU time consumed: .+|Memory (swap )?peak: .+|IO bytes (read|written): .+|IP traffic (received|sent): .+)$")
PRINTED_DECLS = re.compile(r"\b(?:checked|accepted) (\d+) declarations\b")


def printed_segment(lines, name):
    """the lines one checker printed in a `lake comparator` / `lake check` log (after "Running NAME kernel on solution",
    up to its verdict line or the next kernel's start) and its verdict line (None if none)"""
    seg, on, verdict = [], False, None
    for l in lines:
        t = l.strip()
        if not on:
            on = t in (f"Running {name} kernel on solution", f"Running {name} kernel on solution.")
            continue
        if re.match(r"^" + re.escape(name) + r" kernel (accepts|rejects|rejected) the solution", t):
            verdict = t
            break
        if re.match(r"^Running .+ kernel on solution", t):
            break
        seg.append(t)
    return seg, verdict


def printed_of(seg, verdict, exit_status=None, rc=None):
    """what a checker printed, in fixed words, without interpretation: accepted | refused: type error | refused: def_eq
    assertion | refused: no message | crashed | no verdict. verdict: the log's verdict line; for a direct run (no verdict
    line) rc is its exit code (None if it was killed or stopped). The rule: a failure printed from the checker's own
    type-check code is a refusal (a kernel type error; nanoda's def_eq assertion, which Rust prints as a panic and which
    names no declaration); any other failure is a crash (a panic elsewhere, a signal). exit_status (process accounting)
    'killed by signal N' counts as a crash when the log has no type-check message. "refused: no message": a refusal
    line or a non-zero exit with no type-check and no crash line (Lean's checkers under --silent); not a refusal under
    the rule, and its other lines are in the notes."""
    msgs = [t for t in seg if t and not PRINTED_SKIP.match(t)]
    te = [t for t in msgs if PRINTED_TYPE_ERROR.search(t)]
    de = [t for t in msgs if PRINTED_DEFEQ.search(t)]
    cr = [t for t in msgs if PRINTED_CRASH.search(t)]
    sig = bool(exit_status and "signal" in exit_status)
    accepted = bool(verdict and " accepts " in verdict) or (verdict is None and rc == 0)
    refused = bool(verdict and not accepted) or (verdict is None and rc not in (None, 0))
    if accepted:
        cls = "accepted"
    elif te:
        cls = "refused: type error"
    elif de:
        cls = "refused: def_eq assertion"
    elif cr or sig:
        cls = "crashed"
    elif refused:
        cls = "refused: no message"
    else:
        cls = "no verdict"
    msg = " | ".join(dict.fromkeys(te + de + cr))[:400] if cls in ("refused: type error", "refused: def_eq assertion", "crashed") else ""
    return {"class": cls, "message": msg or None, "verdict_line": verdict, "exit_status": exit_status}


def printed_notes(seg):
    """the checker's other printed lines (notes, as printed) and the declaration count it printed (the last one)"""
    notes = [t[:300] for t in seg if t and not PRINTED_SKIP.match(t) and not PRINTED_TYPE_ERROR.search(t) and not PRINTED_DEFEQ.search(t)
             and not PRINTED_CRASH.search(t)]
    n = [int(x) for t in seg for x in PRINTED_DECLS.findall(t)]
    return notes[:8], (n[-1] if n else None)


def exit_status_of(step, binname):
    """the first process of this binary in the step's process-accounting list: its status text ('exit 1', 'killed by signal 6')"""
    comm = binname[:15]
    for x in (step.rec or {}).get("process_exit_status") or []:
        if x.split(" ", 1)[0] == comm:
            m = re.search(r"status=\[([^\]]*)\]", x)
            return m.group(1) if m else None
    return None


def inference_source(kind, path, read_at):
    """tr2: the source the statement-match / axiom-check inference rests on, the tag or commit it was read at, the
    copy's SHA-256 and the lines located in that copy. kind "lake": Lake's src/lake/Lake/CLI/Check.lean (the toolchain
    ships it under src/lean/lake/); "standalone": leanprover/comparator's Main.lean (built under /opt/chk1/bin)."""
    name = "Lake's src/lake/Lake/CLI/Check.lean" if kind == "lake" else "Comparator's Main.lean"
    at = f"at {read_at}" if kind == "lake" else f"at commit {(read_at or '?')[:10]}"
    out = dict(kind=kind, file=name, read_at=read_at, copy=path, sha256=None, lines={}, located=False)
    try:
        text = open(path, encoding="utf-8", errors="replace").read().splitlines()
        out["sha256"] = sha256(path)
    except Exception as e:
        out["short"] = f"source: {name} {at}, not readable on the box ({str(e)[:80]})"
        return out

    def find(rx, start=0):
        return next((i + 1 for i in range(start, len(text)) if re.search(rx, text[i])), None)

    L = out["lines"]
    L["compareAt"] = find(r"ofExcept.*\bcompareAt\b")
    L["checkAxioms"] = find(r"ofExcept.*\bcheckAxioms\b")
    L["running_line"] = find(r'"Running .*kernel on solution')
    if kind == "lake":
        L["verifyCompare_call"] = find(r"^\s*verifyCompare\s*$")
        L["runKernels_call"] = find(r"^\s*runKernels\s+solutionExportPath")
        L["checkProject_runKernels"] = find(r"^\s*runKernels\s+exportPath")
        L["checkUsedAxioms_call"] = find(r"^\s*checkUsedAxioms\s+exported")
        ok = all(L.get(k) for k in ("compareAt", "checkAxioms", "running_line", "verifyCompare_call", "runKernels_call")) \
            and L["compareAt"] < L["checkAxioms"] and L["verifyCompare_call"] < L["runKernels_call"]
        where = (f"verifyCompare (:{L['verifyCompare_call']}) before runKernels (:{L['runKernels_call']}); verifyCompare runs "
                 f"compareAt (:{L['compareAt']}), then checkAxioms (:{L['checkAxioms']}), each through IO.ofExcept, so a failure stops "
                 f"the run; 'Running … kernel on solution' is printed at :{L['running_line']}")
        if L.get("checkProject_runKernels") and L.get("checkUsedAxioms_call"):
            out["short_check"] = (f"{name} {at}: checkProject runs runKernels (:{L['checkProject_runKernels']}), then "
                                  f"checkUsedAxioms (:{L['checkUsedAxioms_call']}); it has no compareAt")
    else:
        L["first_kernel_call"] = find(r"^(?!\s*(?:private |partial |protected )*def ).*\b(runKernels|runKernel|runNanoda|runExternalKernel|runBuiltinKernel)\b",
                                      L.get("checkAxioms") or 0)
        ok = all(L.get(k) for k in ("compareAt", "checkAxioms", "running_line", "first_kernel_call")) \
            and L["compareAt"] < L["checkAxioms"] < L["first_kernel_call"]
        where = (f"compareAt (:{L['compareAt']}), then checkAxioms (:{L['checkAxioms']}), each through IO.ofExcept, before the "
                 f"first kernel call (:{L['first_kernel_call']}); 'Running … kernel on solution' is printed at :{L['running_line']}")
    out["located"] = bool(ok)
    out["short"] = f"source: {name} {at}, " + (where if ok else "the runner did not locate compareAt / checkAxioms / the kernel start in this copy")
    return out


def lake_check_fields(p, s, origin, ver, src):
    """tr2: a `lake check` step (C1 of class B, C2, C3) compares no statement and does not read the config's permitted
    axioms; after its kernels it prints the axioms the export refers to. Sets the step's fields and axiom_list."""
    lines = read_log(s.log)
    p.update(statement_match="not_applicable",
             statement_match_line=("not applicable: `lake check` compares no statement; it replays the export with the kernels, then "
                                   "lists the axioms (" + ((src or {}).get("short_check") or "Lake Check.lean checkProject") + ")"),
             axiom_check="not_applicable",
             axiom_check_line=("not applicable: `lake check` does not read the config's permitted_axioms; after the kernels it prints "
                               "the axioms the export refers to and refuses any beyond propext, Classical.choice, Quot.sound (axiom_list)"))
    uses = next((l.strip() for l in lines if re.match(r"^Uses (no axioms|axioms: )", l.strip())), None)
    refused = [l.strip()[:300] for l in lines if re.search(r"Axiom '[^']+' is not permitted; it is used by", l)]
    kk = p.get("kernels") or {}
    every = bool(kk) and all(v.get("line") for v in kk.values()) and "Lean default" in kk
    if uses:
        axs = [] if uses.startswith("Uses no axioms") else [a.strip() for a in uses.split(":", 1)[1].split(",") if a.strip()]
        al = dict(outcome="printed", line=uses, axioms=axs, beyond_standard=[a for a in axs if a not in STD3], refused_lines=refused or None,
                  what=("the axioms some constant in the export refers to (Lake Check/Axioms.lean usedAxioms), as printed; "
                        "not a list of the theorem's own dependencies"))
    elif every and any(v.get("outcome") != "accepts" for v in kk.values()):
        al = dict(outcome="not_printed", reason="a kernel did not accept, and lake check lists the axioms only after every kernel accepted "
                                                "(runKernels throws before checkUsedAxioms)")
    elif every and s.stopped_by_runner:
        al = dict(outcome="not_printed", reason=f"the run was ended after its last kernel line, before lake check printed the axiom list ({s.killed})")
        cmd = "lake check --paranoid" if origin in ("C2", "C3") else "lake check"
        result["deviations"].append(f"the step limit ended `{cmd}` ({origin}, Lean {ver}) after its last kernel line, "
                                    f"before it printed the axiom list; the kernel answers are kept")
    elif s.stopped_by_runner:
        al = dict(outcome="not_printed", reason=f"the run was ended before every kernel had answered ({s.killed})")
    else:
        al = dict(outcome="not_printed", reason=f"no 'Uses …' line in the log (exit {s.rc})")
    p["axiom_list"] = al
    return al


def lean_version_of(tcdir):
    out = sh([tcdir + "/bin/lean", "--version"]).stdout.strip()
    m = re.search(r"version ([0-9][^,\s]*)", out)
    return (m.group(1) if m else "?"), out


def has_paranoid(tcbin, cmd):
    r = sh([tcbin + "/lake", "help", cmd])
    return r.returncode == 0 and "--paranoid" in (r.stdout + r.stderr)


def toolchain_checkers(tcdir, ver):
    """the checkers a toolchain bundles: path, SHA-256 and the pin the plan's current_checkers knows for that version"""
    pins = ((CUR or {}).get("bundles") or {}).get(ver, {})
    out = {}
    for b in ("leanchecker", "leanexport") + BUNDLED:
        p = os.path.join(tcdir, "bin", b)
        key = {"nanoda_bin": "nanoda"}.get(b, b)
        out[b] = dict(path=p, present=os.path.exists(p), sha256=sha256(p) if os.path.exists(p) else None, pin=pins.get(key))
    return out


def primitive_targets(src):
    """the names of `def primitiveTargets` in a Comparator source (core Lake's Check.lean or comparator's Main.lean)"""
    try:
        text = open(src).read()
    except Exception:
        return []
    m = re.search(r"def primitiveTargets.*?#\[(.*?)\]", text, re.S)
    if not m:
        return []
    body = re.sub(r"/-.*?-/", " ", m.group(1), flags=re.S)
    body = re.sub(r"--[^\n]*", " ", body)
    return list(dict.fromkeys(re.findall(r"``([A-Za-z_][\w.']*)", body)))


def cur_dir(sub):
    d = os.path.join(HOME, "cur", sub)
    os.makedirs(d, exist_ok=True)
    sh(["chown", "-R", f"{USER}:{USER}", os.path.join(HOME, "cur")])
    return d


def current_setup(tc, tcdir):
    """install the pinned current toolchain and find the pinned current nanoda; None (and the reason in the result) if not"""
    rec = dict(rule=CUR.get("rule"), pins=dict(lean=CUR.get("lean"), nanoda=CUR.get("nanoda")), project_toolchain=tc,
               project_lean_version=result.get("lean_version"), entries=[], kernels=[])
    result["current_checkers"] = rec
    try:
        ctc = CUR["lean"]["toolchain"]
        cdir = install_toolchain(ctc)
        cver, cfull = lean_version_of(cdir)
        pver, _ = lean_version_of(tcdir)
        rec.update(toolchain=ctc, lean_version=cfull, version=cver, project_version=pver,
                   checkers=toolchain_checkers(cdir, cver), project_checkers=toolchain_checkers(tcdir, pver))
        if CUR["lean"].get("version") and cver != CUR["lean"]["version"]:
            raise Fatal(f"the installed current toolchain says Lean {cver}, the pin says {CUR['lean']['version']}")
        n = CUR["nanoda"]
        if n["commit"] == NANODA_NEW_ID["commit"]:
            nb = NANODA_NEW
        else:
            nb = build_tool_nanoda(dict(commit=n["commit"], repo=n.get("repo")))
        rec["nanoda"] = dict(repo=n.get("repo"), commit=n["commit"], binary=nb, sha256=sha256(nb), reads_export_format=n.get("reads_export_format"))
        rec["paranoid_current"] = dict(comparator=has_paranoid(cdir + "/bin", "comparator"), check=has_paranoid(cdir + "/bin", "check"))
        rec["paranoid_project"] = dict(comparator=has_paranoid(tcdir + "/bin", "comparator"), check=has_paranoid(tcdir + "/bin", "check"))
        save()
        return dict(tc=ctc, dir=cdir, bin=cdir + "/bin", ver=cver, pver=pver, nanoda=nb)
    except BaseException as e:          # install_toolchain raises SystemExit
        rec["runner_failure"] = f"the current checkers could not be set up: {str(e)[:300]}"
        save()
        return None


def project_exporter(tc, tcdir, tools):
    le = os.path.join(tcdir, "bin", "leanexport")
    if os.path.exists(le):
        return dict(kind="leanexport of the project's toolchain", binary=le, sha256=sha256(le), toolchain=tc), None
    t = (tools or {}).get("lean4export")
    if isinstance(t, dict) and t.get("binary"):
        return dict(kind="lean4export built for the project's toolchain (the one pass 1 used)",
                    **{k: t.get(k) for k in ("repo", "commit", "tag", "binary", "sha256")}, toolchain=tc), None
    pin = plan.get("current_checkers_lean4export")
    if not pin:
        return None, f"no exporter for {tc}: the toolchain has no leanexport and the plan names no lean4export tag for it"
    try:
        b = build_tool_lean4export(pin, tc)
    except Fatal as e:
        return None, str(e)
    return dict(kind="lean4export built for the project's toolchain", **{k: b.get(k) for k in ("repo", "commit", "tag", "binary", "sha256")}, toolchain=tc), None


def export_step(label, exporter, proj, tcbin, module, targets):
    d = cur_dir("exports")
    out = os.path.join(d, f"{label}.export")
    argv = ["bash", "-c", 'exec "$@" > "$CUR_OUT"', "export", "lake", "env", exporter["binary"], module, "--"] + list(targets)
    s = Step(f"cur-export-{label}", argv, proj, LIM["export"], env={"_TCBIN": tcbin, "CUR_OUT": out}).run()
    lines = read_log(s.log)
    ok = s.rc == 0 and os.path.isfile(out) and os.path.getsize(out) > 0
    rec = dict(module=module, n_targets=len(targets), exporter=exporter["kind"], exit_code=s.rc, wall_s=s.seconds,
               log=os.path.relpath(s.log, OUT), log_sha256=s.log_sha256)
    if ok:
        with open(out, "rb") as f:
            first = f.readline(600).decode("utf-8", "replace").strip()
        fm = re.search(r'"version"\s*:\s*"([0-9][0-9.]*)"', first)
        rec.update(path=out, bytes=os.path.getsize(out), sha256=sha256(out), first_line=first[:300], format=fm.group(1) if fm else None)
    elif ended_by_kill(s):
        rec["failure"] = kill_reason(s)
    else:
        rec["failure"] = next((l.strip()[:300] for l in reversed(lines) if re.search(r"(error|unknown|uncaught|panic)", l, re.I)),
                              (lines[-1] if lines else "")[:300]) or f"exit {s.rc}"
    return ok, rec


def kernel_display(k, ver, pins, bundle):
    if k == "Lean default":
        return f"Lean {ver} kernel"
    if k == "Lean paranoid":
        return f"Lean {ver} paranoid kernel (leanchecker-paranoid)"
    if k == "nanoda" and bundle:
        return f"nanoda {pins.get('nanoda') or '(pin unknown)'} (Lean {ver} bundle)"
    if k in ("con-leche", "con-ron", "lean4lean") and bundle:
        p = pins.get(k)
        return f"{k}{' ' + p if p and k != 'lean4lean' else ''} (Lean {ver} bundle)"
    return f"{k} (via Lean {ver}'s lake)"


def apply_rule(kv, ver, pver):
    """a checker of another toolchain than the project's: a non-acceptance is no_answer with its message, and flagged"""
    kv = dict(kv)
    if kv.get("outcome") not in ("accepts", "not_run"):
        kv["needs_look"] = True
    if ver != pver and kv.get("outcome") == "rejects":
        msg = kv.get("kernel_message") or kv.get("line") or ""
        kv.update(outcome="no_answer", rejection_message=msg[:600],
                  reason=(f"did not accept the export made by the project's toolchain (Lean {pver}); an export from another toolchain "
                          f"can fail for version reasons, so this is not counted as a rejection (its message is in rejection_message)"))
    return kv


def lean_unsilenced(tag, cbin, export_path, wdir, exe="leanchecker"):
    """exe (leanchecker, or tr2: leanchecker-paranoid) once more on the same export, directly, without --silent, so a
    rejection carries the kernel's own words"""
    s = Step(f"cur-{tag}-{'lean' if exe == 'leanchecker' else 'paranoid'}-unsilenced", [cbin + "/" + exe, "--from-export", export_path], wdir,
             LIM["kernel3"] + 300, env={"_TCBIN": cbin}).run()
    lines = read_log(s.log)
    km = [l.strip() for l in lines if KMSG.search(l)]
    if s.rc == 0:
        out = dict(outcome="accepts", reason=None)
    elif km and not NOT_A_TYPE_ERROR.search(" ".join(km)):
        out = dict(outcome="rejects", kernel_message=" | ".join(dict.fromkeys(km))[:600])
    elif ended_by_kill(s):
        out = dict(outcome="no_answer", reason=kill_reason(s))
    else:
        out = dict(outcome="no_answer", reason=f"exit {s.rc} without a kernel message: " + ((lines[-1].strip() if lines else "")[:200]))
    seg = [l.strip() for l in lines if not l.startswith("#")]
    out.update(label=f"direct run (not through lake): {exe} --from-export, without --silent, on the same export", command=s.command,
               exit_code=s.rc, wall_s=s.seconds, binaries=s.binaries, execs=getattr(s, "execs", []), log=os.path.relpath(s.log, OUT),
               log_sha256=s.log_sha256,
               printed=dict(printed_of(seg, None, exit_status_of(s, exe), rc=None if ended_by_kill(s) else s.rc), via="direct run without --silent"))
    return out


def merge_unsilenced(silent, u, via):
    """the C step's own (silent) verdict and the direct run without --silent: the direct run gives the outcome and the
    message; if the silent run did not accept but the direct run accepts, the two disagree and the outcome is no_answer"""
    out = dict(u, via=via, printed_silent=(silent or {}).get("printed"), line=(silent or {}).get("line"),
               notes=(silent or {}).get("notes"), declarations_printed=(silent or {}).get("declarations_printed"))
    if silent and silent.get("line") and u.get("outcome") == "accepts":
        out.update(outcome="no_answer", reason=(f"the two runs disagree: {silent.get('line')!r} with --silent, while the direct run without "
                                                f"--silent accepted"))
    return out


def nanoda_cur(tag, nb, export_path, fmt, wdir):
    if fmt and not fmt.startswith("3.1."):
        return dict(outcome="no_answer", reason=f"the export's format is {fmt}; this nanoda reads 3.1.x only (src/parser.rs)")
    cfg = dict(use_stdin=False, export_file_path=export_path, permitted_axioms=STD3, unpermitted_axiom_hard_error=False,
               num_threads=4, nat_extension=True, string_extension=True)
    cp = os.path.join(wdir, f"{tag}-nanoda.json")
    json.dump(cfg, open(cp, "w"))
    sh(["chown", f"{USER}:{USER}", cp])
    s = Step(f"cur-{tag}-nanoda", [nb, cp], wdir, LIM["kernel3"] + 300).run()
    lines = read_log(s.log)
    txt = "\n".join(lines)
    if s.rc == 0:
        out = dict(outcome="accepts", reason=None)
    elif re.search(r"assertion failed: self\.def_eq\(u, v\)", txt):
        out = dict(outcome="rejects", kernel_message=(next((l.strip() for l in lines if "panicked at" in l), "") + " | assertion failed: self.def_eq(u, v)")[:400])
    elif ended_by_kill(s):
        out = dict(outcome="no_answer", reason=kill_reason(s))
    else:
        pm = next((l.strip() for l in lines if "panicked at" in l), None)
        out = dict(outcome="no_answer", reason=("stack overflow" if "overflowed its stack" in txt else
                                                (f"panic: {pm}"[:300] if pm else f"exit {s.rc}, systemd {s.systemd.get('Finished with result', '?')}")))
    out.update(label="direct run: nanoda on the export, with the config lake comparator writes for nanoda-like kernels", command=s.command,
               config=cfg, exit_code=s.rc, wall_s=s.seconds, binaries=s.binaries, execs=getattr(s, "execs", []),
               log=os.path.relpath(s.log, OUT), log_sha256=s.log_sha256)
    return out


def c_step(tag, sub, tcbin, args, paranoid, wdir):
    """tr2: every C step runs to its own end (tr1 stopped C2 / C3 at Lean's default kernel, before the axiom list)"""
    argv = ["lake", sub] + args + (["--paranoid"] if paranoid else [])
    return Step(f"cur-{tag}", argv, wdir, LIM["kernel3"] + 600, env={"_TCBIN": tcbin}, phase_limits=dict(kernel=LIM["kernel3"])).run()


def collect(entry, origin, kernels, ver, pver, pins, bundle, drop_lean_default=False):
    for k, v in kernels.items():
        if drop_lean_default and k == "Lean default":
            continue
        kv = apply_rule(v, ver, pver)
        entry["kernels"].append(dict(kv, name=kernel_display(k, ver, pins, bundle), name_in_log=k, origin=origin, lean_version=ver))


def c_kernels(s, cfg_rel, source=None):
    """classify_pass, then (tr2) per checker: what it printed, its notes and declaration count. A type-error message
    the v2.1 classifier does not read (con-leche / con-ron "type mismatch") makes a rejection with that message; a crash
    stays no_answer, with the crash named"""
    p = classify_pass(s, cfg_rel, source=source)
    lines = read_log(s.log)
    ks = {}
    for k, v in (p.get("kernels") or {}).items():
        seg, verdict = printed_segment(lines, k)
        pr = printed_of(seg, verdict, exit_status_of(s, KERNEL_BIN.get(k, k)), rc=None)
        notes, decls = printed_notes(seg)
        kv = dict(v, printed=pr, notes=notes or None, declarations_printed=decls)
        if kv.get("outcome") == "no_answer" and pr["class"] in ("refused: type error", "refused: def_eq assertion"):
            kv.update(outcome="rejects", kernel_message=pr["message"], reason=None)
        elif kv.get("outcome") == "no_answer" and pr["class"] == "crashed":
            kv["reason"] = "crashed: " + ((pr["message"] or "") + (f" ({pr['exit_status']})" if pr.get("exit_status") else ""))[:300]
        ks[k] = kv
    p["kernels"] = ks
    return p, ks


def paranoid_steps(e, tag, export_path, cc, tc, lake_native, rec, cpins, ppins, wdir, cls="A"):
    """C2: the current toolchain's `lake check --from-export SOLUTION --paranoid`; C3: the project toolchain's, when it
    has --paranoid and is not the current one. A replay of the solution export only, with no statement match. tr2: both
    run to their own end (lake check prints the axiom list after the kernels); their Lean default kernel is recorded in
    the step and not counted again."""
    runs = []
    if rec["paranoid_current"]["check"]:
        runs.append(("C2", cc["bin"], cc["dir"], cc["ver"], cc["tc"], cpins))
    else:
        e["steps"]["C2"] = dict(not_run="the current toolchain's lake check has no --paranoid")
    if lake_native and cc["tc"] != tc and rec["paranoid_project"]["check"]:
        runs.append(("C3", tc_bin_of(tc), toolchain_dir(tc), cc["pver"], tc, ppins))
    else:
        e["steps"]["C3"] = dict(not_run=("the project's toolchain is the current one" if cc["tc"] == tc else
                                         "the project's toolchain has no lake check --paranoid (it came with v4.35.0-rc2)"))
    for origin, tbin, tdir, ver, ttc, pins in runs:
        src = inference_source("lake", tdir + "/src/lean/lake/Lake/CLI/Check.lean", ttc.split(":")[-1])
        result.setdefault("inference_source", {})[f"{origin} (lake check of Lean {ver})"] = src
        s = c_step(f"{tag}-{origin}", "check", tbin, ["--from-export", export_path], True, wdir)
        p, ks = c_kernels(s, e.get("config") or e.get("module"))
        lp = ks.get("Lean paranoid")
        if lp and lp.get("outcome") != "accepts":
            ks = dict(ks)
            ks["Lean paranoid"] = merge_unsilenced(lp, lean_unsilenced(f"{tag}-{origin}", tbin, export_path, wdir, exe="leanchecker-paranoid"),
                                                   "lake check ran leanchecker-paranoid --silent; it did not accept")
            p["kernels"] = ks
        lake_check_fields(p, s, origin, ver, src)
        if "Lean default" in ks:
            p["lean_default_not_counted"] = (
                ("the same leanchecker as C1, on the same export" if origin == "C2" else
                 "the project's own leanchecker; pass 1 ran it through Comparator") if cls == "A" else
                ("the same leanchecker as C1, on the same export" if origin == "C2" else
                 "the project's own leanchecker; the row counts the current Lean kernel (C1)")) + ": recorded here, not counted again"
        e["steps"][origin] = p
        if not any(k != "Lean default" for k in ks):
            e["kernels"].append(dict(name=f"--paranoid checkers (Lean {ver} bundle)", origin=origin, outcome="no_answer", needs_look=True,
                                     reason=f"lake check --paranoid ran no checker (exit {p.get('exit_code')}; see its log)", lean_version=ver))
        collect(e, origin, ks, ver, cc["pver"], pins, True, drop_lean_default=True)
        save()


def tc_bin_of(tc):
    return toolchain_dir(tc) + "/bin"


def names_present(tcdir, names, wdir):
    """which of these names the toolchain's own prelude declares (a small Lean file, run by the toolchain's lean)"""
    f = os.path.join(wdir, "papex_names.lean")
    lst = ", ".join("`" + n for n in names)
    open(f, "w").write("import Lean\nopen Lean in\n#eval show CoreM Unit from do\n  let env ← getEnv\n"
                       f"  for n in [{lst}] do\n    IO.println s!\"PAPEX-NAME {{n}} {{env.contains n}}\"\n")
    r = sh([tcdir + "/bin/lean", f])
    seen = dict(re.findall(r"^PAPEX-NAME (\S+) (true|false)$", r.stdout, re.M))
    if len(seen) != len(names):
        return list(names), f"the name probe did not answer (exit {r.returncode}); all names kept"
    return [n for n in names if seen.get(n) == "true"], None


def current_pass_A(proj, tc, tcdir, tools, configs, lake_native, cmp_commit):
    cc = current_setup(tc, tcdir)
    if cc is None:
        return
    rec = result["current_checkers"]
    exporter, why = project_exporter(tc, tcdir, tools)
    rec["exporter"] = exporter or dict(failure=why)
    src_c1 = inference_source("lake", cc["dir"] + "/src/lean/lake/Lake/CLI/Check.lean", cc["tc"].split(":")[-1])
    result.setdefault("inference_source", {})[f"C1 (lake comparator of Lean {cc['ver']})"] = src_c1
    src = (os.path.join(tcdir, "src/lean/lake/Lake/CLI/Check.lean") if lake_native else os.path.join(BIN, f"comparator-{(cmp_commit or '')[:10]}", "Main.lean"))
    prim = primitive_targets(src)
    own = bool(prim)
    if not prim:
        # older Comparators export only the theorem names and the permitted axioms; the current Comparator logic (C1)
        # compares the kernel's built-in constants too, so they are exported from the project with its own exporter
        src = os.path.join(cc["dir"], "src/lean/lake/Lake/CLI/Check.lean")
        prim = primitive_targets(src)
    kept, probe_note = names_present(tcdir, prim, cur_dir("probe"))
    rec["export_targets_source"] = dict(file=src, from_project_comparator=own, primitive_targets=kept,
                                        not_in_project_toolchain=[n for n in prim if n not in kept], probe_note=probe_note,
                                        note="exported: builtin (Quot, Quot.mk, Quot.lift, Quot.ind when Quot.sound is permitted), "
                                             "theorem_names, permitted_axioms, primitive targets, definition_names (the order of "
                                             "lake comparator's compareIt)")
    prim = kept
    p1s = {p.get("config_used"): p for p in result["passes"] if p.get("pass_no") == 1}
    cpins = ((CUR.get("bundles") or {}).get(cc["ver"]) or {})
    ppins = ((CUR.get("bundles") or {}).get(cc["pver"]) or {})
    for i, cfg_rel in enumerate(configs):
        lim_used = set_limits(cfg_rel)
        e = dict(config=cfg_rel, kernels=[], steps={})
        if plan.get("config_limits"):
            e["limits_s"] = lim_used
        rec["entries"].append(e)
        p1 = p1s.get(cfg_rel) or {}
        if plan.get("kind") != "control" and not (p1.get("build") == "built" and p1.get("statement_match") == "pass" and p1.get("axiom_check") == "pass"):
            e["not_run"] = (f"pass 1 did not reach the kernels (build {p1.get('build')}, statement match {p1.get('statement_match')}, "
                            f"axiom check {p1.get('axiom_check')}): no claim row can follow, so the current checkers were not run")
            save()
            continue
        if exporter is None:
            e["not_run"] = f"runner: {why}"
            save()
            continue
        try:
            c = json.load(open(os.path.join(proj, cfg_rel)))
        except Exception as ex:
            e["not_run"] = f"the config could not be read: {ex}"
            continue
        perm = list(c.get("permitted_axioms") or [])
        targets = (["Quot", "Quot.mk", "Quot.lift", "Quot.ind"] if "Quot.sound" in perm else []) + list(c.get("theorem_names") or []) \
            + perm + prim + list(c.get("definition_names") or [])
        exps = {}
        for kind in ("challenge", "solution"):
            ok, x = export_step(f"{i}-{kind}", exporter, proj, tcdir + "/bin", c.get(f"{kind}_module"), targets)
            exps[kind] = x
            if not ok:
                break
        cap = [x for x in (p1.get("exports") or []) if x.get("sha256")]
        if "sha256" in exps.get("solution", {}) and cap:
            exps["solution"]["same_bytes_as_pass1_capture"] = any(x["sha256"] == exps["solution"]["sha256"] for x in cap)
        e["exports"] = exps
        save()
        if not all("path" in exps.get(k, {}) for k in ("challenge", "solution")):
            bad = next(k for k in ("challenge", "solution") if "path" not in exps.get(k, {}))
            e["not_run"] = f"the project's exporter did not export the {bad} ({exps[bad].get('failure')})"
            e["export_failure"] = True
            save()
            continue
        wdir = cur_dir(f"c{i}")
        c3 = {k: c[k] for k in ("challenge_module", "solution_module", "theorem_names", "permitted_axioms") if k in c}
        c3["definition_names"] = list(c.get("definition_names") or [])
        cfg3 = os.path.join(wdir, "config.json")
        json.dump(c3, open(cfg3, "w"), indent=1)
        sh(["chown", f"{USER}:{USER}", cfg3])
        e["config_run"] = c3
        e["config_note"] = ("the shipped config's modules, theorem names, definition names and permitted axioms; enable_nanoda and "
                            "external_kernels left out (nanoda runs in pass 2 and in --paranoid)")
        args = ["--config", cfg3, "--challenge-from-export", exps["challenge"]["path"], "--solution-from-export", exps["solution"]["path"]]
        sol = exps["solution"]["path"]
        # C1: the current toolchain's lake comparator, Lean's own kernel
        if cc["tc"] == tc:
            e["steps"]["C1"] = dict(not_run="the project's toolchain is the current one: pass 1's Lean kernel is the current kernel")
            lk = (p1.get("kernels") or {}).get("Lean default")
            if lk:
                collect(e, "pass 1", {"Lean default": lk}, cc["ver"], cc["pver"], cpins, False)
        else:
            s = c_step(f"{i}-C1", "comparator", cc["bin"], args, False, wdir)
            p, ks = c_kernels(s, cfg_rel, source=src_c1)
            e["steps"]["C1"] = p
            e["statement_match"], e["axiom_check"] = p.get("statement_match"), p.get("axiom_check")
            lean = ks.get("Lean default")
            if lean is None or lean.get("outcome") != "accepts":
                u = lean_unsilenced(f"{i}-C1", cc["bin"], sol, wdir)
                ks = dict(ks)
                ks["Lean default"] = (dict(u, via="lake comparator stopped before the kernels") if lean is None else
                                      merge_unsilenced(lean, u, "lake comparator ran leanchecker --silent; it did not accept"))
            collect(e, "C1", ks, cc["ver"], cc["pver"], cpins, False)
        save()
        # C2 / C3: the bundled checkers through `lake check --from-export SOL --paranoid` (the same kernel runs as
        # `lake comparator --paranoid` makes on the solution, without its statement match, which C1 and pass 1 report)
        paranoid_steps(e, i, sol, cc, tc, lake_native, rec, cpins, ppins, wdir, cls="A")
        save()
    finish_current(rec)


def current_pass_B(proj, tc, tcdir, thms):
    cc = current_setup(tc, tcdir)
    if cc is None:
        return
    rec = result["current_checkers"]
    exporter, why = project_exporter(tc, tcdir, result.get("tools"))
    rec["exporter"] = exporter or dict(failure=why)
    cpins = ((CUR.get("bundles") or {}).get(cc["ver"]) or {})
    ppins = ((CUR.get("bundles") or {}).get(cc["pver"]) or {})
    # one export per theorem: nanoda, con-leche and con-ron decline a whole export that holds a non-standard axiom, so a
    # theorem on the standard axioms gets its own answer even when another theorem of the module uses sorryAx
    for gi, t in enumerate(thms):
        mod, names = t.get("module") or "", [t["name"]]
        e = dict(module=mod, theorems=names, kernels=[], steps={})
        rec["entries"].append(e)
        if exporter is None:
            e["not_run"] = f"runner: {why}"
            continue
        if not mod:
            e["not_run"] = "the theorem's module is not named in the plan"
            continue
        ok, x = export_step(f"b{gi}", exporter, proj, tcdir + "/bin", mod, names)
        e["exports"] = dict(theorems=x)
        save()
        if not ok:
            e["not_run"] = f"the project's exporter did not export the theorems ({x.get('failure')})"
            e["export_failure"] = True
            continue
        wdir = cur_dir(f"b{gi}")
        ex = x["path"]
        args = ["--from-export", ex]
        # C1: the current toolchain's lake check (Lean's own kernel), then the current nanoda directly
        s = c_step(f"b{gi}-C1", "check", cc["bin"], args, False, wdir)
        p, ks = c_kernels(s, mod)
        src_b = inference_source("lake", cc["dir"] + "/src/lean/lake/Lake/CLI/Check.lean", cc["tc"].split(":")[-1])
        result.setdefault("inference_source", {})[f"C1 (lake check of Lean {cc['ver']})"] = src_b
        lake_check_fields(p, s, "C1", cc["ver"], src_b)
        e["steps"]["C1"] = dict(p, uses_axioms_line=next((l.strip() for l in read_log(s.log) if l.strip().startswith("Uses ")), None))
        lean = ks.get("Lean default")
        if lean is None or lean.get("outcome") != "accepts":
            ks = dict(ks)
            u = lean_unsilenced(f"b{gi}-C1", cc["bin"], ex, wdir)
            ks["Lean default"] = (dict(u, via="lake check did not get an acceptance from leanchecker --silent") if lean is None else
                                  merge_unsilenced(lean, u, "lake check ran leanchecker --silent; it did not accept"))
        collect(e, "C1", ks, cc["ver"], cc["pver"], cpins, False)
        nk = nanoda_cur(f"b{gi}", cc["nanoda"], ex, x.get("format"), wdir)
        e["kernels"].append(dict(apply_rule(nk, "nanoda", "nanoda"), name=f"nanoda {CUR['nanoda']['commit'][:7]}", origin="direct",
                                 lean_version=None))
        save()
        paranoid_steps(e, f"b{gi}", ex, cc, tc, True, rec, cpins, ppins, wdir, cls="B")
        save()
    finish_current(rec)


def finish_current(rec):
    """one line per checker over all entries (the worst outcome counts), and the exports' bytes removed"""
    order = {"rejects": 0, "no_answer": 1, "not_run": 2, "accepts": 3}
    agg = {}
    for e in rec["entries"]:
        for k in e["kernels"]:
            a = agg.get(k["name"])
            if a is None or order.get(k["outcome"], 1) < order.get(a["outcome"], 1):
                agg[k["name"]] = dict(name=k["name"], outcome=k["outcome"], origin=k.get("origin"), lean_version=k.get("lean_version"),
                                      reason=k.get("reason"), needs_look=bool(k.get("needs_look")))
            elif k.get("needs_look"):
                agg[k["name"]]["needs_look"] = True
        for x in (e.get("exports") or {}).values():
            if x.get("path") and os.path.exists(x["path"]):
                os.unlink(x["path"])
                x["removed"] = "the export's bytes were removed after the checks (large); its SHA-256 is kept"
    rec["kernels"] = list(agg.values())
    rec["needs_look"] = any(k["needs_look"] for k in rec["kernels"]) or any(e.get("export_failure") for e in rec["entries"])
    rec["ran"] = any(e["kernels"] for e in rec["entries"])
    save()


# ---------------------------------------------------------------- main
def main():
    result["started_utc"] = now()
    box = {}
    for k in ("itype", "ami"):
        try:
            box[k] = open(f"/opt/{k}").read().strip()
        except Exception:
            pass
    box.update(kernel=os.uname().release, os=sh(["bash", "-c", ". /etc/os-release; echo $PRETTY_NAME"]).stdout.strip(),
               nproc=os.cpu_count(), hostname=os.uname().nodename)
    result["box"] = box
    result["runner"] = dict(job_py_sha256=sha256(os.path.abspath(__file__)), job_py_version=JOB_PY_VERSION,
                            note="SHA-256 of the job.py that ran this attempt")
    save()
    progress(f"START {CID} attempt {ATT} recipe {plan.get('recipe')}")
    rec = plan.get("recipe")
    try:
        if rec == "not-run":
            result["build"] = dict(outcome="not_run", reason=plan.get("not_run_reason"))
            result["not_run_reason"] = plan.get("not_run_reason")
        else:
            make_user()
            global EXECLOG
            EXECLOG = ExecLog(["/", "/opt", "/opt/elan", "/opt/chk1", "/home", HOME, "/srv/chk1", "/tmp"])
            result["exec_log"] = EXECLOG.status()
            save()
            if rec == "lake-comparator":
                recipe_comparator(True)
            elif rec == "standalone-comparator":
                recipe_comparator(False)
            elif rec == "build-axioms":
                recipe_build_axioms()
            else:
                raise Fatal(f"unknown recipe {rec}")
        result["status"] = "finished"
    except Fatal as e:
        result["status"] = "finished"
        result["runner_stop"] = str(e)
        if result["build"].get("outcome") == "not_run" and "reason" not in result["build"]:
            result["build"]["reason"] = str(e)
    except Exception as e:
        import traceback
        result["status"] = "runner_error"
        result["runner_error"] = traceback.format_exc()[-2000:]
    finally:
        if rec != "not-run":
            try:
                drop_user()
            except Exception as e:
                result["cleanup"] = dict(error=str(e)[:300])
        result["finished_utc"] = now()
        if EXECLOG:
            result["exec_log"] = EXECLOG.status()
        save()
        logs = {}
        for root, _, files in os.walk(OUT):
            for fn in files:
                if fn not in ("result.json", "DONE", "result.json.tmp"):
                    p = os.path.join(root, fn)
                    logs[os.path.relpath(p, OUT)] = sha256(p)
        result["file_sha256"] = logs
        save()
        open(OUT + "/DONE", "w").write(now() + "\n")
        progress(f"END {CID} attempt {ATT} status {result['status']}")


if __name__ == "__main__":
    main()
