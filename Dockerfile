# =============================================================
# Stage 1: Builder
# Purpose: Install Node.js dependencies and validate the build.
# Uses node:18-alpine for a small, secure base image.
# =============================================================
FROM node:18-alpine AS builder

# Set the working directory inside the container
WORKDIR /app

# Copy only dependency manifests first — this layer is cached
# until package.json changes, speeding up re-builds.
COPY package*.json ./

# Install dependencies (including devDependencies for build step)
RUN npm install

# Copy all source files into the builder stage
COPY . .

# Run the build validation script to confirm all required
# source files are present before moving to production stage
RUN npm run build

# =============================================================
# Stage 2: Production
# Purpose: Serve the static files via lightweight nginx.
# Uses nginx:alpine — much smaller than a Node.js runtime image.
# The final image does NOT contain Node.js, npm, or dev tools,
# significantly reducing the attack surface and image size.
# =============================================================
FROM nginx:alpine

# Security: create a non-root user and group.
# Running processes as non-root limits damage if the container
# is ever compromised (principle of least privilege).
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Remove the default nginx placeholder page
RUN rm -rf /usr/share/nginx/html/*

# Copy only the static source files from the builder stage.
# Nothing else (node_modules, build scripts, secrets) is copied.
COPY --from=builder /app/src /usr/share/nginx/html

# Transfer ownership of the web files to the non-root user
RUN chown -R appuser:appgroup /usr/share/nginx/html

# Expose port 80 — the standard HTTP port used by nginx
EXPOSE 80

# Health check: polls nginx every 30 seconds.
# Docker marks the container unhealthy if this fails 3 times,
# enabling automatic recovery in orchestration environments.
HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost:80 || exit 1

# Start nginx in the foreground (required for Docker containers —
# background/daemon mode would cause the container to exit immediately)
CMD ["nginx", "-g", "daemon off;"]