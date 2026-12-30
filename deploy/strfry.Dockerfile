# Strfry relay image for the Railway deployment (Issue #39).
#
# Pins the same verified image/version used by compose.local.yml and
# compose.hosted.yml, layers the hosted relay configuration into the image,
# and replaces the upstream process-group broadcast with a bounded, single-child
# shutdown wrapper (B39-01: normal Railway restart recovery).
#
# Data lives on the Railway volume mounted at /app/strfry-db.

FROM dockurr/strfry@sha256:eb1704d15b1701fa5cd5cafd1496a561eab72349a13579ba9399911213a8415d

# The pinned image includes Python 3. Verify the sole runtime dependency at
# build time instead of fetching unpinned packages into the relay image.
RUN python3 -c "import sqlite3"
COPY local/strfry-hosted.conf /etc/strfry.conf
COPY deploy/strfry-entrypoint.sh /app/entrypoint.sh
COPY deploy/strfry-write-policy.py /app/strfry-write-policy.py
RUN chmod 0555 /app/strfry-write-policy.py /app/entrypoint.sh

ENTRYPOINT ["/bin/bash", "/app/entrypoint.sh"]
CMD []
