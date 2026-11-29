// Reports Pi's live session activity (idle / working / blocked) to Omarchy's
// agent-activity service so the bar indicator, Agents panel, and sleep
// inhibitor follow standalone Pi sessions as well as Herdr panes.

import { spawn } from "node:child_process";
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

type State = "idle" | "working" | "blocked" | "clear";

function runState(args: string[]): Promise<void> {
  return new Promise((resolve) => {
    try {
      const child = spawn("omarchy-agent-state", args, {
        stdio: "ignore",
      });
      child.on("error", () => resolve());
      child.on("close", () => resolve());
    } catch {
      resolve();
    }
  });
}

export default function (pi: ExtensionAPI) {
  let rootSession = false;
  let sessionId = "";
  let cwd = process.cwd();
  let lastState: State | "" = "";
  let inFlight = false;
  let queued: State | null = null;

  function refreshMeta(ctx: any) {
    try {
      const id = ctx?.sessionManager?.getSessionId?.();
      if (typeof id === "string" && id.length > 0) sessionId = id;
    } catch {}
    try {
      if (typeof ctx?.cwd === "string" && ctx.cwd.length > 0) cwd = ctx.cwd;
    } catch {}
  }

  function send(state: State) {
    if (!rootSession) return;
    if (state === lastState && queued === null) return;
    queued = state;
    if (!inFlight) void drain();
  }

  async function drain() {
    inFlight = true;
    try {
      while (queued !== null) {
        const next = queued;
        queued = null;
        if (next === lastState) continue;
        lastState = next;
        if (next === "clear") {
          const args = ["clear", "--agent", "pi", "--pid", String(process.pid)];
          if (sessionId) args.push("--id", sessionId);
          await runState(args);
        } else {
          const args = [
            "report",
            "--agent",
            "pi",
            "--state",
            next,
            "--pid",
            String(process.pid),
            "--cwd",
            cwd,
          ];
          if (sessionId) args.push("--id", sessionId);
          await runState(args);
        }
      }
    } finally {
      inFlight = false;
      if (queued !== null) void drain();
    }
  }

  pi.on("session_start", (_event, ctx: any) => {
    if (ctx?.mode && ctx.mode !== "tui") return;
    if (!ctx?.mode && !ctx?.hasUI) return;
    rootSession = true;
    refreshMeta(ctx);
    send(ctx?.isIdle?.() === false ? "working" : "idle");
  });

  pi.on("agent_start", (_event, ctx: any) => {
    if (!rootSession) return;
    refreshMeta(ctx);
    send("working");
  });

  pi.on("agent_settled", (_event, ctx: any) => {
    if (!rootSession) return;
    if (ctx?.isIdle?.() === false) return;
    refreshMeta(ctx);
    send("idle");
  });

  pi.on("agent_end", (_event, ctx: any) => {
    if (!rootSession) return;
    if (ctx?.isIdle?.() === false) return;
    refreshMeta(ctx);
    send("idle");
  });

  pi.on("session_shutdown", () => {
    if (!rootSession) return;
    send("clear");
  });
}
