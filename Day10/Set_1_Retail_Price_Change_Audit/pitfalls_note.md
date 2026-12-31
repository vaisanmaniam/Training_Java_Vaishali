# Retail trigger pitfalls
1. Hidden logic: a normal UPDATE silently creates audit rows, so developers may miss side effects.
2. Cascading effects: trigger writes can activate further logic and complicate debugging/performance.
Application code is better for multi-step approval, external notifications, or workflows involving services. MySQL triggers are row-level: multi-row UPDATE invokes the trigger once per affected row. CURRENT_USER() records the database security account, not necessarily the human end user.
