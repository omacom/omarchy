// delegate: the lead of a Tiny Fleet hands subtasks to its workers. A fleet is
// a lead model and worker models on this machine's cards, started from the
// Agents panel or `omarchy models fleet`. In a session opened on the running
// fleet's lead, each task runs as its own pi process on the next free worker,
// with a fresh context and the coding tools, and its final report comes back.
// Anywhere else, the workers' own sessions included, nothing is registered, so
// a worker can't start workers of its own.
//
// While tasks run, a widget above the editor shows what each worker is doing,
// and /workers lists them, stops one, or tells one something. Each worker's
// session is saved, so it can be read or carried on with pi --session. In a git
// repository, tasks that run at once each work in a worktree of their own, and
// what each changed is applied back when it finishes.

import { execFile, spawn } from "node:child_process";
import * as fs from "node:fs";
import * as os from "node:os";
import * as path from "node:path";
import { DEFAULT_MAX_BYTES, DEFAULT_MAX_LINES, type ExtensionAPI, truncateHead } from "@earendil-works/pi-coding-agent";
import { Type } from "typebox";

const PROVIDER = "omarchy-local";
const MAX_TASKS = 8;
const MAX_TOOL_CALLS = 30;
const TASK_MINUTES = 10;
const REPEATS = 2;
const BY_USER = "the user stopped it";
const WORKER_TOOLS = "read,bash,edit,write,grep,find,ls";
const WORKER_PROMPT = [
  "You are a worker in a Tiny Fleet, handed one subtask by the lead model. You have not seen the lead's conversation: the task is all you know.",
  "Do exactly the task, using the tools as needed, and nothing beyond it.",
  "Finish with a short report: what you did, what you found, and the files you changed, with their paths.",
].join(" ");
const STATE_DIR = path.join(process.env.XDG_STATE_HOME || path.join(os.homedir(), ".local", "state"), "omarchy", "fleet");

interface Member {
  id: string;
  role: string;
  running: boolean;
}

type JobState = "waiting" | "working" | "done" | "failed" | "stopped";

interface Job {
  number: number;
  task: string;
  worker: string;
  state: JobState;
  action: string;
  toolCalls: number;
  session: string;
  report: string;
  stop?: (why: string) => void;
  byUser?: boolean;
  tell?: (message: string) => void;
}

const DelegateParams = Type.Object({
  tasks: Type.Array(Type.String({ description: "One self-contained subtask, with everything the worker needs to know" }), {
    minItems: 1,
    maxItems: MAX_TASKS,
    description: "Subtasks to run, each on the next free worker; independent ones run at once",
  }),
});

// The model the session was started on, without its provider.
function launchModel(argv: string[]): string {
  for (let i = 0; i < argv.length; i++) {
    const value = argv[i] === "--model" ? argv[i + 1] : argv[i].startsWith("--model=") ? argv[i].slice(8) : undefined;
    if (value) return value.startsWith(`${PROVIDER}/`) ? value.slice(PROVIDER.length + 1) : value;
  }
  return "";
}

function runningFleet(): Promise<Member[]> {
  return new Promise((resolve) => {
    execFile("omarchy-models", ["fleet", "status", "--json"], { timeout: 10000 }, (error, stdout) => {
      try {
        resolve(error ? [] : JSON.parse(stdout).running?.members ?? []);
      } catch {
        resolve([]);
      }
    });
  });
}

// The launch arguments omarchy-agent gives a session on this model: the
// overlay extension that sets its provider and endpoint, then the provider and
// model. Without one, pi's own omarchy-local extension, which omarchy-models
// keeps listing every model set up here, still knows the worker.
function workerLaunch(id: string): Promise<string[]> {
  return new Promise((resolve) => {
    execFile("omarchy-models", ["overlay", "pi", id], { timeout: 10000 }, (error, stdout) => {
      const [extension, provider, overlayModel] = stdout.trim().split("\n");
      resolve(error || !overlayModel ? ["--model", `${PROVIDER}/${id}`] : ["--extension", extension, "--provider", provider, "--model", overlayModel]);
    });
  });
}

