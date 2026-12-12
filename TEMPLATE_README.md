# Deploy and Host MeshCentral on Railway

## About Hosting MeshCentral

MeshCentral is an open-source remote device management platform for browser-based desktop, terminal, files, inventory, events, and agent administration. This template deploys stable version 1.3.2 with a generated full administrator and durable local state.

Sign in with `MESHCENTRAL_ADMIN_USER` and the generated `MESHCENTRAL_ADMIN_PASSWORD` service variable.

## Common Use Cases

- Manage remote desktops, terminals, and files through a browser
- Organize agents into device groups with delegated access
- Audit device inventory, events, sessions, and recordings

## Dependencies for MeshCentral Hosting

### Deployment Dependencies

- One MeshCentral service with a daily-backed-up persistent volume
- Railway managed HTTPS and WebSocket proxying
- Optional external SMTP for invitations and recovery

### Implementation Details

The adapter writes a stable TLS-offload configuration, routes MeshCentral data, files, recordings, and generated backups into one volume with explicit path settings, creates the initial administrator with the upstream CLI, disables further public registration, and runs MeshCentral on internal HTTP port 8080 with external alias 443. WebRTC is disabled.

This one-replica topology does not represent optional direct TCP, UDP, CIRA, or LAN-discovery listeners. Do not scale horizontally with the local database.

## Why Deploy MeshCentral on Railway?

Railway provides managed HTTPS, a stable public hostname, generated credentials, persistent storage with backups, health checks, and Git-driven rollouts for browser-based remote management.

## First administrator and existing volumes

On a new volume, the wrapper creates the configured account and assigns it administrator rights before starting MeshCentral. Use letters, numbers, dots, underscores, hyphens or @ for the initial username. Replace the example email with an address you control.

Existing volumes keep their current accounts and permissions. Earlier wrapper versions could create the first account without site administrator rights. Before upgrading, check that your administrator can open My Files. If access is missing, back up the volume, stop the server and have the volume owner verify the intended account using MeshCentral’s offline account administration tools. Changing the initial username variable does not grant privileges. Retain the original account marker and session key.
