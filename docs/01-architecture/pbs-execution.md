# PBS execution architecture

## Purpose
Describe how a natural-language user request becomes a validated PBS workload.

## Required flow
1. TUI submits a user turn to the API.
2. The persistent agent run is processed asynchronously.
3. The agent inspects project files and configured HPC capabilities through tools.
4. The agent prepares an execution specification and script/workflow request.
5. SEON validates identity, paths, commands, resource profiles, and site policy.
6. The PBS adapter submits through the approved submission host.
7. A background monitor records scheduler state and publishes lifecycle events.
8. SEON registers logs, outputs, and execution provenance.

## Boundaries
- The LLM requests tools; SEON authorises and performs the operations.
- PBS allocates compute resources and launches the batch workload.
- The SEON control plane is not a permanent compute-node daemon.
- Workflow engines such as Nextflow are optional site integrations, not mandatory.
- PostgreSQL is authoritative; NATS JetStream transports durable asynchronous events.

## Site-specific items
Document PBS dialect, queue/resource syntax, identity mapping, storage paths,
workflow engine, modules/containers, network route, and operational restrictions.