// The pi this session runs as, so a worker starts the same build.
function piCommand(args: string[]): [string, string[]] {
  const script = process.argv[1];
  if (script && fs.existsSync(script)) return [process.execPath, [script, ...args]];
  if (!/^(node|bun)$/.test(path.basename(process.execPath))) return [process.execPath, args];
  return ["pi", args];
}

// What an assistant message says, leaving out its thinking and tool calls.
function spokenText(message: { role?: string; content?: { type: string; text?: string }[] } | undefined): string {
  if (message?.role !== "assistant") return "";
  return (message.content ?? []).filter((part) => part.type === "text").map((part) => part.text ?? "").join("\n").trim();
}

// A tool call as one short line: the tool and what it was pointed at.
function actionLine(tool: string, args: Record<string, unknown> | undefined): string {
  const target = String(args?.path ?? args?.command ?? args?.pattern ?? args?.url ?? "").replace(/\s+/g, " ");
  return target ? `${tool} ${target.length > 60 ? `${target.slice(0, 59)}…` : target}` : tool;
}

function git(cwd: string, args: string[], input?: string): Promise<{ code: number; out: string }> {
  return new Promise((resolve) => {
    const child = spawn("git", args, { cwd, stdio: ["pipe", "pipe", "pipe"] });
    let out = "";
    child.stdout.on("data", (chunk) => (out += chunk));
    child.on("close", (code) => resolve({ code: code ?? 1, out }));
    child.on("error", () => resolve({ code: 1, out: "" }));
    child.stdin.end(input ?? "");
  });
}

// One at a time: git takes a lock for each worktree it adds and each patch it applies.
let gitQueue: Promise<unknown> = Promise.resolve();
function serially<T>(work: () => Promise<T>): Promise<T> {
  const run = gitQueue.then(work, work);
  gitQueue = run.catch(() => {});
  return run;
}

interface Worktree {
  cwd: string;
  root: string;
  dir: string;
  // A task's paths, as they are in the worktree rather than the repository, and back.
  map: (text: string) => string;
  unmap: (text: string) => string;
  finish: (number: number) => Promise<string>;
}

// A worktree of the repository at its working state, uncommitted and untracked
// files included, where a task can change files without meeting another's
// changes; finish applies what it changed to the repository and removes it.
// Outside a repository there is nothing to copy; "failed" is a repository
// that couldn't be copied, such as one with no commit yet.
async function isolate(cwd: string): Promise<Worktree | "outside" | "failed"> {
  const top = await git(cwd, ["rev-parse", "--show-toplevel"]);
  if (top.code !== 0) return "outside";
  const root = top.out.trim();
  return serially(async () => {
    const base = (await git(root, ["stash", "create"])).out.trim() || "HEAD";
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), "omarchy-fleet-"));
    if ((await git(root, ["worktree", "add", "--detach", "--quiet", dir, base])).code !== 0) {
      fs.rmSync(dir, { recursive: true, force: true });
      return "failed";
    }
    const untracked = (await git(root, ["ls-files", "--others", "--exclude-standard", "-z"])).out.split("\0").filter(Boolean);
    for (const file of untracked) {
      fs.mkdirSync(path.dirname(path.join(dir, file)), { recursive: true });
      fs.cpSync(path.join(root, file), path.join(dir, file));
    }
    const identity = ["-c", "user.name=Tiny Fleet", "-c", "user.email=fleet@localhost"];
    await git(dir, ["add", "-A"]);
    await git(dir, [...identity, "commit", "--quiet", "--no-verify", "--allow-empty", "-m", "Tiny Fleet base"]);
    const start = (await git(dir, ["rev-parse", "HEAD"])).out.trim();
    return {
      cwd: path.join(dir, path.relative(root, cwd)),
      root,
      dir,
      map: (text: string) => text.split(root).join(dir),
      unmap: (text: string) => text.split(dir).join(root),
      finish: (number: number) =>
        serially(async () => {
          await git(dir, ["add", "-A"]);
          const patch = (await git(dir, ["diff", "--cached", "--binary", start])).out;
          let note = "";
          if (patch.trim()) {
            if ((await git(root, ["apply", "--whitespace=nowarn", "-"], patch)).code === 0) {
              note = "Its changes were applied to the repository.";
            } else {
              const saved = path.join(STATE_DIR, "patches", `task-${number}-${Date.now()}.patch`);
              fs.mkdirSync(path.dirname(saved), { recursive: true });
              fs.writeFileSync(saved, patch);
              note = `Its changes clash with changes made meanwhile, so they were not applied; the patch is at ${saved}.`;
            }
          }
          await git(root, ["worktree", "remove", "--force", dir]);
          fs.rmSync(dir, { recursive: true, force: true });
          return note;
        }),
    };
  });
}

