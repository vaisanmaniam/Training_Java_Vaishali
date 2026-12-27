USE day9_insurance; DROP FUNCTION IF EXISTS fn_premium_with_no_claim_discount;
DELIMITER $$
CREATE FUNCTION fn_premium_with_no_claim_discount(p_premium DECIMAL(10,2),p_years INT) RETURNS DECIMAL(10,2) DETERMINISTIC
BEGIN DECLARE v_discount DECIMAL(5,2);
IF p_years>=5 THEN SET v_discount=20; ELSEIF p_years>=3 THEN SET v_discount=10; ELSEIF p_years>=1 THEN SET v_discount=5; 
ELSE SET v_discount=0; END IF;
RETURN ROUND(p_premium*(1-v_discount/100),2); END$$
DELIMITER ;
SELECT policy_number,premium,no_claim_years,fn_premium_with_no_claim_discount(premium,no_claim_years) discounted_premium FROM policy;
