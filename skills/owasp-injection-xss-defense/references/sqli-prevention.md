# SQL Injection (SQLi) Prevention Checklist

SQL Injection occurs when untrusted input alters the structure of a database query.

## 1. Parameterized Queries & Safe ORM Usage
- **Rule:** Never build SQL strings with `+`, `%s`, or template literals (`SELECT * FROM users WHERE email = '${email}'`).
- **Safe patterns:**
  - PostgreSQL (`pg`): `pool.query('SELECT id, email FROM users WHERE email = $1', [email])`
  - MySQL (`mysql2`): `conn.execute('SELECT id FROM users WHERE email = ?', [email])`
  - Python (`psycopg` / SQLAlchemy): `cur.execute("SELECT id FROM users WHERE email = %s", (email,))`
  - ORMs (Prisma, Drizzle, TypeORM): Watch out for raw helpers (`$queryRawUnsafe`, `sql.raw()`, `Sequelize.literal()`)—always use tagged parameterized templates (`$queryRaw\`...\``) or bound parameters.

## 2. Dynamic Identifiers (`ORDER BY`, `LIMIT`, Column Selection)
- SQL placeholders cannot bind column names, table names, or sort directions (`ASC`/`DESC`).
- **Defense:** Map user input through an explicit **allowlist dictionary**:
  ```ts
  const SORT_COLUMNS = { created: 'created_at', price: 'price_cents' } as const;
  const col = SORT_COLUMNS[req.query.sort] ?? 'created_at';
  const dir = req.query.dir === 'asc' ? 'ASC' : 'DESC';
  ```

## 3. Stored Procedures, `LIKE` Wildcards & NoSQL Injection
- Escape `%` and `_` in user-supplied `LIKE` patterns to prevent wildcard CPU DoS.
- For NoSQL (MongoDB/Mongoose), reject object operators (`$ne`, `$gt`, `$where`, `$regex`) in request bodies using strict Zod/Joi string validation before querying.

## 4. Defense-in-Depth
- Connect the app using a **least-privilege DB user** (no `SUPERUSER`, `DROP`, or cross-schema access).
- Never return raw SQL errors or query strings in API responses (`500` error masking).
