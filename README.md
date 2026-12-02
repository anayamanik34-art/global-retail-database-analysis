# Global Retail Database Analysis

A PostgreSQL portfolio project that explores a **synthetic** multi-region retail dataset. It demonstrates relational joins, common table expressions (CTEs), window functions, correlated subqueries, and business-focused analysis.

## Questions explored

- Which countries generate the most revenue in USD?
- How does monthly revenue change compared with the previous month?
- Which products lead each category?
- Who are the highest-value customers in each region?
- How much revenue is accumulated over time?

## Data model

\`regions → countries → stores\`, plus customers, products, orders, and order items. The order table stores a synthetic fixed USD conversion rate so cross-country totals are comparable. This is demonstration data, not real store or customer information.

## Run it

Requires PostgreSQL 14 or newer. Create an empty database, then run:

\`\`\`sh
psql -d retail_lab -f sql/01_schema.sql
psql -d retail_lab -f sql/02_seed_data.sql
psql -d retail_lab -f sql/03_analysis.sql
\`\`\`

The seed script is safe to rerun. The schema script creates the \`retail\` schema and tables. To reset the lab, run \`DROP SCHEMA retail CASCADE;\` before setup.

## SQL techniques

The analysis file is organized into six standalone queries. It includes multi-table joins, CTEs, \`LAG\`, \`ROW_NUMBER\`, running totals, conditional aggregation, and a correlated subquery.

## Structure

- \`sql/01_schema.sql\` — tables, keys, checks, and indexes
- \`sql/02_seed_data.sql\` — compact synthetic sample records
- \`sql/03_analysis.sql\` — analysis queries with comments

All amounts and names are fictional. Currency conversion values are fixed teaching assumptions, not live exchange rates.

## Screenshots and sample output

This is a SQL project without a graphical dashboard. The six commented analysis queries in sql/03_analysis.sql are the reviewable outputs; all data is synthetic.

## Tech stack

PostgreSQL 14+ · SQL (joins, CTEs, window functions, aggregation) · synthetic relational data.

## Business value

The queries demonstrate how a retail team could compare revenue across regions and time, rank products, and identify high-value customer groups using a consistent relational model.