// One task on one worker, as a pi session in RPC mode, so it can be told
// something or stopped while it runs, and saved, so it can be read after.
async function runTask(job: Job, cwd: string, prompt: string, signal: AbortSignal | undefined, changed: () => void): Promise<void> {
  const [command, args] = piCommand([
    "--mode", "rpc",
    "--session-dir", path.join(STATE_DIR, "sessions"),
    "--name", `Tiny Fleet task ${job.number} · ${job.worker}`,
    ...(await workerLaunch(job.worker)),
    "--tools", WORKER_TOOLS,
    "--append-system-prompt", prompt,
  ]);
  if (signal?.aborted) {
    job.state = "stopped";
    job.report = "Stopped: the lead was interrupted before it started.";
    changed();
    return;
  }
  return new Promise((resolve) => {
    const child = spawn(command, args, { cwd, stdio: ["pipe", "pipe", "pipe"] });
    const send = (record: object) => child.stdin.writable && child.stdin.write(`${JSON.stringify(record)}\n`);
    let pending = "";
    let stderr = "";
    let lastSaid = "";
    let lastError = "";
    let stopped = "";
    let settled = false;
    const stop = (why: string) => {
      if (stopped || settled) return;
      stopped = why;
      send({ type: "abort" });
      child.stdin.end();
      setTimeout(() => child.kill("SIGTERM"), 5000).unref();
    };
    job.stop = stop;
    job.tell = (message) => send({ type: "steer", message: `From the lead's user: ${message}` });
    job.state = "working";
    changed();
    // A small model can go round in circles; it is stopped rather than left
    // to hold the lead up.
    const timer = setTimeout(() => stop(`it was still working after ${TASK_MINUTES} minutes`), TASK_MINUTES * 60 * 1000);
    const abort = () => stop("the lead was interrupted");
    signal?.addEventListener("abort", abort, { once: true });
    child.stdout.on("data", (chunk) => {
      pending += chunk;
      const lines = pending.split("\n");
      pending = lines.pop() ?? "";
      for (const line of lines) {
        let record;
        try {
          record = JSON.parse(line);
        } catch {
          continue;
        }
        if (record.type === "response" && record.command === "get_state") {
          job.session = record.data?.sessionFile ?? "";
        } else if (record.type === "tool_execution_start") {
          job.toolCalls++;
          job.action = actionLine(record.toolName, record.args);
          changed();
          if (job.toolCalls > MAX_TOOL_CALLS) stop(`it made ${MAX_TOOL_CALLS} tool calls without finishing`);
        } else if (record.type === "message_end") {
          const said = spokenText(record.message);
          if (said) lastSaid = said;
          if (record.message?.role === "assistant") lastError = record.message.stopReason === "error" ? String(record.message.errorMessage ?? "") : "";
        } else if (record.type === "agent_settled") {
          settled = true;
          child.stdin.end();
        }
      }
    });
    child.stderr.on("data", (chunk) => (stderr += chunk));
    child.on("close", (code) => {
      clearTimeout(timer);
      signal?.removeEventListener("abort", abort);
      job.stop = job.tell = undefined;
      if (stopped === BY_USER) {
        job.state = "stopped";
        job.report = "The user stopped this task on purpose. It is not running and will not finish: don't run it again, or do it yourself, unless they ask.";
      } else if (stopped) {
        job.state = "stopped";
        job.report = `Stopped: ${stopped}.${lastSaid ? ` The last it said, unfinished:\n\n${lastSaid}` : ""}`;
      } else if (settled && lastSaid && !lastError) {
        job.state = "done";
        job.report = lastSaid;
      } else {
        job.state = "failed";
        job.report = lastError
          ? `The worker's model refused: ${lastError}${/context/i.test(lastError) ? " Give it a smaller piece: one file, or part of one." : ""}`
          : settled ? "The worker finished without a report." : stderr.trim().split("\n").pop() || `The worker exited with ${code}.`;
      }
      changed();
      resolve();
    });
    child.on("error", (error) => {
      job.state = "failed";
      job.report = String(error);
      resolve();
    });
    send({ id: "task", type: "prompt", message: `Task: ${job.task}` });
    send({ id: "state", type: "get_state" });
  });
}

