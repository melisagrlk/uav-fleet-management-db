
# Database Normalization Analysis

## 1. Objective

This analysis evaluates the 10 core tables
against 1NF, 2NF, 3NF, BCNF, and 4NF.

The benchmark tables are outside the scope
of this normalization analysis.

The database is an offline academic simulation
using synthetic data.

## 2. Functional Dependencies

| Relation | Candidate Keys | Functional Dependencies |
|---|---|---|
| station | station_id; station_name | station_id -> station_name; station_name -> station_id |
| operator | operator_id | operator_id -> first_name, last_name |
| mission | mission_id | mission_id -> mission_name, operator_id |
| drone | drone_id; serial_no | drone_id -> serial_no, model; serial_no -> drone_id, model |
| drone_equipment | (drone_id, equip_type) | No non-trivial FD identified |
| telemetry_log | (drone_id, log_time) | (drone_id, log_time) -> sample_value |
| rotary_wing | drone_id | No non-trivial FD identified |
| fixed_wing | drone_id | No non-trivial FD identified |
| system_config | param_key | param_key -> param_value |
| audit_log | audit_id | audit_id -> event_time, table_name, operation_type, description |

## 3. First Normal Form (1NF)

All relations contain atomic attribute values.

Multivalued attributes are represented using
separate relations rather than repeating groups.

Result: All current relations satisfy 1NF.

## 4. Second Normal Form (2NF)

No partial dependencies have been identified.

Non-prime attributes are fully dependent on
their candidate keys.

Result: All current relations satisfy 2NF
under the stated functional dependencies.

## 5. Third Normal Form (3NF)

No functional dependencies violating the
3NF condition have been identified.

Result: All current relations satisfy 3NF
under the stated functional dependencies.

## 6. Boyce-Codd Normal Form (BCNF)

Every determinant of an identified non-trivial
functional dependency is a superkey.

Result: All current relations satisfy BCNF
under the stated functional dependencies.

## 7. Fourth Normal Form (4NF)

No independent non-trivial multivalued
dependencies with non-superkey determinants
have been identified.

Result: All current relations satisfy 4NF
under the stated dependency assumptions.

## 8. Normalization Summary

| Relation | 1NF | 2NF | 3NF | BCNF | 4NF |
|---|---|---|---|---|---|
| station | Yes | Yes | Yes | Yes | Yes |
| operator | Yes | Yes | Yes | Yes | Yes |
| mission | Yes | Yes | Yes | Yes | Yes |
| drone | Yes | Yes | Yes | Yes | Yes |
| drone_equipment | Yes | Yes | Yes | Yes | Yes |
| telemetry_log | Yes | Yes | Yes | Yes | Yes |
| rotary_wing | Yes | Yes | Yes | Yes | Yes |
| fixed_wing | Yes | Yes | Yes | Yes | Yes |
| system_config | Yes | Yes | Yes | Yes | Yes |
| audit_log | Yes | Yes | Yes | Yes | Yes |

## 9. Assumptions and Limitations

- The analysis applies to the 10 core tables.
- Specialization rules are checked by queries
  but are not enforced by the schema.
- Functional dependencies are based on the
  defined attribute semantics and constraints.
- No additional non-trivial dependencies
  are assumed.
- Normalization does not guarantee enforcement
  of all business rules.
- Specialization constraints require separate
  integrity validation.
- Future schema changes require a new
  normalization analysis.

## 10. Conclusion

The 10 core tables satisfy BCNF and 4NF
under the stated dependency assumptions.

No additional decomposition is required
based on the identified dependencies.
