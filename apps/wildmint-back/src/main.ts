// Entry point of the compiled server (`bun run build:bin`), the only program in the Docker image.
import { env } from "./utils/env";

// The image has no shell and no curl, so the server checks itself: `wildmint healthcheck`.
if (process.argv[2] === "healthcheck") {
  const healthy = await fetch(`http://127.0.0.1:${env.PORT}`).then(
    (response) => response.ok,
    () => false,
  );
  process.exit(healthy ? 0 : 1);
}

await import("./index");
