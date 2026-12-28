# SEON server-side workers

These workers run on approved SEON control-plane/service hosts. They are not
PBS compute-node daemons. A PBS batch allocation runs the submitted workload
using the generated job script; PBS owns compute-node allocation and lifecycle.
