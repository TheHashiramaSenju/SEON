# HPC execution security

Document the SEON-user-to-HPC-identity mapping, credential handling, project
isolation, allowed paths, command policy, queue/resource policy, script validation,
log/data confidentiality, prompt-injection boundaries, audit records, and job
cancellation permissions. Treat user files, pipeline definitions, and job logs
as untrusted data. Never expose scheduler credentials to the LLM.