export default async function (pi: ExtensionAPI) {
  const model = launchModel(process.argv);
  if (model === "") return;
  const members = await runningFleet();
  const lead = members.find((member) => member.role === "lead" && member.running);
  const workers = members.filter((member) => member.role === "worker" && member.running).map((member) => member.id);
  if (!lead || lead.id !== model || workers.length === 0) return;
  const workerName = (id: string) => `worker ${workers.indexOf(id) + 1}`;
  let jobs: Job[] = [];

  // A small lead reads the rules but does the work itself; a word beside each
  // request is what gets it to plan the split first.
  pi.on("before_agent_start", (event) => {
    if (event.messageType !== "user") return;
    return {
      message: {
        customType: "fleet",
        content: "Tiny Fleet: before reading or running anything for this request, decide which parts go to delegate. Parts that don't depend on each other, a large file or several files: delegate them now, all in one call. Only what one quick command settles skips delegate.",
        display: false,
      },
    };
  });

  // A small lead can also go round in circles, making the same call again and
  // again; the same call a third time in one request is refused.
  let calls = new Map<string, number>();
  pi.on("agent_start", () => {
    calls = new Map();
  });
  pi.on("tool_call", (event) => {
    const key = `${event.toolName} ${JSON.stringify(event.input)}`;
    const count = (calls.get(key) ?? 0) + 1;
    calls.set(key, count);
    if (count > REPEATS) {
      return { block: true, reason: `You already made this exact ${event.toolName} call ${REPEATS} times for this request. Use what it returned, or try another way.` };
    }
  });

  const statusLines = () =>
    jobs.map((job) => {
      const doing = job.state === "working" ? `${job.action || "thinking"} · ${job.toolCalls} tool calls` : job.state;
      return `${job.number}. ${workerName(job.worker)} · ${doing} · ${job.task.length > 50 ? `${job.task.slice(0, 49)}…` : job.task}`;
    });

  pi.registerCommand("workers", {
    description: "The fleet's delegated tasks: list them, stop <n> one, or tell <n> one something",
    getArgumentCompletions: (prefix: string) => {
      const items = ["stop", "tell"].filter((verb) => verb.startsWith(prefix)).map((verb) => ({ value: `${verb} `, label: verb }));
      return items.length > 0 ? items : null;
    },
    handler: async (args, ctx) => {
      const [verb, number, ...rest] = args.trim().split(/\s+/);
      if (!verb) {
        if (jobs.length === 0) return ctx.ui.notify("No task has been delegated in this session.", "info");
        const sessions = jobs.filter((job) => job.session).map((job) => `${job.number}. pi --session ${job.session}`);
        return ctx.ui.notify([...statusLines(), ...(sessions.length ? ["", "Their sessions:", ...sessions] : [])].join("\n"), "info");
      }
      const job = jobs.find((candidate) => candidate.number === Number(number));
      if (!job || (verb !== "stop" && verb !== "tell")) return ctx.ui.notify("Use /workers, /workers stop <n> or /workers tell <n> <message>.", "warning");
      if (job.state !== "working") return ctx.ui.notify(`Task ${job.number} isn't running: it's ${job.state}.`, "warning");
      if (verb === "stop") {
        job.stop?.(BY_USER);
        job.byUser = true;
        // The lead never sees the command itself, and doubts a report that says the user stopped it.
        pi.sendUserMessage(`I stopped task ${job.number} (${job.task.slice(0, 80)}) on purpose. Don't run it again or do it yourself.`, { deliverAs: "steer" });
        return ctx.ui.notify(`Stopping task ${job.number}.`, "info");
      }
      if (rest.length === 0) return ctx.ui.notify("Say what to tell it: /workers tell <n> <message>.", "warning");
      job.tell?.(rest.join(" "));
      ctx.ui.notify(`Task ${job.number} hears it after its current step.`, "info");
    },
  });

  pi.registerTool({
    name: "delegate",
    label: "Delegate",
    description: [
      `Hand subtasks to this Tiny Fleet's ${workers.length} worker models, each task on the next free worker`,
      "in its own fresh session with the coding tools (read, bash, edit, write, grep, find, ls).",
      "Independent tasks run at once, in a git repository each in a worktree of its own whose changes are applied back when it finishes.",
      "Each worker's final report comes back, in the order the tasks were given.",
    ].join(" "),
    promptSnippet: "Hand self-contained subtasks to the fleet's worker models, several at once",
    promptGuidelines: [
      `You lead a Tiny Fleet: ${workers.length} worker models wait for your delegate calls, and your own context is the scarcest thing in it. Before reading files yourself, decide what to delegate.`,
      "Use delegate whenever a request has parts that don't depend on each other (one task per part, all in one delegate call so they run at once), or means reading a large file, several files or many lines of code: give each worker one file, function or question and ask for a short report.",
      "Answer yourself, without delegate, only what one quick command or a short read settles.",
      "Workers see none of this conversation: write each delegate task with everything the worker needs, including paths and function names. Keep planning, decisions and the final answer yourself. Don't read or run what you delegated: its report is the answer, and only a claim that matters (a bug, say) is worth checking against the code.",
    ],
    parameters: DelegateParams,

    async execute(_toolCallId, params, signal, onUpdate, ctx) {
      const tasks = params.tasks.slice(0, MAX_TASKS);
      jobs = tasks.map((task, i) => ({ number: i + 1, task, worker: "", state: "waiting", action: "", toolCalls: 0, session: "", report: "" }));
      const changed = () => {
        const lines = statusLines();
        onUpdate?.({ content: [{ type: "text", text: lines.join("\n") }], details: {} });
        if (ctx.hasUI) ctx.ui.setWidget("fleet", ["Tiny Fleet · /workers to stop or tell one", ...lines]);
      };
      const separate = tasks.length > 1 && workers.length > 1;
      let next = 0;
      try {
        // Each worker takes one task at a time, the next waiting one when it's free.
        await Promise.all(
          workers.map(async (worker) => {
            while (next < jobs.length && !signal?.aborted) {
              const job = jobs[next++];
              job.worker = worker;
              const worktree = separate ? await isolate(ctx.cwd) : "outside";
              if (worktree === "failed") {
                job.state = "failed";
                job.report = "It didn't run: git couldn't make a separate copy of the repository for it (a repository needs a first commit), and tasks running at once must not share files. Commit first, or give it to delegate on its own.";
                changed();
                continue;
              }
              if (worktree === "outside") {
                await runTask(job, ctx.cwd, WORKER_PROMPT, signal, changed);
                continue;
              }
              // A task naming the repository's own paths would otherwise edit the files every task shares.
              job.task = worktree.map(job.task);
              const prompt = `${WORKER_PROMPT} You work in your own copy of the repository at ${worktree.dir}, which stands in for ${worktree.root}: read and change files only under ${worktree.dir}.`;
              await runTask(job, worktree.cwd, prompt, signal, changed);
              const note = await worktree.finish(job.number);
              job.task = worktree.unmap(job.task);
              job.report = worktree.unmap(job.report) + (note ? `\n\n${note}` : "");
            }
          }),
        );
      } finally {
        if (ctx.hasUI) ctx.ui.setWidget("fleet", undefined);
      }

      const ran = jobs.filter((job) => job.state !== "waiting");
      const text = ran
        .map((job) => `## Task ${job.number} · ${workerName(job.worker)}${job.state === "done" ? "" : ` · ${job.state}`}\n${job.task}\n\n${job.report}`)
        .join("\n\n");
      const truncation = truncateHead(text, { maxLines: DEFAULT_MAX_LINES, maxBytes: DEFAULT_MAX_BYTES });
      return {
        content: [{ type: "text" as const, text: truncation.content || "No task ran." }],
        details: {},
        isError: ran.length === 0 || ran.every((job) => job.state !== "done"),
        terminate: ran.length > 0 && ran.every((job) => job.byUser),
      };
    },
  });
}
