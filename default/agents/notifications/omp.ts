import { send } from "./send.js";

export default function (pi) {
  if (process.env.HERDR_ENV === "1") return;

  pi.on("tool_approval_requested", (event, ctx) => {
    if (ctx.hasUI) send("omp", "input", { message: event.reason, tool_name: event.toolName });
  });
  pi.on("tool_execution_start", (event, ctx) => {
    if (ctx.hasUI && event.toolName === "ask")
      send("omp", "input", { questions: event.args?.questions, message: event.args?.question });
  });
  pi.on("agent_end", (event, ctx) => {
    if (!ctx.hasUI || event.willContinue) return;
    const last = event.messages.findLast(message => message.role === "assistant");
    if (last?.stopReason !== "stop") return;
    const text = last.content.filter(part => part.type === "text").map(part => part.text).join(" ");
    send("omp", "done", { provider: ctx.model?.provider, last_assistant_message: text.slice(0, 512) });
  });
}
