# SQL vs NoSQL: comparison

| Aspect | Relational SQL databases | Document databases |
|---|---|---|
| Main data model | Tables, rows and columns | Collections of documents |
| Structure | Usually a defined schema | Flexible document structure; validation can be applied |
| Relationships | Keys and joins | Embedding and references |
| Querying | SQL | Product-specific document query language |
| Nested data | Often represented across related tables | Naturally represented with nested objects and arrays |
| Transactions | Mature ACID transaction support | Transaction capabilities vary; modern systems may support multi-document transactions |
| Common strengths | Integrity, joins, structured reporting | Nested records, flexible fields, aggregate-oriented access |
| Design concerns | Schema migrations, join/query optimisation | Duplication, validation, document size and reference management |

## Important qualifications

- NoSQL is a broad category, not one database model.
- Not every NoSQL product has the same guarantees or query features.
- Document databases are not automatically faster than relational databases.
- SQL systems can scale horizontally in various architectures; scaling depends on product and design.
- Flexible schema does not mean no schema or no validation.
- The correct choice depends on data shape, access patterns, relationships, consistency needs and operational constraints.
