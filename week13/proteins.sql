SELECT * FROM proteins;

explain select * from proteins where pid like "5TH%";

create index idx1 on proteins(pid);
alter table proteins drop index idx1;

create unique index idx2 on proteins(accession);

create unique index idx3 on proteins(accession, pid);

alter table proteins add constraint acc_pk primary key (accession);

show index from proteins;
