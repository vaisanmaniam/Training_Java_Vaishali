USE day9_telecom;
CREATE OR REPLACE VIEW vw_prepaid_subscribers AS SELECT subscriber_id,subscriber_name,phone,balance,plan_code,validity_end,
status FROM subscriber WHERE subscriber_type='PREPAID';
CREATE OR REPLACE VIEW vw_recharge_summary AS SELECT r.recharge_id,s.subscriber_name,s.phone,r.amount,r.plan_code,
r.recharged_at,r.balance_after FROM recharge_history r JOIN subscriber s ON s.subscriber_id=r.subscriber_id;
SELECT * FROM vw_prepaid_subscribers; SELECT * FROM vw_recharge_summary;
