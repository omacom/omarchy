import { sessions } from "./session.js";

export const OmarchyNotifications = async ({ directory }) => sessions("opencode", directory);
