import { spawn } from "node:child_process";

export function send(agent, event, data) {
  const child = spawn("omarchy-agent-notify", [agent, event], { stdio: ["pipe", "ignore", "ignore"] });
  // An unavailable notification service must never interrupt the agent.
  child.on("error", () => {});
  child.stdin.on("error", () => {});
  child.stdin.end(JSON.stringify(data));
}
