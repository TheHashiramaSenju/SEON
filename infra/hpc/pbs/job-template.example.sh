#!/usr/bin/env bash
# EXAMPLE TEMPLATE ONLY — NOT READY TO SUBMIT.
# PBS resource directives differ between installations. The site profile and
# renderer must insert the correct directives before this file is submitted.
set -Eeuo pipefail

# SITE-SPECIFIC PBS DIRECTIVES GO HERE.
# Example fields to render: job name, queue, CPU, memory, walltime, stdout, stderr.

# The rendered script must set an approved working directory and invoke a
# validated command block. Do not place secrets in the script or its logs.
