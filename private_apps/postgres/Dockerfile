# Shared Postgres for the homelab apps: Postgres 18 + pgvector + PostGIS.
# Reconstructed from the layers of the `apps-postgres` image running on homelab-002
# (the original Dockerfile was never committed).
FROM postgres:18

ARG PG_MAJOR=18

ADD https://github.com/pgvector/pgvector.git#v0.8.6 /tmp/pgvector

RUN apt-get update \
    && apt-mark hold locales \
    && apt-get install -y --no-install-recommends build-essential postgresql-server-dev-$PG_MAJOR \
    && cd /tmp/pgvector \
    && make clean \
    && make OPTFLAGS="" \
    && make install \
    && mkdir /usr/share/doc/pgvector \
    && cp LICENSE README.md /usr/share/doc/pgvector \
    && rm -r /tmp/pgvector \
    && apt-get remove -y build-essential postgresql-server-dev-$PG_MAJOR \
    && apt-get autoremove -y \
    && apt-mark unhold locales \
    && rm -rf /var/lib/apt/lists/*

RUN apt-get update \
    && apt-get install -y --no-install-recommends postgresql-$PG_MAJOR-postgis-3 \
    && rm -rf /var/lib/apt/lists/*
