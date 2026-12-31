USE day10_hospital;
DROP TRIGGER IF EXISTS trg_admission_bi; DROP TRIGGER IF EXISTS trg_admission_ai; DROP TRIGGER IF EXISTS trg_admission_au; DROP TRIGGER IF EXISTS trg_admission_ad;
DELIMITER $$
CREATE TRIGGER trg_admission_bi BEFORE INSERT ON admission FOR EACH ROW
BEGIN DECLARE v_capacity INT; DECLARE v_occupied INT;
SELECT capacity INTO v_capacity FROM ward WHERE ward_id=NEW.ward_id;
SELECT COUNT(*) INTO v_occupied FROM admission WHERE ward_id=NEW.ward_id AND admission_status='ADMITTED';
IF v_occupied>=v_capacity THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Ward is full; admission rejected'; END IF; END$$
CREATE TRIGGER trg_admission_ai AFTER INSERT ON admission FOR EACH ROW
BEGIN INSERT INTO admission_audit(admission_id,action_type,new_ward_id,new_status,changed_by) VALUES(NEW.admission_id,'INSERT',NEW.ward_id,NEW.admission_status,CURRENT_USER()); END$$
CREATE TRIGGER trg_admission_au AFTER UPDATE ON admission FOR EACH ROW
BEGIN INSERT INTO admission_audit(admission_id,action_type,old_ward_id,new_ward_id,old_status,new_status,changed_by) VALUES(NEW.admission_id,'UPDATE',OLD.ward_id,NEW.ward_id,OLD.admission_status,NEW.admission_status,CURRENT_USER()); END$$
CREATE TRIGGER trg_admission_ad AFTER DELETE ON admission FOR EACH ROW
BEGIN INSERT INTO admission_audit(admission_id,action_type,old_ward_id,old_status,changed_by) VALUES(OLD.admission_id,'DELETE',OLD.ward_id,OLD.admission_status,CURRENT_USER()); END$$
DELIMITER ;
