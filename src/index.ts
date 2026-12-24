import about from "../web/about.html";
import admin from "../web/admin.html";
import { app, production } from "./app";

const server = Bun.serve({
  hostname: production ? "0.0.0.0" : "127.0.0.1",
  port: 3500,
  routes: { "/about": about, "/admin": admin },
  fetch: app.fetch,
});

console.log(`Link manager running on ${server.url}`);
