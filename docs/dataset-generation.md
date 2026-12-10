# Synthetic Dataset Generation

## 1. Objective

The objective is to generate synthetic data for database
integrity validation and performance benchmarking.

All data generation operations are implemented using
MySQL 8.0 and SQL only.

No external programming language is required.

## 2. Dataset Structure

| Table | Record Count |
|---|---:|
| station | 3 |
| operator | 5 |
| system_config | 3 |
| benchmark_samples | 50000 |
| Total | 50011 |

## 3. Generation Method

The benchmark dataset was generated using:

- Stored Procedure
- WHILE loop
- RAND() function
- TIMESTAMPADD() function
- Transaction management
- Exception handling

Procedure: generate_benchmark_samples

## 4. Experimental Results

| Metric | Measured Result |
|---|---:|
| Generated samples | 50000 |
| Generation time | 5.42 seconds |
| Minimum value | 0.00 |
| Maximum value | 100.00 |
| Mean value | 49.91 |
| Standard deviation | 28.84 |
| Unique sample IDs | 50000 |
| NULL records | 0 |
| Invalid values | 0 |
| Duplicate timestamps | 0 |
| Timestamp range | 49999 seconds |
| Validation status | PASSED |

## 5. Dataset Validation

The following properties were validated:

- Record count
- Primary key uniqueness
- NULL values
- Numeric value ranges
- Timestamp uniqueness
- Descriptive statistics

## 6. Reproducibility

Execute the following SQL files in order on a
freshly initialized database:

1. data/seed/01_seed_base_data.sql
2. data/seed/02_generate_bulk_data.sql
3. sql/queries/05_dataset_validation.sql

The generation scripts should not be executed repeatedly
on an already populated database.

Randomly generated values and execution times may vary
between experiments.

## 7. Limitations

- All records are synthetic.
- The benchmark table is independent of the core
  relational tables.
- Not all relational tables contain synthetic records.
- Generation time represents a single experimental run.
- No real-world device data is collected.

## 8. Conclusion

A dataset containing 50000 synthetic benchmark samples
was successfully generated and validated using SQL only.