"""Protected access to researcher-owned HPC credentials.

TODO: Define the credential-storage boundary before implementation. Do not
store plaintext private keys in PostgreSQL or expose credentials to the model,
tool descriptions, API responses or logs. Use authenticated encryption and
keep encryption key material outside the database.
"""
