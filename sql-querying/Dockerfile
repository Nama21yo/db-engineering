FROM postgres:16

WORKDIR /work/sql-querying

COPY . /work/sql-querying

RUN chmod +x /work/sql-querying/run_all.sh

ENTRYPOINT ["/work/sql-querying/run_all.sh"]

