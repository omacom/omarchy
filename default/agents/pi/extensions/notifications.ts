import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { send } from "../../notifications/send.js";

export default function (pi: ExtensionAPI) {
  if (process.env.HERDR_ENV === "1") return;

  // A run can retry or continue with queued messages after agent_end.
  let reply: string | undefined;
  pi.on("agent_start", () => { reply = undefined; });
  pi.on("agent_end", event => {
    const last = event.messages.findLast(message => message.role === "assistant");
    if (last?.role === "assistant" && last.stopReason === "stop")
      reply = last.content.filter(part => part.type === "text").map(part => part.text).join(" ");
  });
  pi.on("agent_settled", (event, ctx) => {
    if (ctx.mode === "tui" && !event.aborted && reply !== undefined)
      send("pi", "done", { cwd: ctx.cwd, provider: ctx.model?.provider, last_assistant_message: reply.slice(0, 512) });
    reply = undefined;
  });
}
