import { send } from "./send.js";

// OpenCode and Kilo share the same plugin events. Only retain a preview of
// the latest assistant message in each active top-level session.
export function sessions(agent, directory) {
  if (process.env.HERDR_ENV === "1") return {};

  const children = new Set();
  const replies = new Map();
  return {
    event: async ({ event: { type, properties: p } }) => {
      const id = p.sessionID || p.info?.sessionID || p.part?.sessionID || p.info?.id;
      if (!id) return;
      if (type === "session.deleted") {
        children.delete(id);
        replies.delete(id);
        return;
      }
      if (type === "session.created" && p.info.parentID) children.add(id);
      if (children.has(id)) return;
      const reply = replies.get(id);
      if (type === "message.updated" && p.info.role === "assistant") {
        if (p.info.error) replies.delete(id);
        else if (reply?.id !== p.info.id) replies.set(id, { id: p.info.id, provider: p.info.providerID });
      } else if (type === "message.part.updated" && p.part.type === "text" && reply?.id === p.part.messageID) {
        reply.text = p.part.text.slice(0, 512);
      } else if (type === "session.error") {
        replies.delete(id);
      } else if (type === "session.idle" && reply) {
        replies.delete(id);
        send(agent, "done", { cwd: directory, provider: reply.provider, last_assistant_message: reply.text });
      } else if (type === "question.asked" || type === "permission.asked") {
        send(agent, "input", { cwd: directory, provider: reply?.provider, questions: p.questions, tool_name: p.permission });
      }
    },
  };
}
