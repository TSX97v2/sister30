import { cp, mkdir, rm } from "node:fs/promises";

const source = "frontend";
const target = "dist";

await rm(target, { recursive: true, force: true });
await mkdir(target, { recursive: true });
await Promise.all([
  cp(`${source}/index.html`, `${target}/index.html`),
  cp(`${source}/style.css`, `${target}/style.css`),
  cp(`${source}/timeline-data.js`, `${target}/timeline-data.js`),
  cp(`${source}/photo`, `${target}/photo`, { recursive: true }),
  cp(`${source}/vedio`, `${target}/vedio`, { recursive: true }),
  cp(`${source}/vendor`, `${target}/vendor`, { recursive: true })
]);
