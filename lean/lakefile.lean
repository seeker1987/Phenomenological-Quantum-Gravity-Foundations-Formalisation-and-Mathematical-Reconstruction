import Lake
open Lake DSL

package PQG where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

@[default_target]
lean_lib PQG where
  roots := #[`PQG]
