-- SQLite TCL test corpus: statements extracted from
-- SQLite's public test/*.test files by
-- tools/extract_sqlite_tcl.py. One statement per
-- chunk, separated by --# lines.
--#
SELECT round( asin(0.2), 7);
--#
SELECT asin('foo');
--#
SELECT round( atan(2), 7), round( atan(-2), 7);
--#
SELECT round( atan2(-2,2), 7), round( atan2(pi(),0), 7);
--#
SELECT ceiling(1.23), ceiling(-1.23);
--#
SELECT cos(pi());
--#
SELECT degrees(pi()), degrees(pi()/2);
--#
SELECT round( exp(2), 7), round( exp(-2), 7), exp(0);
--#
SELECT floor(1.23), floor(-1.23);
--#
SELECT round(ln(2),7), quote(ln(-2));
--#
SELECT log(2,65536), log(10,100), quote(log(1,100)), quote(log(0,100));
--#
SELECT log2(65536), quote(log2(-100)), quote(log2(0));
--#
SELECT round(log10(2),7), log10(100), quote(log10(-100));
--#
SELECT mod(234,10), 253%7, mod(29,9), 29%9;
--#
SELECT mod(34.5,3);
--#
SELECT pow(2,2), pow(2,-2);
--#
SELECT power(2,2), power(2,-2);
--#
SELECT round(radians(90),7);
--#
SELECT sign(-32), sign(0), sign(234);
--#
SELECT sin(pi()) BETWEEN -1.0e-15 AND 1.0e-15;
--#
SELECT sqrt(4), round(sqrt(20),7), quote(sqrt(-16));
--#
SELECT tan(pi()) BETWEEN -1.0e-15 AND 1.0e-15;
--#
SELECT round(tan(pi()+1),7);
--#
CREATE TABLE cross(cross,full,inner,left,natural,outer,right);
--#
CREATE TABLE full(cross,full,inner,left,natural,outer,right);
--#
CREATE TABLE inner(cross,full,inner,left,natural,outer,right);
--#
CREATE TABLE left(cross,full,inner,left,natural,outer,right);
--#
CREATE TABLE natural(cross,full,inner,left,natural,outer,right);
--#
CREATE TABLE outer(cross,full,inner,left,natural,outer,right);
--#
CREATE TABLE right(cross,full,inner,left,natural,outer,right);
--#
INSERT INTO cross VALUES(1,2,3,4,5,6,7);
--#
INSERT INTO full VALUES(1,2,3,4,5,6,7);
--#
INSERT INTO inner VALUES(1,2,3,4,5,6,7);
--#
INSERT INTO left VALUES(1,2,3,4,5,6,7);
--#
INSERT INTO natural VALUES(1,2,3,4,5,6,7);
--#
INSERT INTO outer VALUES(1,2,3,4,5,6,7);
--#
INSERT INTO right VALUES(1,2,3,4,5,6,7);
--#
SELECT cross(cross,full,inner,left,natural,outer,right) FROM cross;
--#
SELECT full(cross,full,inner,left,natural,outer,right) FROM full;
--#
SELECT inner(cross,full,inner,left,natural,outer,right) FROM inner;
--#
SELECT left(cross,full,inner,left,natural,outer,right) FROM left;
--#
SELECT natural(cross,full,inner,left,natural,outer,right) FROM natural;
--#
SELECT outer(cross,full,inner,left,natural,outer,right) FROM outer;
--#
SELECT right(cross,full,inner,left,natural,outer,right) FROM right;
--#
SELECT concat('abc',123,null,'xyz');
--#
SELECT typeof(concat(null));
--#
SELECT concat_ws(',',1,2,3,4,5,6,7,8,NULL,9,10,11,12);
--#
SELECT concat_ws(',',1,2,3,4,'',6,7,8,NULL,9,10,11,12);
--#
SELECT concat_ws(NULL,1,2,3,4,5,6,7,8,NULL,9,10,11,12);
--#
SELECT unistr('G\u00e4ste');
--#
SELECT unistr_quote(unistr('G\u00e4ste'));
--#
SELECT format('%#Q',unistr('G\u00e4ste'));
--#
SELECT concat();
--#
SELECT concat_ws();
--#
SELECT concat_ws(',');
--#
DETACH x IS #1;
--#
CREATE TABLE parameters (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_uuid_parent TEXT NOT NULL DEFAULT '',t_name TEXT NOT NULL,t_value TEXT NOT NULL DEFAULT '',b_blob BLOB,d_lastmodifdate DATE NOT NULL DEFAULT CURRENT_TIMESTAMP,i_tmp INTEGER NOT NULL DEFAULT 0);
--#
CREATE TABLE doctransaction (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL,t_mode VARCHAR(1) DEFAULT 'U' CHECK (t_mode IN ('U', 'R')),d_date DATE NOT NULL,t_savestep VARCHAR(1) DEFAULT 'N' CHECK (t_savestep IN ('Y', 'N')),i_parent INTEGER, t_refreshviews VARCHAR(1) DEFAULT 'Y' CHECK (t_refreshviews IN ('Y', 'N')));
--#
CREATE TABLE doctransactionitem (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, rd_doctransaction_id INTEGER NOT NULL,i_object_id INTEGER NOT NULL,t_object_table TEXT NOT NULL,t_action VARCHAR(1) DEFAULT 'I' CHECK (t_action IN ('I', 'U', 'D')),t_sqlorder TEXT NOT NULL DEFAULT '');
--#
CREATE TABLE doctransactionmsg (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, rd_doctransaction_id INTEGER NOT NULL,t_message TEXT NOT NULL DEFAULT '',t_popup VARCHAR(1) DEFAULT 'Y' CHECK (t_popup IN ('Y', 'N')));
--#
CREATE TABLE unit(id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL,t_symbol TEXT NOT NULL DEFAULT '',t_country TEXT NOT NULL DEFAULT '',t_type VARCHAR(1) NOT NULL DEFAULT 'C' CHECK (t_type IN ('1', '2', 'C', 'S', 'I', 'O')),t_internet_code TEXT NOT NULL DEFAULT '',i_nbdecimal INT NOT NULL DEFAULT 2,rd_unit_id INTEGER NOT NULL DEFAULT 0, t_source TEXT NOT NULL DEFAULT '');
--#
CREATE TABLE unitvalue(id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,rd_unit_id INTEGER NOT NULL,d_date DATE NOT NULL,f_quantity FLOAT NOT NULL CHECK (f_quantity>=0));
--#
CREATE TABLE bank (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL DEFAULT '',t_bank_number TEXT NOT NULL DEFAULT '',t_icon TEXT NOT NULL DEFAULT '');
--#
CREATE TABLE interest(id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,rd_account_id INTEGER NOT NULL,d_date DATE NOT NULL,f_rate FLOAT NOT NULL CHECK (f_rate>=0),t_income_value_date_mode VARCHAR(1) NOT NULL DEFAULT 'F' CHECK (t_income_value_date_mode IN ('F', '0', '1', '2', '3', '4', '5')),t_expenditure_value_date_mode VARCHAR(1) NOT NULL DEFAULT 'F' CHECK (t_expenditure_value_date_mode IN ('F', '0', '1', '2', '3', '4', '5')),t_base VARCHAR(3) NOT NULL DEFAULT '24' CHECK (t_base IN ('24', '360', '365')));
--#
CREATE TABLE operation(id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,i_group_id INTEGER NOT NULL DEFAULT 0,i_number INTEGER DEFAULT 0 CHECK (i_number>=0),d_date DATE NOT NULL DEFAULT '0000-00-00',rd_account_id INTEGER NOT NULL,t_mode TEXT NOT NULL DEFAULT '',r_payee_id INTEGER NOT NULL DEFAULT 0,t_comment TEXT NOT NULL DEFAULT '',rc_unit_id INTEGER NOT NULL,t_status VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_status IN ('N', 'P', 'Y')),t_bookmarked VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_bookmarked IN ('Y', 'N')),t_imported VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_imported IN ('Y', 'N', 'P', 'T')),t_template VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_template IN ('Y', 'N')),t_import_id TEXT NOT NULL DEFAULT '',i_tmp INTEGER NOT NULL DEFAULT 0,r_recurrentoperation_id INTEGER NOT NULL DEFAULT 0);
--#
CREATE TABLE operationbalance(id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,f_balance FLOAT NOT NULL DEFAULT 0,r_operation_id INTEGER NOT NULL);
--#
CREATE TABLE refund (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL DEFAULT '',t_comment TEXT NOT NULL DEFAULT '',t_close VARCHAR(1) DEFAULT 'N' CHECK (t_close IN ('Y', 'N')));
--#
CREATE TABLE payee (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL DEFAULT '',t_address TEXT NOT NULL DEFAULT '', t_bookmarked VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_bookmarked IN ('Y', 'N')));
--#
CREATE TABLE suboperation(id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_comment TEXT NOT NULL DEFAULT '',rd_operation_id INTEGER NOT NULL,r_category_id INTEGER NOT NULL DEFAULT 0,f_value FLOAT NOT NULL DEFAULT 0.0,i_tmp INTEGER NOT NULL DEFAULT 0,r_refund_id INTEGER NOT NULL DEFAULT 0, t_formula TEXT NOT NULL DEFAULT '');
--#
CREATE TABLE rule (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_description TEXT NOT NULL DEFAULT '',t_definition TEXT NOT NULL DEFAULT '',t_action_description TEXT NOT NULL DEFAULT '',t_action_definition TEXT NOT NULL DEFAULT '',t_action_type VARCHAR(1) DEFAULT 'S' CHECK (t_action_type IN ('S', 'U', 'A')),t_bookmarked VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_bookmarked IN ('Y', 'N')),f_sortorder FLOAT);
--#
CREATE TABLE budget (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,rc_category_id INTEGER NOT NULL DEFAULT 0,t_including_subcategories TEXT NOT NULL DEFAULT 'N' CHECK (t_including_subcategories IN ('Y', 'N')),f_budgeted FLOAT NOT NULL DEFAULT 0.0,f_budgeted_modified FLOAT NOT NULL DEFAULT 0.0,f_transferred FLOAT NOT NULL DEFAULT 0.0,i_year INTEGER NOT NULL DEFAULT 2010,i_month INTEGER NOT NULL DEFAULT 0 CHECK (i_month>=0 AND i_month<=12));
--#
CREATE TABLE budgetcategory(id INTEGER NOT NULL DEFAULT 0,id_category INTEGER NOT NULL DEFAULT 0);
--#
CREATE TABLE budgetrule (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,rc_category_id INTEGER NOT NULL DEFAULT 0,t_category_condition TEXT NOT NULL DEFAULT 'Y' CHECK (t_category_condition IN ('Y', 'N')),t_year_condition TEXT NOT NULL DEFAULT 'Y' CHECK (t_year_condition IN ('Y', 'N')),i_year INTEGER NOT NULL DEFAULT 2010,i_month INTEGER NOT NULL DEFAULT 0 CHECK (i_month>=0 AND i_month<=12),t_month_condition TEXT NOT NULL DEFAULT 'Y' CHECK (t_month_condition IN ('Y', 'N')),i_condition INTEGER NOT NULL DEFAULT 0 CHECK (i_condition IN (-1,0,1)),f_quantity FLOAT NOT NULL DEFAULT 0.0,t_absolute TEXT NOT NULL DEFAULT 'Y' CHECK (t_absolute IN ('Y', 'N')),rc_category_id_target INTEGER NOT NULL DEFAULT 0,t_category_target TEXT NOT NULL DEFAULT 'Y' CHECK (t_category_target IN ('Y', 'N')),t_rule TEXT NOT NULL DEFAULT 'N' CHECK (t_rule IN ('N', 'C', 'Y')));
--#
CREATE TABLE "recurrentoperation" (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,d_date DATE NOT NULL DEFAULT '0000-00-00',rd_operation_id INTEGER NOT NULL,i_period_increment INTEGER NOT NULL DEFAULT 1 CHECK (i_period_increment>=0),t_period_unit TEXT NOT NULL DEFAULT 'M' CHECK (t_period_unit IN ('D', 'W', 'M', 'Y')),t_auto_write VARCHAR(1) DEFAULT 'Y' CHECK (t_auto_write IN ('Y', 'N')),i_auto_write_days INTEGER NOT NULL DEFAULT 5 CHECK (i_auto_write_days>=0),t_warn VARCHAR(1) DEFAULT 'Y' CHECK (t_warn IN ('Y', 'N')),i_warn_days INTEGER NOT NULL DEFAULT 5 CHECK (i_warn_days>=0),t_times VARCHAR(1) DEFAULT 'N' CHECK (t_times IN ('Y', 'N')),i_nb_times INTEGER NOT NULL DEFAULT 1 CHECK (i_nb_times>=0));
--#
CREATE TABLE "category" (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL DEFAULT '' CHECK (t_name NOT LIKE '% > %'),t_fullname TEXT,rd_category_id INT,t_bookmarked VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_bookmarked IN ('Y', 'N')));
--#
CREATE TABLE "account"(id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL,t_number TEXT NOT NULL DEFAULT '',t_agency_number TEXT NOT NULL DEFAULT '',t_agency_address TEXT NOT NULL DEFAULT '',t_comment TEXT NOT NULL DEFAULT '',t_close VARCHAR(1) DEFAULT 'N' CHECK (t_close IN ('Y', 'N')),t_type VARCHAR(1) NOT NULL DEFAULT 'C' CHECK (t_type IN ('C', 'D', 'A', 'I', 'L', 'W', 'O')),t_bookmarked VARCHAR(1) NOT NULL DEFAULT 'N' CHECK (t_bookmarked IN ('Y', 'N')),rd_bank_id INTEGER NOT NULL);
--#
CREATE TABLE "node" (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,t_name TEXT NOT NULL DEFAULT '' CHECK (t_name NOT LIKE '% > %'),t_fullname TEXT,t_icon TEXT DEFAULT '',f_sortorder FLOAT,t_autostart VARCHAR(1) DEFAULT 'N' CHECK (t_autostart IN ('Y', 'N')),t_data TEXT,rd_node_id INT CONSTRAINT fk_id REFERENCES node(id) ON DELETE CASCADE);
--#
CREATE TABLE vm_category_display_tmp(
  id INT,
  t_name TEXT,
  t_fullname TEXT,
  rd_category_id INT,
  t_bookmarked TEXT,
  i_NBOPERATIONS,
  f_REALCURRENTAMOUNT
);
--#
CREATE TABLE vm_budget_tmp(
  id INT,
  rc_category_id INT,
  t_including_subcategories TEXT,
  f_budgeted REAL,
  f_budgeted_modified REAL,
  f_transferred REAL,
  i_year INT,
  i_month INT,
  t_CATEGORY,
  t_PERIOD,
  f_CURRENTAMOUNT,
  t_RULES
);
--#
CREATE INDEX idx_doctransaction_parent ON doctransaction (i_parent);
--#
CREATE INDEX idx_doctransactionitem_i_object_id ON doctransactionitem (i_object_id);
--#
CREATE INDEX idx_doctransactionitem_t_object_table ON doctransactionitem (t_object_table);
--#
CREATE INDEX idx_doctransactionitem_t_action ON doctransactionitem (t_action);
--#
CREATE INDEX idx_doctransactionitem_rd_doctransaction_id ON doctransactionitem (rd_doctransaction_id);
--#
CREATE INDEX idx_doctransactionitem_optimization ON doctransactionitem (rd_doctransaction_id, i_object_id, t_object_table, t_action, id);
--#
CREATE INDEX idx_unit_unit_id ON unitvalue(rd_unit_id);
--#
CREATE INDEX idx_account_bank_id ON account(rd_bank_id);
--#
CREATE INDEX idx_account_type ON account(t_type);
--#
CREATE INDEX idx_category_category_id ON category(rd_category_id);
--#
CREATE INDEX idx_category_t_fullname ON category(t_fullname);
--#
CREATE INDEX idx_operation_account_id ON operation (rd_account_id);
--#
CREATE INDEX idx_operation_tmp1_found_transfert ON operation (rc_unit_id, d_date);
--#
CREATE INDEX idx_operation_grouped_operation_id ON operation (i_group_id);
--#
CREATE INDEX idx_operation_i_number ON operation (i_number);
--#
CREATE INDEX idx_operation_i_tmp ON operation (i_tmp);
--#
CREATE INDEX idx_operation_rd_account_id ON operation (rd_account_id);
--#
CREATE INDEX idx_operation_rc_unit_id ON operation (rc_unit_id);
--#
CREATE INDEX idx_operation_t_status ON operation (t_status);
--#
CREATE INDEX idx_operation_t_import_id ON operation (t_import_id);
--#
CREATE INDEX idx_operation_t_template ON operation (t_template);
--#
CREATE INDEX idx_operation_d_date ON operation (d_date);
--#
CREATE INDEX idx_operationbalance_operation_id ON operationbalance (r_operation_id);
--#
CREATE INDEX idx_suboperation_operation_id ON suboperation (rd_operation_id);
--#
CREATE INDEX idx_suboperation_i_tmp ON suboperation (i_tmp);
--#
CREATE INDEX idx_suboperation_category_id ON suboperation (r_category_id);
--#
CREATE INDEX idx_suboperation_refund_id_id ON suboperation (r_refund_id);
--#
CREATE INDEX idx_recurrentoperation_rd_operation_id ON recurrentoperation (rd_operation_id);
--#
CREATE INDEX idx_refund_close ON refund(t_close);
--#
CREATE INDEX idx_interest_account_id ON interest (rd_account_id);
--#
CREATE INDEX idx_rule_action_type ON rule(t_action_type);
--#
CREATE INDEX idx_budget_category_id ON budget(rc_category_id);
--#
CREATE INDEX idx_budgetcategory_id ON budgetcategory (id);
--#
CREATE INDEX idx_budgetcategory_id_category ON budgetcategory (id_category);
--#
CREATE UNIQUE INDEX uidx_parameters_uuid_parent_name ON parameters (t_uuid_parent, t_name);
--#
CREATE UNIQUE INDEX uidx_node_parent_id_name ON node(t_name,rd_node_id);
--#
CREATE UNIQUE INDEX uidx_node_fullname ON node(t_fullname);
--#
CREATE UNIQUE INDEX uidx_unit_name ON unit(t_name);
--#
CREATE UNIQUE INDEX uidx_unit_symbol ON unit(t_symbol);
--#
CREATE UNIQUE INDEX uidx_unitvalue ON unitvalue(d_date,rd_unit_id);
--#
CREATE UNIQUE INDEX uidx_bank_name ON bank(t_name);
--#
CREATE UNIQUE INDEX uidx_account_name ON account(t_name);
--#
CREATE UNIQUE INDEX uidx_category_parent_id_name ON category(t_name,rd_category_id);
--#
CREATE UNIQUE INDEX uidx_category_fullname ON  category(t_fullname);
--#
CREATE UNIQUE INDEX uidx_refund_name ON refund(t_name);
--#
CREATE UNIQUE INDEX uidx_payee_name ON payee(t_name);
--#
CREATE UNIQUE INDEX uidx_interest ON interest(d_date,rd_account_id);
--#
CREATE UNIQUE INDEX uidx_budget ON budget(i_year,i_month, rc_category_id);
--#
CREATE VIEW v_node AS SELECT * from node;
--#
CREATE VIEW v_node_displayname AS SELECT *, t_fullname AS t_displayname from node;
--#
CREATE VIEW v_parameters_displayname AS SELECT *, t_name AS t_displayname from parameters;
--#
CREATE TRIGGER fkdc_parameters_parameters_uuid BEFORE DELETE ON parameters FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'parameters'; END;
--#
CREATE TRIGGER fkdc_node_parameters_uuid BEFORE DELETE ON node FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'node'; END;
--#
CREATE TRIGGER cpt_node_fullname1 AFTER INSERT ON node BEGIN UPDATE node SET t_fullname=CASE WHEN new.rd_node_id IS NULL OR new.rd_node_id='' OR new.rd_node_id=0 THEN new.t_name ELSE (SELECT c.t_fullname from node c where c.id=new.rd_node_id)||' > '||new.t_name END WHERE id=new.id;END;
--#
CREATE TRIGGER cpt_node_fullname2 AFTER UPDATE OF t_name, rd_node_id ON node BEGIN UPDATE node SET t_fullname=CASE WHEN new.rd_node_id IS NULL OR new.rd_node_id='' OR new.rd_node_id=0 THEN new.t_name ELSE (SELECT c.t_fullname from node c where c.id=new.rd_node_id)||' > '||new.t_name END WHERE id=new.id;UPDATE node SET t_name=t_name WHERE rd_node_id=new.id;END;
--#
CREATE TRIGGER fki_account_bank_rd_bank_id_id BEFORE INSERT ON account FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (bank est utilisé par account)
Nom de la contrainte : fki_account_bank_rd_bank_id_id')   WHERE NEW.rd_bank_id!=0 AND NEW.rd_bank_id!='' AND (SELECT id FROM bank WHERE id = NEW.rd_bank_id) IS NULL; END;
--#
CREATE TRIGGER fku_account_bank_rd_bank_id_id BEFORE UPDATE ON account FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (bank est utilisé par account)
Nom de la contrainte : fku_account_bank_rd_bank_id_id')       WHERE NEW.rd_bank_id!=0 AND NEW.rd_bank_id!='' AND (SELECT id FROM bank WHERE id = NEW.rd_bank_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_bank_account_id_rd_bank_id BEFORE DELETE ON bank FOR EACH ROW BEGIN     DELETE FROM account WHERE account.rd_bank_id = OLD.id; END;
--#
CREATE TRIGGER fki_budget_category_rc_category_id_id BEFORE INSERT ON budget FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (category est utilisé par budget)
Nom de la contrainte : fki_budget_category_rc_category_id_id')   WHERE NEW.rc_category_id!=0 AND NEW.rc_category_id!='' AND (SELECT id FROM category WHERE id = NEW.rc_category_id) IS NULL; END;
--#
CREATE TRIGGER fku_budget_category_rc_category_id_id BEFORE UPDATE ON budget FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (category est utilisé par budget)
Nom de la contrainte : fku_budget_category_rc_category_id_id')       WHERE NEW.rc_category_id!=0 AND NEW.rc_category_id!='' AND (SELECT id FROM category WHERE id = NEW.rc_category_id) IS NULL; END;
--#
CREATE TRIGGER fkd_budget_category_rc_category_id_id BEFORE DELETE ON category FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de détruire un objet (category est utilisé par budget)
Nom de la contrainte : fkd_budget_category_rc_category_id_id')     WHERE (SELECT rc_category_id FROM budget WHERE rc_category_id = OLD.id) IS NOT NULL; END;
--#
CREATE TRIGGER fki_budgetrule_category_rc_category_id_id BEFORE INSERT ON budgetrule FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (category est utilisé par budgetrule)
Nom de la contrainte : fki_budgetrule_category_rc_category_id_id')   WHERE NEW.rc_category_id!=0 AND NEW.rc_category_id!='' AND (SELECT id FROM category WHERE id = NEW.rc_category_id) IS NULL; END;
--#
CREATE TRIGGER fku_budgetrule_category_rc_category_id_id BEFORE UPDATE ON budgetrule FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (category est utilisé par budgetrule)
Nom de la contrainte : fku_budgetrule_category_rc_category_id_id')       WHERE NEW.rc_category_id!=0 AND NEW.rc_category_id!='' AND (SELECT id FROM category WHERE id = NEW.rc_category_id) IS NULL; END;
--#
CREATE TRIGGER fkd_budgetrule_category_rc_category_id_id BEFORE DELETE ON category FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de détruire un objet (category est utilisé par budgetrule)
Nom de la contrainte : fkd_budgetrule_category_rc_category_id_id')     WHERE (SELECT rc_category_id FROM budgetrule WHERE rc_category_id = OLD.id) IS NOT NULL; END;
--#
CREATE TRIGGER fki_budgetrule_category_rc_category_id_target_id BEFORE INSERT ON budgetrule FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (category est utilisé par budgetrule)
Nom de la contrainte : fki_budgetrule_category_rc_category_id_target_id')   WHERE NEW.rc_category_id_target!=0 AND NEW.rc_category_id_target!='' AND (SELECT id FROM category WHERE id = NEW.rc_category_id_target) IS NULL; END;
--#
CREATE TRIGGER fku_budgetrule_category_rc_category_id_target_id BEFORE UPDATE ON budgetrule FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (category est utilisé par budgetrule)
Nom de la contrainte : fku_budgetrule_category_rc_category_id_target_id')       WHERE NEW.rc_category_id_target!=0 AND NEW.rc_category_id_target!='' AND (SELECT id FROM category WHERE id = NEW.rc_category_id_target) IS NULL; END;
--#
CREATE TRIGGER fkd_budgetrule_category_rc_category_id_target_id BEFORE DELETE ON category FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de détruire un objet (category est utilisé par budgetrule)
Nom de la contrainte : fkd_budgetrule_category_rc_category_id_target_id')     WHERE (SELECT rc_category_id_target FROM budgetrule WHERE rc_category_id_target = OLD.id) IS NOT NULL; END;
--#
CREATE TRIGGER fki_category_category_rd_category_id_id BEFORE INSERT ON category FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (category est utilisé par category)
Nom de la contrainte : fki_category_category_rd_category_id_id')   WHERE NEW.rd_category_id!=0 AND NEW.rd_category_id!='' AND (SELECT id FROM category WHERE id = NEW.rd_category_id) IS NULL; END;
--#
CREATE TRIGGER fku_category_category_rd_category_id_id BEFORE UPDATE ON category FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (category est utilisé par category)
Nom de la contrainte : fku_category_category_rd_category_id_id')       WHERE NEW.rd_category_id!=0 AND NEW.rd_category_id!='' AND (SELECT id FROM category WHERE id = NEW.rd_category_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_category_category_id_rd_category_id BEFORE DELETE ON category FOR EACH ROW BEGIN     DELETE FROM category WHERE category.rd_category_id = OLD.id; END;
--#
CREATE TRIGGER fki_doctransactionitem_doctransaction_rd_doctransaction_id_id BEFORE INSERT ON doctransactionitem FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (doctransaction est utilisé par doctransactionitem)
Nom de la contrainte : fki_doctransactionitem_doctransaction_rd_doctransaction_id_id')   WHERE NEW.rd_doctransaction_id!=0 AND NEW.rd_doctransaction_id!='' AND (SELECT id FROM doctransaction WHERE id = NEW.rd_doctransaction_id) IS NULL; END;
--#
CREATE TRIGGER fku_doctransactionitem_doctransaction_rd_doctransaction_id_id BEFORE UPDATE ON doctransactionitem FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (doctransaction est utilisé par doctransactionitem)
Nom de la contrainte : fku_doctransactionitem_doctransaction_rd_doctransaction_id_id')       WHERE NEW.rd_doctransaction_id!=0 AND NEW.rd_doctransaction_id!='' AND (SELECT id FROM doctransaction WHERE id = NEW.rd_doctransaction_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_doctransaction_doctransactionitem_id_rd_doctransaction_id BEFORE DELETE ON doctransaction FOR EACH ROW BEGIN     DELETE FROM doctransactionitem WHERE doctransactionitem.rd_doctransaction_id = OLD.id; END;
--#
CREATE TRIGGER fki_doctransactionmsg_doctransaction_rd_doctransaction_id_id BEFORE INSERT ON doctransactionmsg FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (doctransaction est utilisé par doctransactionmsg)
Nom de la contrainte : fki_doctransactionmsg_doctransaction_rd_doctransaction_id_id')   WHERE NEW.rd_doctransaction_id!=0 AND NEW.rd_doctransaction_id!='' AND (SELECT id FROM doctransaction WHERE id = NEW.rd_doctransaction_id) IS NULL; END;
--#
CREATE TRIGGER fku_doctransactionmsg_doctransaction_rd_doctransaction_id_id BEFORE UPDATE ON doctransactionmsg FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (doctransaction est utilisé par doctransactionmsg)
Nom de la contrainte : fku_doctransactionmsg_doctransaction_rd_doctransaction_id_id')       WHERE NEW.rd_doctransaction_id!=0 AND NEW.rd_doctransaction_id!='' AND (SELECT id FROM doctransaction WHERE id = NEW.rd_doctransaction_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_doctransaction_doctransactionmsg_id_rd_doctransaction_id BEFORE DELETE ON doctransaction FOR EACH ROW BEGIN     DELETE FROM doctransactionmsg WHERE doctransactionmsg.rd_doctransaction_id = OLD.id; END;
--#
CREATE TRIGGER fki_interest_account_rd_account_id_id BEFORE INSERT ON interest FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (account est utilisé par interest)
Nom de la contrainte : fki_interest_account_rd_account_id_id')   WHERE NEW.rd_account_id!=0 AND NEW.rd_account_id!='' AND (SELECT id FROM account WHERE id = NEW.rd_account_id) IS NULL; END;
--#
CREATE TRIGGER fku_interest_account_rd_account_id_id BEFORE UPDATE ON interest FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (account est utilisé par interest)
Nom de la contrainte : fku_interest_account_rd_account_id_id')       WHERE NEW.rd_account_id!=0 AND NEW.rd_account_id!='' AND (SELECT id FROM account WHERE id = NEW.rd_account_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_account_interest_id_rd_account_id BEFORE DELETE ON account FOR EACH ROW BEGIN     DELETE FROM interest WHERE interest.rd_account_id = OLD.id; END;
--#
CREATE TRIGGER fki_node_node_rd_node_id_id BEFORE INSERT ON node FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (node est utilisé par node)
Nom de la contrainte : fki_node_node_rd_node_id_id')   WHERE NEW.rd_node_id!=0 AND NEW.rd_node_id!='' AND (SELECT id FROM node WHERE id = NEW.rd_node_id) IS NULL; END;
--#
CREATE TRIGGER fku_node_node_rd_node_id_id BEFORE UPDATE ON node FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (node est utilisé par node)
Nom de la contrainte : fku_node_node_rd_node_id_id')       WHERE NEW.rd_node_id!=0 AND NEW.rd_node_id!='' AND (SELECT id FROM node WHERE id = NEW.rd_node_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_node_node_id_rd_node_id BEFORE DELETE ON node FOR EACH ROW BEGIN     DELETE FROM node WHERE node.rd_node_id = OLD.id; END;
--#
CREATE TRIGGER fki_operation_account_rd_account_id_id BEFORE INSERT ON operation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (account est utilisé par operation)
Nom de la contrainte : fki_operation_account_rd_account_id_id')   WHERE NEW.rd_account_id!=0 AND NEW.rd_account_id!='' AND (SELECT id FROM account WHERE id = NEW.rd_account_id) IS NULL; END;
--#
CREATE TRIGGER fku_operation_account_rd_account_id_id BEFORE UPDATE ON operation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (account est utilisé par operation)
Nom de la contrainte : fku_operation_account_rd_account_id_id')       WHERE NEW.rd_account_id!=0 AND NEW.rd_account_id!='' AND (SELECT id FROM account WHERE id = NEW.rd_account_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_account_operation_id_rd_account_id BEFORE DELETE ON account FOR EACH ROW BEGIN     DELETE FROM operation WHERE operation.rd_account_id = OLD.id; END;
--#
CREATE TRIGGER fki_operation_payee_r_payee_id_id BEFORE INSERT ON operation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (payee est utilisé par operation)
Nom de la contrainte : fki_operation_payee_r_payee_id_id')   WHERE NEW.r_payee_id!=0 AND NEW.r_payee_id!='' AND (SELECT id FROM payee WHERE id = NEW.r_payee_id) IS NULL; END;
--#
CREATE TRIGGER fku_operation_payee_r_payee_id_id BEFORE UPDATE ON operation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (payee est utilisé par operation)
Nom de la contrainte : fku_operation_payee_r_payee_id_id')       WHERE NEW.r_payee_id!=0 AND NEW.r_payee_id!='' AND (SELECT id FROM payee WHERE id = NEW.r_payee_id) IS NULL; END;
--#
CREATE TRIGGER fkd_operation_payee_r_payee_id_id BEFORE DELETE ON payee FOR EACH ROW BEGIN     UPDATE operation SET r_payee_id=0 WHERE r_payee_id=OLD.id; END;
--#
CREATE TRIGGER fki_operation_unit_rc_unit_id_id BEFORE INSERT ON operation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (unit est utilisé par operation)
Nom de la contrainte : fki_operation_unit_rc_unit_id_id')   WHERE NEW.rc_unit_id!=0 AND NEW.rc_unit_id!='' AND (SELECT id FROM unit WHERE id = NEW.rc_unit_id) IS NULL; END;
--#
CREATE TRIGGER fku_operation_unit_rc_unit_id_id BEFORE UPDATE ON operation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (unit est utilisé par operation)
Nom de la contrainte : fku_operation_unit_rc_unit_id_id')       WHERE NEW.rc_unit_id!=0 AND NEW.rc_unit_id!='' AND (SELECT id FROM unit WHERE id = NEW.rc_unit_id) IS NULL; END;
--#
CREATE TRIGGER fkd_operation_unit_rc_unit_id_id BEFORE DELETE ON unit FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de détruire un objet (unit est utilisé par operation)
Nom de la contrainte : fkd_operation_unit_rc_unit_id_id')     WHERE (SELECT rc_unit_id FROM operation WHERE rc_unit_id = OLD.id) IS NOT NULL; END;
--#
CREATE TRIGGER fki_operation_recurrentoperation_r_recurrentoperation_id_id BEFORE INSERT ON operation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (recurrentoperation est utilisé par operation)
Nom de la contrainte : fki_operation_recurrentoperation_r_recurrentoperation_id_id')   WHERE NEW.r_recurrentoperation_id!=0 AND NEW.r_recurrentoperation_id!='' AND (SELECT id FROM recurrentoperation WHERE id = NEW.r_recurrentoperation_id) IS NULL; END;
--#
CREATE TRIGGER fku_operation_recurrentoperation_r_recurrentoperation_id_id BEFORE UPDATE ON operation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (recurrentoperation est utilisé par operation)
Nom de la contrainte : fku_operation_recurrentoperation_r_recurrentoperation_id_id')       WHERE NEW.r_recurrentoperation_id!=0 AND NEW.r_recurrentoperation_id!='' AND (SELECT id FROM recurrentoperation WHERE id = NEW.r_recurrentoperation_id) IS NULL; END;
--#
CREATE TRIGGER fkd_operation_recurrentoperation_r_recurrentoperation_id_id BEFORE DELETE ON recurrentoperation FOR EACH ROW BEGIN     UPDATE operation SET r_recurrentoperation_id=0 WHERE r_recurrentoperation_id=OLD.id; END;
--#
CREATE TRIGGER fki_operationbalance_operation_r_operation_id_id BEFORE INSERT ON operationbalance FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (operation est utilisé par operationbalance)
Nom de la contrainte : fki_operationbalance_operation_r_operation_id_id')   WHERE NEW.r_operation_id!=0 AND NEW.r_operation_id!='' AND (SELECT id FROM operation WHERE id = NEW.r_operation_id) IS NULL; END;
--#
CREATE TRIGGER fku_operationbalance_operation_r_operation_id_id BEFORE UPDATE ON operationbalance FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (operation est utilisé par operationbalance)
Nom de la contrainte : fku_operationbalance_operation_r_operation_id_id')       WHERE NEW.r_operation_id!=0 AND NEW.r_operation_id!='' AND (SELECT id FROM operation WHERE id = NEW.r_operation_id) IS NULL; END;
--#
CREATE TRIGGER fkd_operationbalance_operation_r_operation_id_id BEFORE DELETE ON operation FOR EACH ROW BEGIN     UPDATE operationbalance SET r_operation_id=0 WHERE r_operation_id=OLD.id; END;
--#
CREATE TRIGGER fki_recurrentoperation_operation_rd_operation_id_id BEFORE INSERT ON recurrentoperation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (operation est utilisé par recurrentoperation)
Nom de la contrainte : fki_recurrentoperation_operation_rd_operation_id_id')   WHERE NEW.rd_operation_id!=0 AND NEW.rd_operation_id!='' AND (SELECT id FROM operation WHERE id = NEW.rd_operation_id) IS NULL; END;
--#
CREATE TRIGGER fku_recurrentoperation_operation_rd_operation_id_id BEFORE UPDATE ON recurrentoperation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (operation est utilisé par recurrentoperation)
Nom de la contrainte : fku_recurrentoperation_operation_rd_operation_id_id')       WHERE NEW.rd_operation_id!=0 AND NEW.rd_operation_id!='' AND (SELECT id FROM operation WHERE id = NEW.rd_operation_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_operation_recurrentoperation_id_rd_operation_id BEFORE DELETE ON operation FOR EACH ROW BEGIN     DELETE FROM recurrentoperation WHERE recurrentoperation.rd_operation_id = OLD.id; END;
--#
CREATE TRIGGER fki_suboperation_operation_rd_operation_id_id BEFORE INSERT ON suboperation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (operation est utilisé par suboperation)
Nom de la contrainte : fki_suboperation_operation_rd_operation_id_id')   WHERE NEW.rd_operation_id!=0 AND NEW.rd_operation_id!='' AND (SELECT id FROM operation WHERE id = NEW.rd_operation_id) IS NULL; END;
--#
CREATE TRIGGER fku_suboperation_operation_rd_operation_id_id BEFORE UPDATE ON suboperation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (operation est utilisé par suboperation)
Nom de la contrainte : fku_suboperation_operation_rd_operation_id_id')       WHERE NEW.rd_operation_id!=0 AND NEW.rd_operation_id!='' AND (SELECT id FROM operation WHERE id = NEW.rd_operation_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_operation_suboperation_id_rd_operation_id BEFORE DELETE ON operation FOR EACH ROW BEGIN     DELETE FROM suboperation WHERE suboperation.rd_operation_id = OLD.id; END;
--#
CREATE TRIGGER fki_suboperation_category_r_category_id_id BEFORE INSERT ON suboperation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (category est utilisé par suboperation)
Nom de la contrainte : fki_suboperation_category_r_category_id_id')   WHERE NEW.r_category_id!=0 AND NEW.r_category_id!='' AND (SELECT id FROM category WHERE id = NEW.r_category_id) IS NULL; END;
--#
CREATE TRIGGER fku_suboperation_category_r_category_id_id BEFORE UPDATE ON suboperation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (category est utilisé par suboperation)
Nom de la contrainte : fku_suboperation_category_r_category_id_id')       WHERE NEW.r_category_id!=0 AND NEW.r_category_id!='' AND (SELECT id FROM category WHERE id = NEW.r_category_id) IS NULL; END;
--#
CREATE TRIGGER fkd_suboperation_category_r_category_id_id BEFORE DELETE ON category FOR EACH ROW BEGIN     UPDATE suboperation SET r_category_id=0 WHERE r_category_id=OLD.id; END;
--#
CREATE TRIGGER fki_suboperation_refund_r_refund_id_id BEFORE INSERT ON suboperation FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (refund est utilisé par suboperation)
Nom de la contrainte : fki_suboperation_refund_r_refund_id_id')   WHERE NEW.r_refund_id!=0 AND NEW.r_refund_id!='' AND (SELECT id FROM refund WHERE id = NEW.r_refund_id) IS NULL; END;
--#
CREATE TRIGGER fku_suboperation_refund_r_refund_id_id BEFORE UPDATE ON suboperation FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (refund est utilisé par suboperation)
Nom de la contrainte : fku_suboperation_refund_r_refund_id_id')       WHERE NEW.r_refund_id!=0 AND NEW.r_refund_id!='' AND (SELECT id FROM refund WHERE id = NEW.r_refund_id) IS NULL; END;
--#
CREATE TRIGGER fkd_suboperation_refund_r_refund_id_id BEFORE DELETE ON refund FOR EACH ROW BEGIN     UPDATE suboperation SET r_refund_id=0 WHERE r_refund_id=OLD.id; END;
--#
CREATE TRIGGER fki_unit_unit_rd_unit_id_id BEFORE INSERT ON unit FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (unit est utilisé par unit)
Nom de la contrainte : fki_unit_unit_rd_unit_id_id')   WHERE NEW.rd_unit_id!=0 AND NEW.rd_unit_id!='' AND (SELECT id FROM unit WHERE id = NEW.rd_unit_id) IS NULL; END;
--#
CREATE TRIGGER fku_unit_unit_rd_unit_id_id BEFORE UPDATE ON unit FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (unit est utilisé par unit)
Nom de la contrainte : fku_unit_unit_rd_unit_id_id')       WHERE NEW.rd_unit_id!=0 AND NEW.rd_unit_id!='' AND (SELECT id FROM unit WHERE id = NEW.rd_unit_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_unit_unit_id_rd_unit_id BEFORE DELETE ON unit FOR EACH ROW BEGIN     DELETE FROM unit WHERE unit.rd_unit_id = OLD.id; END;
--#
CREATE TRIGGER fki_unitvalue_unit_rd_unit_id_id BEFORE INSERT ON unitvalue FOR EACH ROW BEGIN   SELECT RAISE(ABORT, 'Impossible d''ajouter un objet (unit est utilisé par unitvalue)
Nom de la contrainte : fki_unitvalue_unit_rd_unit_id_id')   WHERE NEW.rd_unit_id!=0 AND NEW.rd_unit_id!='' AND (SELECT id FROM unit WHERE id = NEW.rd_unit_id) IS NULL; END;
--#
CREATE TRIGGER fku_unitvalue_unit_rd_unit_id_id BEFORE UPDATE ON unitvalue FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de modifier un objet (unit est utilisé par unitvalue)
Nom de la contrainte : fku_unitvalue_unit_rd_unit_id_id')       WHERE NEW.rd_unit_id!=0 AND NEW.rd_unit_id!='' AND (SELECT id FROM unit WHERE id = NEW.rd_unit_id) IS NULL; END;
--#
CREATE TRIGGER fkdc_unit_unitvalue_id_rd_unit_id BEFORE DELETE ON unit FOR EACH ROW BEGIN     DELETE FROM unitvalue WHERE unitvalue.rd_unit_id = OLD.id; END;
--#
CREATE TRIGGER fkd_vm_budget_tmp_category_rc_category_id_id BEFORE DELETE ON category FOR EACH ROW BEGIN     SELECT RAISE(ABORT, 'Impossible de détruire un objet (category est utilisé par vm_budget_tmp)
Nom de la contrainte : fkd_vm_budget_tmp_category_rc_category_id_id')     WHERE (SELECT rc_category_id FROM vm_budget_tmp WHERE rc_category_id = OLD.id) IS NOT NULL; END;
--#
CREATE TRIGGER fkdc_category_vm_category_display_tmp_id_rd_category_id BEFORE DELETE ON category FOR EACH ROW BEGIN     DELETE FROM vm_category_display_tmp WHERE vm_category_display_tmp.rd_category_id = OLD.id; END;
--#
CREATE VIEW v_unit_displayname AS SELECT *, t_name||' ('||t_symbol||')' AS t_displayname FROM unit;
--#
CREATE VIEW v_unit_tmp1 AS SELECT *,(SELECT count(*) FROM unitvalue s WHERE s.rd_unit_id=unit.id) AS i_NBVALUES, (CASE WHEN unit.rd_unit_id=0 THEN '' ELSE (SELECT (CASE WHEN s.t_symbol!='' THEN s.t_symbol ELSE s.t_name END) FROM unit s WHERE s.id=unit.rd_unit_id) END) AS t_UNIT,(CASE unit.t_type WHEN '1' THEN 'Monnaie principale' WHEN '2' THEN 'Monnaie secondaire' WHEN 'C' THEN 'Monnaie' WHEN 'S' THEN 'Action' WHEN 'I' THEN 'Indice' ELSE 'Objet' END) AS t_TYPENLS, (SELECT MIN(s.d_date) FROM  unitvalue s WHERE s.rd_unit_id=unit.id) AS d_MINDATE, (SELECT MAX(s.d_date) FROM  unitvalue s WHERE s.rd_unit_id=unit.id) AS d_MAXDATE from unit;
--#
CREATE VIEW v_unit_tmp2 AS SELECT *,CASE WHEN v_unit_tmp1.t_type='1' THEN 1 ELSE IFNULL((SELECT s.f_quantity FROM unitvalue s WHERE s.rd_unit_id=v_unit_tmp1.id AND s.d_date=v_unit_tmp1.d_MAXDATE),1) END AS f_LASTVALUE from v_unit_tmp1;
--#
CREATE VIEW v_unit AS SELECT *,v_unit_tmp2.f_LASTVALUE*IFNULL((SELECT s2.f_LASTVALUE FROM v_unit_tmp2 s2 WHERE s2.id=v_unit_tmp2.rd_unit_id) , 1) AS f_CURRENTAMOUNT from v_unit_tmp2;
--#
CREATE VIEW v_unitvalue_displayname AS SELECT *, (SELECT t_displayname FROM v_unit_displayname WHERE unitvalue.rd_unit_id=v_unit_displayname.id)||' '||STRFTIME('%d/%m/%Y',d_date) AS t_displayname FROM unitvalue;
--#
CREATE VIEW v_unitvalue AS SELECT * FROM unitvalue;
--#
CREATE VIEW v_suboperation AS SELECT * FROM suboperation;
--#
CREATE VIEW v_operation_numbers AS SELECT DISTINCT i_number, rd_account_id FROM operation;
--#
CREATE VIEW v_operation_next_numbers AS SELECT T1.i_number+1 AS i_number FROM v_operation_numbers AS T1 LEFT OUTER JOIN v_operation_numbers T2 ON T2.rd_account_id=T1.rd_account_id AND T2.i_number=T1.i_number+1 WHERE T1.i_number!=0 AND (T2.i_number IS NULL) ORDER BY T1.i_number;
--#
CREATE VIEW v_operation_tmp1 AS SELECT *,(SELECT t_name FROM payee s WHERE s.id=operation.r_payee_id) AS t_PAYEE,(SELECT TOTAL(s.f_value) FROM suboperation s WHERE s.rd_operation_id=operation.ID) AS f_QUANTITY,(SELECT count(*) FROM suboperation s WHERE s.rd_operation_id=operation.ID) AS i_NBSUBCATEGORY FROM operation;
--#
CREATE VIEW v_operation AS SELECT *,(SELECT s.id FROM suboperation s WHERE s.rd_operation_id=v_operation_tmp1.id AND ABS(s.f_value)=(SELECT MAX(ABS(s2.f_value)) FROM suboperation s2 WHERE s2.rd_operation_id=v_operation_tmp1.id)) AS i_MOSTIMPSUBOP,((SELECT s.f_CURRENTAMOUNT FROM v_unit s WHERE s.id=v_operation_tmp1.rc_unit_id)*v_operation_tmp1.f_QUANTITY) AS f_CURRENTAMOUNT, (CASE WHEN v_operation_tmp1.i_group_id<>0 AND EXISTS (SELECT 1 FROM account a WHERE v_operation_tmp1.rd_account_id=a.id AND a.t_type<>'L') AND EXISTS (SELECT 1 FROM v_operation_tmp1 op2, account a WHERE op2.i_group_id=v_operation_tmp1.i_group_id AND op2.rd_account_id=a.id AND a.t_type<>'L' AND op2.rc_unit_id=v_operation_tmp1.rc_unit_id AND op2.f_QUANTITY=-v_operation_tmp1.f_QUANTITY) THEN 'Y' ELSE 'N' END) AS t_TRANSFER FROM v_operation_tmp1;
--#
CREATE VIEW v_operation_displayname AS SELECT *, STRFTIME('%d/%m/%Y',d_date)||' '||IFNULL(t_PAYEE,'')||' '||v_operation.f_CURRENTAMOUNT||' '||(SELECT (CASE WHEN s.t_symbol!='' THEN s.t_symbol ELSE s.t_name END) FROM unit s WHERE s.id=v_operation.rc_unit_id) AS t_displayname FROM v_operation;
--#
CREATE VIEW v_operation_delete AS SELECT *, (CASE WHEN t_status='Y' THEN 'Vous n''êtes pas autorisé à détruire cette opération car en état « rapproché »' END) t_delete_message FROM operation;
--#
CREATE VIEW v_account AS SELECT *,(SELECT MAX(s.d_date) FROM  interest s WHERE s.rd_account_id=account.id) AS d_MAXDATE, (SELECT TOTAL(s.f_CURRENTAMOUNT) FROM v_operation s WHERE s.rd_account_id=account.id AND s.t_template='N') AS f_CURRENTAMOUNT FROM account;
--#
CREATE VIEW v_account_delete AS SELECT *, (CASE WHEN EXISTS(SELECT 1 FROM operation WHERE rd_account_id=account.id AND d_date<>'0000-00-00' AND t_template='N' AND t_status='Y') THEN 'Vous n''êtes pas autorisé à détruire ce compte car il contient des opérations rapprochées' END) t_delete_message FROM account;
--#
CREATE VIEW v_bank_displayname AS SELECT *, t_name AS t_displayname FROM bank;
--#
CREATE VIEW v_account_displayname AS SELECT *, (SELECT t_displayname FROM v_bank_displayname WHERE account.rd_bank_id=v_bank_displayname.id)||'-'||t_name AS t_displayname FROM account;
--#
CREATE VIEW v_bank AS SELECT *,(SELECT TOTAL(s.f_CURRENTAMOUNT) FROM v_account s WHERE s.rd_bank_id=bank.id) AS f_CURRENTAMOUNT FROM bank;
--#
CREATE VIEW v_category_displayname AS SELECT *, t_fullname AS t_displayname FROM category;
--#
CREATE VIEW v_category AS SELECT * FROM category;
--#
CREATE VIEW v_recurrentoperation AS SELECT *,i_period_increment||' '||(CASE t_period_unit WHEN 'Y' THEN 'année(s)' WHEN 'M' THEN 'mois' WHEN 'W' THEN 'semaine(s)' ELSE 'jour(s)' END) AS t_PERIODNLS FROM recurrentoperation;
--#
CREATE VIEW v_recurrentoperation_displayname AS SELECT *, STRFTIME('%d/%m/%Y',d_date)||' '||SUBSTR((SELECT t_displayname FROM v_operation_displayname WHERE v_operation_displayname.id=v_recurrentoperation.rd_operation_id), 11) AS t_displayname FROM v_recurrentoperation;
--#
CREATE VIEW v_unitvalue_display AS SELECT *,IFNULL((SELECT (CASE WHEN s.t_symbol!='' THEN s.t_symbol ELSE s.t_name END) FROM unit s WHERE s.id=(SELECT s2.rd_unit_id FROM unit s2 WHERE s2.id=unitvalue.rd_unit_id)),'') AS t_UNIT,STRFTIME('%Y-%m',unitvalue.d_date) AS d_DATEMONTH,STRFTIME('%Y',unitvalue.d_date) AS d_DATEYEAR FROM unitvalue;
--#
CREATE VIEW v_suboperation_display AS SELECT *,IFNULL((SELECT s.t_fullname FROM category s WHERE s.id=v_suboperation.r_category_id),'') AS t_CATEGORY, IFNULL((SELECT s.t_name FROM refund s WHERE s.id=v_suboperation.r_refund_id),'') AS t_REFUND, (CASE WHEN v_suboperation.f_value>=0 THEN v_suboperation.f_value ELSE 0 END) AS f_VALUE_INCOME, (CASE WHEN v_suboperation.f_value<=0 THEN v_suboperation.f_value ELSE 0 END) AS f_VALUE_EXPENSE FROM v_suboperation;
--#
CREATE VIEW v_suboperation_displayname AS SELECT *, t_CATEGORY||' : '||f_value AS t_displayname FROM v_suboperation_display;
--#
CREATE VIEW v_operation_display_all AS SELECT *,(SELECT s.t_name FROM account s WHERE s.id=v_operation.rd_account_id) AS t_ACCOUNT,(SELECT (CASE WHEN s.t_symbol!='' THEN s.t_symbol ELSE s.t_name END) FROM unit s WHERE s.id=v_operation.rc_unit_id) AS t_UNIT,(SELECT s.t_CATEGORY FROM v_suboperation_display s WHERE s.id=v_operation.i_MOSTIMPSUBOP) AS t_CATEGORY,(SELECT s.t_REFUND FROM v_suboperation_display s WHERE s.id=v_operation.i_MOSTIMPSUBOP) AS t_REFUND,(CASE WHEN v_operation.f_QUANTITY<0 THEN '-' WHEN v_operation.f_QUANTITY=0 THEN '' ELSE '+' END) AS t_TYPEEXPENSE, (CASE WHEN v_operation.f_QUANTITY<=0 THEN 'Dépense' ELSE 'Revenu' END) AS t_TYPEEXPENSENLS, STRFTIME('%Y-W%W',v_operation.d_date) AS d_DATEWEEK,STRFTIME('%Y-%m',v_operation.d_date) AS d_DATEMONTH,STRFTIME('%Y',v_operation.d_date)||'-Q'||(CASE WHEN STRFTIME('%m',v_operation.d_date)<='03' THEN '1' WHEN STRFTIME('%m',v_operation.d_date)<='06' THEN '2' WHEN STRFTIME('%m',v_operation.d_date)<='09' THEN '3' ELSE '4' END) AS d_DATEQUARTER, STRFTIME('%Y',v_operation.d_date)||'-S'||(CASE WHEN STRFTIME('%m',v_operation.d_date)<='06' THEN '1' ELSE '2' END) AS d_DATESEMESTER, STRFTIME('%Y',v_operation.d_date) AS d_DATEYEAR, (SELECT count(*) FROM v_recurrentoperation s WHERE s.rd_operation_id=v_operation.id) AS i_NBRECURRENT,  (CASE WHEN v_operation.f_QUANTITY>=0 THEN v_operation.f_QUANTITY ELSE 0 END) AS f_QUANTITY_INCOME, (CASE WHEN v_operation.f_QUANTITY<=0 THEN v_operation.f_QUANTITY ELSE 0 END) AS f_QUANTITY_EXPENSE, (SELECT o2.f_balance FROM operationbalance o2 WHERE o2.r_operation_id=v_operation.id ) AS f_BALANCE, (CASE WHEN v_operation.f_QUANTITY>=0 THEN v_operation.f_CURRENTAMOUNT ELSE 0 END) AS f_CURRENTAMOUNT_INCOME, (CASE WHEN v_operation.f_QUANTITY<=0 THEN v_operation.f_CURRENTAMOUNT ELSE 0 END) AS f_CURRENTAMOUNT_EXPENSE FROM v_operation;
--#
CREATE VIEW v_operation_template_display AS SELECT * FROM v_operation_display_all WHERE t_template='Y';
--#
CREATE VIEW v_operation_display AS SELECT * FROM v_operation_display_all WHERE d_date!='0000-00-00' AND t_template='N';
--#
CREATE VIEW v_unit_display AS SELECT *,(SELECT TOTAL(o.f_QUANTITY) FROM v_operation_display o WHERE o.rc_unit_id=v_unit.id) AS f_QUANTITYOWNED FROM v_unit;
--#
CREATE VIEW v_account_display AS SELECT (CASE t_type WHEN 'C' THEN 'Courant' WHEN 'D' THEN 'Carte de crédit' WHEN 'A' THEN 'Actif' WHEN 'I' THEN 'Investissement' WHEN 'W' THEN 'Portefeuille' WHEN 'L' THEN 'Prêt' WHEN 'O' THEN 'Autre' END) AS t_TYPENLS,bank.t_name  AS t_BANK,bank.t_bank_number AS t_BANK_NUMBER,bank.t_icon AS t_ICON,v_account.*,(v_account.f_CURRENTAMOUNT/(SELECT u.f_CURRENTAMOUNT FROM v_unit u, operation s WHERE u.id=s.rc_unit_id AND s.rd_account_id=v_account.id AND s.d_date='0000-00-00')) AS f_QUANTITY, (SELECT (CASE WHEN u.t_symbol!='' THEN u.t_symbol ELSE u.t_name END) FROM unit u, operation s WHERE u.id=s.rc_unit_id AND s.rd_account_id=v_account.id AND s.d_date='0000-00-00') AS t_UNIT, (SELECT TOTAL(s.f_CURRENTAMOUNT) FROM v_operation s WHERE s.rd_account_id=v_account.id AND s.t_status!='N' AND s.t_template='N') AS f_CHECKED, (SELECT TOTAL(s.f_CURRENTAMOUNT) FROM v_operation s WHERE s.rd_account_id=v_account.id AND s.t_status='N' AND s.t_template='N') AS f_COMING_SOON, (SELECT TOTAL(s.f_CURRENTAMOUNT) FROM v_operation s WHERE s.rd_account_id=v_account.id AND s.d_date<=date('now') AND s.t_template='N') AS f_TODAYAMOUNT, (SELECT count(*) FROM v_operation_display s WHERE s.rd_account_id=v_account.id) AS i_NBOPERATIONS, IFNULL((SELECT s.f_rate FROM interest s WHERE s.rd_account_id=v_account.id AND s.d_date=v_account.d_MAXDATE),0) AS f_RATE FROM v_account, bank WHERE bank.id=v_account.rd_bank_id;
--#
CREATE VIEW v_operation_consolidated AS SELECT (SELECT s.t_TYPENLS FROM v_account_display s WHERE s.id=op.rd_account_id) AS t_ACCOUNTTYPE,(SELECT u.t_TYPENLS FROM v_unit u WHERE u.id=op.rc_unit_id) AS t_UNITTYPE,sop.id AS i_SUBOPID, sop.r_refund_id AS r_refund_id, (CASE WHEN sop.t_comment='' THEN op.t_comment ELSE sop.t_comment END) AS t_REALCOMMENT, sop.t_CATEGORY AS t_REALCATEGORY, sop.t_REFUND AS t_REALREFUND, sop.r_category_id AS i_IDCATEGORY, (CASE WHEN sop.f_value<0 THEN '-' WHEN sop.f_value=0 THEN '' ELSE '+' END) AS t_TYPEEXPENSE, (CASE WHEN sop.f_value<0 THEN 'Dépense' WHEN sop.f_value=0 THEN '' ELSE 'Revenu' END) AS t_TYPEEXPENSENLS, sop.f_value AS f_REALQUANTITY, sop.f_VALUE_INCOME AS f_REALQUANTITY_INCOME, sop.f_VALUE_EXPENSE AS f_REALQUANTITY_EXPENSE, ((SELECT u.f_CURRENTAMOUNT FROM v_unit u WHERE u.id=op.rc_unit_id)*sop.f_value) AS f_REALCURRENTAMOUNT, ((SELECT u.f_CURRENTAMOUNT FROM v_unit u WHERE u.id=op.rc_unit_id)*sop.f_VALUE_INCOME) AS f_REALCURRENTAMOUNT_INCOME, ((SELECT u.f_CURRENTAMOUNT FROM v_unit u WHERE u.id=op.rc_unit_id)*sop.f_VALUE_EXPENSE) AS f_REALCURRENTAMOUNT_EXPENSE, op.* FROM v_operation_display_all AS op, v_suboperation_display AS sop WHERE op.t_template='N' AND sop.rd_operation_id=op.ID;
--#
CREATE VIEW v_operation_prop AS SELECT p.id AS i_PROPPID, p.t_name AS i_PROPPNAME, p.t_value AS i_PROPVALUE, op.* FROM v_operation_consolidated AS op LEFT OUTER JOIN parameters AS p ON p.t_uuid_parent=op.id||'-operation';
--#
CREATE VIEW v_refund_delete AS SELECT *, (CASE WHEN EXISTS(SELECT 1 FROM v_operation_consolidated WHERE r_refund_id=refund.id AND t_status='Y') THEN 'Vous n''êtes pas autorisé à détruire ce suiveur car utilisé par des opérations rapprochées' END) t_delete_message FROM refund;
--#
CREATE VIEW v_refund AS SELECT *, (SELECT TOTAL(o.f_REALCURRENTAMOUNT) FROM v_operation_consolidated o WHERE o.r_refund_id=refund.id) AS f_CURRENTAMOUNT FROM refund;
--#
CREATE VIEW v_refund_display AS SELECT *,(SELECT MIN(o.d_date) FROM v_operation_consolidated o WHERE o.r_refund_id=v_refund.id) AS d_FIRSTDATE, (SELECT MAX(o.d_date) FROM v_operation_consolidated o WHERE o.r_refund_id=v_refund.id) AS d_LASTDATE  FROM v_refund;
--#
CREATE VIEW v_refund_displayname AS SELECT *, t_name AS t_displayname FROM refund;
--#
CREATE VIEW v_payee_delete AS SELECT *, (CASE WHEN EXISTS(SELECT 1 FROM operation WHERE r_payee_id=payee.id AND t_status='Y') THEN 'Vous n''êtes pas autorisé à détruire ce tiers car utilisé par des opérations rapprochées' END) t_delete_message FROM payee;
--#
CREATE VIEW v_payee AS SELECT *, (SELECT TOTAL(o.f_CURRENTAMOUNT) FROM v_operation o WHERE o.r_payee_id=payee.id AND o.t_template='N') AS f_CURRENTAMOUNT FROM payee;
--#
CREATE VIEW v_payee_display AS SELECT *  FROM v_payee;
--#
CREATE VIEW v_payee_displayname AS SELECT *, t_name AS t_displayname FROM payee;
--#
CREATE VIEW v_category_delete AS SELECT *, (CASE WHEN EXISTS(SELECT 1 FROM v_operation_consolidated WHERE (t_REALCATEGORY=category.t_fullname OR t_REALCATEGORY like category.t_fullname||'%') AND t_status='Y') THEN 'Vous n''êtes pas autorisé à détruire cette catégorie car utilisée par des opérations rapprochées' END) t_delete_message FROM category;
--#
CREATE VIEW v_category_display_tmp AS SELECT *,(SELECT count(distinct(so.rd_operation_id)) FROM operation o, suboperation so WHERE so.rd_operation_id=o.id AND so.r_category_id=v_category.ID AND o.t_template='N') AS i_NBOPERATIONS, (SELECT TOTAL(o.f_REALCURRENTAMOUNT) FROM v_operation_consolidated o WHERE o.i_IDCATEGORY=v_category.ID) AS f_REALCURRENTAMOUNT FROM v_category;
--#
CREATE VIEW v_category_display AS SELECT *,f_REALCURRENTAMOUNT+(SELECT TOTAL(c.f_REALCURRENTAMOUNT) FROM vm_category_display_tmp c WHERE c.t_fullname LIKE vm_category_display_tmp.t_fullname||' > %') AS f_SUMCURRENTAMOUNT, i_NBOPERATIONS+(SELECT CAST(TOTAL(c.i_NBOPERATIONS) AS INTEGER) FROM vm_category_display_tmp c WHERE c.t_fullname like vm_category_display_tmp.t_fullname||' > %') AS i_SUMNBOPERATIONS, (CASE WHEN t_bookmarked='Y' THEN 'Y' WHEN EXISTS(SELECT 1 FROM category c WHERE c.t_bookmarked='Y' AND c.t_fullname like vm_category_display_tmp.t_fullname||' > %') THEN 'C' ELSE 'N' END) AS t_HASBOOKMARKEDCHILD, (CASE WHEN vm_category_display_tmp.f_REALCURRENTAMOUNT<0 THEN '-' WHEN vm_category_display_tmp.f_REALCURRENTAMOUNT=0 THEN '' ELSE '+' END) AS t_TYPEEXPENSE,(CASE WHEN vm_category_display_tmp.f_REALCURRENTAMOUNT<0 THEN 'Dépense' WHEN vm_category_display_tmp.f_REALCURRENTAMOUNT=0 THEN '' ELSE 'Revenu' END) AS t_TYPEEXPENSENLS FROM vm_category_display_tmp;
--#
CREATE VIEW v_recurrentoperation_display AS SELECT rop.*, op.t_ACCOUNT, op.i_number, op.t_mode, op.i_group_id, op.t_TRANSFER, op.t_PAYEE, op.t_comment, op.t_CATEGORY, op.t_status, op.f_CURRENTAMOUNT FROM v_recurrentoperation rop, v_operation_display_all AS op WHERE rop.rd_operation_id=op.ID;
--#
CREATE VIEW v_rule AS SELECT *,(SELECT COUNT(1) FROM rule r WHERE r.f_sortorder<=rule.f_sortorder) AS i_ORDER FROM rule;
--#
CREATE VIEW v_rule_displayname AS SELECT *, t_definition AS t_displayname FROM rule;
--#
CREATE VIEW v_interest AS SELECT *,(SELECT s.t_name FROM account s WHERE s.id=interest.rd_account_id) AS t_ACCOUNT  FROM interest;
--#
CREATE VIEW v_interest_displayname AS SELECT *, STRFTIME('%d/%m/%Y',d_date)||' '||f_rate||'%' AS t_displayname FROM interest;
--#
CREATE VIEW v_budgetrule AS SELECT *, IFNULL((SELECT s.t_fullname FROM category s WHERE s.id=budgetrule.rc_category_id),'') AS t_CATEGORYCONDITION, IFNULL((SELECT s.t_fullname FROM category s WHERE s.id=budgetrule.rc_category_id_target),'') AS t_CATEGORY, (CASE WHEN budgetrule.i_condition=-1 THEN 'Négatif' WHEN budgetrule.i_condition=1 THEN 'Positif' WHEN budgetrule.i_condition=0 THEN 'Tous' END) AS t_WHENNLS, f_quantity||(CASE WHEN budgetrule.t_absolute='N' THEN '%' ELSE (SELECT t_symbol FROM unit WHERE t_type='1') END) AS t_WHATNLS,(CASE WHEN budgetrule.t_rule='N' THEN 'Suivant' WHEN budgetrule.t_rule='C' THEN 'Courant' WHEN budgetrule.t_rule='Y' THEN 'Année' END) AS t_RULENLS FROM budgetrule;
--#
CREATE VIEW v_budgetrule_display AS SELECT *  FROM v_budgetrule;
--#
CREATE VIEW v_budgetrule_displayname AS SELECT *, t_WHENNLS||' '||t_WHATNLS||' '||t_RULENLS||' '||t_CATEGORY AS t_displayname FROM v_budgetrule;
--#
CREATE VIEW v_budget_tmp AS SELECT *, IFNULL((SELECT s.t_fullname FROM category s WHERE s.id=budget.rc_category_id),'') AS t_CATEGORY, (i_year||(CASE WHEN i_month=0 THEN '' WHEN i_month<10 THEN '-0'||i_month ELSE '-'||i_month END)) AS t_PERIOD, (SELECT TOTAL(o.f_REALCURRENTAMOUNT) FROM v_operation_consolidated o WHERE STRFTIME('%Y', o.d_date)=i_year AND (i_month=0 OR STRFTIME('%m', o.d_date)=i_month) AND o.i_IDCATEGORY IN (SELECT b2.id_category FROM budgetcategory b2 WHERE b2.id=budget.id)) AS f_CURRENTAMOUNT, (SELECT GROUP_CONCAT(v_budgetrule_displayname.t_displayname,',') FROM v_budgetrule_displayname WHERE (v_budgetrule_displayname.t_year_condition='N' OR budget.i_year=v_budgetrule_displayname.i_year) AND (v_budgetrule_displayname.t_month_condition='N' OR budget.i_month=v_budgetrule_displayname.i_month) AND (v_budgetrule_displayname.t_category_condition='N' OR budget.rc_category_id=v_budgetrule_displayname.rc_category_id) ORDER BY v_budgetrule_displayname.t_absolute DESC, v_budgetrule_displayname.id) AS t_RULES FROM budget;
--#
CREATE VIEW v_budget AS SELECT *, (f_CURRENTAMOUNT-f_budgeted_modified) AS f_DELTABEFORETRANSFER, (f_CURRENTAMOUNT-f_budgeted_modified-f_transferred) AS f_DELTA FROM v_budget_tmp;
--#
CREATE VIEW v_budget_display AS SELECT *, (f_CURRENTAMOUNT-f_budgeted_modified) AS f_DELTABEFORETRANSFER, (f_CURRENTAMOUNT-f_budgeted_modified-f_transferred) AS f_DELTA FROM vm_budget_tmp;
--#
CREATE VIEW v_budget_displayname AS SELECT *, t_CATEGORY||' '||t_PERIOD||' '||f_budgeted_modified AS t_displayname FROM v_budget;
--#
CREATE TRIGGER fkdc_bank_parameters_uuid BEFORE DELETE ON bank FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'bank'; END;
--#
CREATE TRIGGER fkdc_account_parameters_uuid BEFORE DELETE ON account FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'account'; END;
--#
CREATE TRIGGER fkdc_unit_parameters_uuid BEFORE DELETE ON unit FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'unit'; END;
--#
CREATE TRIGGER fkdc_unitvalue_parameters_uuid BEFORE DELETE ON unitvalue FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'unitvalue'; END;
--#
CREATE TRIGGER fkdc_category_parameters_uuid BEFORE DELETE ON category FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'category'; END;
--#
CREATE TRIGGER fkdc_operation_parameters_uuid BEFORE DELETE ON operation FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'operation'; END;
--#
CREATE TRIGGER fkdc_interest_parameters_uuid BEFORE DELETE ON interest FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'interest'; END;
--#
CREATE TRIGGER fkdc_suboperation_parameters_uuid BEFORE DELETE ON suboperation FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'suboperation'; END;
--#
CREATE TRIGGER fkdc_refund_parameters_uuid BEFORE DELETE ON refund FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'refund'; END;
--#
CREATE TRIGGER fkdc_payee_parameters_uuid BEFORE DELETE ON payee FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'payee'; END;
--#
CREATE TRIGGER fkdc_recurrentoperation_parameters_uuid BEFORE DELETE ON recurrentoperation FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'recurrentoperation'; END;
--#
CREATE TRIGGER fkdc_rule_parameters_uuid BEFORE DELETE ON rule FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'rule'; END;
--#
CREATE TRIGGER fkdc_budget_parameters_uuid BEFORE DELETE ON budget FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'budget'; END;
--#
CREATE TRIGGER fkdc_budgetrule_parameters_uuid BEFORE DELETE ON budgetrule FOR EACH ROW BEGIN     DELETE FROM parameters WHERE parameters.t_uuid_parent=OLD.id||'-'||'budgetrule'; END;
--#
CREATE TRIGGER cpt_category_fullname1 AFTER INSERT ON category BEGIN UPDATE category SET t_fullname=CASE WHEN rd_category_id IS NULL OR rd_category_id='' OR rd_category_id=0 THEN new.t_name ELSE (SELECT c.t_fullname FROM category c WHERE c.id=new.rd_category_id)||' > '||new.t_name END WHERE id=new.id;END;
--#
CREATE TRIGGER cpt_category_fullname2 AFTER UPDATE OF t_name, rd_category_id ON category BEGIN UPDATE category SET t_fullname=CASE WHEN rd_category_id IS NULL OR rd_category_id='' OR rd_category_id=0 THEN new.t_name ELSE (SELECT c.t_fullname FROM category c WHERE c.id=new.rd_category_id)||' > '||new.t_name END WHERE id=new.id;UPDATE category SET t_name=t_name WHERE rd_category_id=new.id;END;
--#
CREATE TRIGGER fkdc_category_delete BEFORE DELETE ON category FOR EACH ROW BEGIN     UPDATE suboperation SET r_category_id=OLD.rd_category_id WHERE r_category_id=OLD.id; END;
--#
explain
       SELECT TOTAL(f_CURRENTAMOUNT), d_DATEMONTH
       from v_operation_display
       WHERE d_DATEMONTH IN ('2012-05', '2012-04')
       group by d_DATEMONTH, t_TYPEEXPENSE;
--#
CREATE TABLE Resource (ID INTEGER NOT NULL PRIMARY KEY, Uri TEXT NOT
NULL, UNIQUE (Uri));
--#
CREATE VIRTUAL TABLE fts USING fts4;
--#
CREATE TABLE "mfo:Action" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mfo:Enclosure" (ID INTEGER NOT NULL PRIMARY KEY,
"mfo:remoteLink" INTEGER, "mfo:remoteLink:graph" INTEGER,
"mfo:groupDefault" INTEGER, "mfo:groupDefault:graph" INTEGER,
"mfo:localLink" INTEGER, "mfo:localLink:graph" INTEGER, "mfo:optional"
INTEGER, "mfo:optional:graph" INTEGER);
--#
CREATE TABLE "mfo:FeedChannel" (ID INTEGER NOT NULL PRIMARY KEY,
"mfo:updatedTime" INTEGER, "mfo:updatedTime:graph" INTEGER,
"mfo:updatedTime:localDate" INTEGER, "mfo:updatedTime:localTime"
INTEGER, "mfo:unreadCount" INTEGER, "mfo:unreadCount:graph" INTEGER,
"mfo:totalCount" INTEGER, "mfo:totalCount:graph" INTEGER, "mfo:action"
INTEGER, "mfo:action:graph" INTEGER, "mfo:type" INTEGER,
"mfo:type:graph" INTEGER);
--#
CREATE TABLE "mfo:FeedElement" (ID INTEGER NOT NULL PRIMARY KEY,
"mfo:image" TEXT COLLATE NOCASE, "mfo:image:graph" INTEGER,
"mfo:feedSettings" INTEGER, "mfo:feedSettings:graph" INTEGER);
--#
CREATE TABLE "mfo:FeedMessage" (ID INTEGER NOT NULL PRIMARY KEY,
"mfo:downloadedTime" INTEGER, "mfo:downloadedTime:graph" INTEGER,
"mfo:downloadedTime:localDate" INTEGER, "mfo:downloadedTime:localTime"
INTEGER);
--#
CREATE TABLE "mfo:FeedMessage_mfo:enclosureList" (ID INTEGER NOT NULL,
"mfo:enclosureList" INTEGER NOT NULL, "mfo:enclosureList:graph"
INTEGER);
--#
CREATE TABLE "mfo:FeedSettings" (ID INTEGER NOT NULL PRIMARY KEY,
"mfo:updateInterval" INTEGER, "mfo:updateInterval:graph" INTEGER,
"mfo:expiryInterval" INTEGER, "mfo:expiryInterval:graph" INTEGER,
"mfo:downloadPath" TEXT COLLATE NOCASE, "mfo:downloadPath:graph"
INTEGER, "mfo:downloadFlag" INTEGER, "mfo:downloadFlag:graph" INTEGER,
"mfo:maxSize" INTEGER, "mfo:maxSize:graph" INTEGER);
--#
CREATE TABLE "mfo:FeedType" (ID INTEGER NOT NULL PRIMARY KEY,
"mfo:name" TEXT COLLATE NOCASE, "mfo:name:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoBoundingBox" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:GeoBoundingBox_mlo:bbNorthWest" (ID INTEGER NOT
NULL, "mlo:bbNorthWest" INTEGER NOT NULL, "mlo:bbNorthWest:graph"
INTEGER);
--#
CREATE TABLE "mlo:GeoBoundingBox_mlo:bbSouthEast" (ID INTEGER NOT
NULL, "mlo:bbSouthEast" INTEGER NOT NULL, "mlo:bbSouthEast:graph"
INTEGER);
--#
CREATE TABLE "mlo:GeoLocation" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:GeoLocation_mlo:asBoundingBox" (ID INTEGER NOT NULL,
"mlo:asBoundingBox" INTEGER NOT NULL, "mlo:asBoundingBox:graph"
INTEGER);
--#
CREATE TABLE "mlo:GeoLocation_mlo:asGeoPoint" (ID INTEGER NOT NULL,
"mlo:asGeoPoint" INTEGER NOT NULL, "mlo:asGeoPoint:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoLocation_mlo:asPostalAddress" (ID INTEGER NOT
NULL, "mlo:asPostalAddress" INTEGER NOT NULL,
"mlo:asPostalAddress:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:GeoPoint_mlo:address" (ID INTEGER NOT NULL,
"mlo:address" TEXT NOT NULL, "mlo:address:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint_mlo:altitude" (ID INTEGER NOT NULL,
"mlo:altitude" REAL NOT NULL, "mlo:altitude:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint_mlo:city" (ID INTEGER NOT NULL, "mlo:city"
TEXT NOT NULL, "mlo:city:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint_mlo:country" (ID INTEGER NOT NULL,
"mlo:country" TEXT NOT NULL, "mlo:country:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint_mlo:latitude" (ID INTEGER NOT NULL,
"mlo:latitude" REAL NOT NULL, "mlo:latitude:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint_mlo:longitude" (ID INTEGER NOT NULL,
"mlo:longitude" REAL NOT NULL, "mlo:longitude:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint_mlo:state" (ID INTEGER NOT NULL,
"mlo:state" TEXT NOT NULL, "mlo:state:graph" INTEGER);
--#
CREATE TABLE "mlo:GeoPoint_mlo:timestamp" (ID INTEGER NOT NULL,
"mlo:timestamp" INTEGER NOT NULL, "mlo:timestamp:graph" INTEGER,
"mlo:timestamp:localDate" INTEGER NOT NULL, "mlo:timestamp:localTime"
INTEGER NOT NULL);
--#
CREATE TABLE "mlo:GeoSphere" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:GeoSphere_mlo:radius" (ID INTEGER NOT NULL,
"mlo:radius" REAL NOT NULL, "mlo:radius:graph" INTEGER);
--#
CREATE TABLE "mlo:Landmark" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:LandmarkCategory" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:LandmarkCategory_mlo:isRemovable" (ID INTEGER NOT
NULL, "mlo:isRemovable" INTEGER NOT NULL, "mlo:isRemovable:graph"
INTEGER);
--#
CREATE TABLE "mlo:Landmark_mlo:belongsToCategory" (ID INTEGER NOT
NULL, "mlo:belongsToCategory" INTEGER NOT NULL,
"mlo:belongsToCategory:graph" INTEGER);
--#
CREATE TABLE "mlo:Landmark_mlo:poiLocation" (ID INTEGER NOT NULL,
"mlo:poiLocation" INTEGER NOT NULL, "mlo:poiLocation:graph" INTEGER);
--#
CREATE TABLE "mlo:LocationBoundingBox" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:LocationBoundingBox_mlo:boxEastLimit" (ID INTEGER
NOT NULL, "mlo:boxEastLimit" INTEGER NOT NULL,
"mlo:boxEastLimit:graph" INTEGER);
--#
CREATE TABLE "mlo:LocationBoundingBox_mlo:boxNorthLimit" (ID INTEGER
NOT NULL, "mlo:boxNorthLimit" INTEGER NOT NULL,
"mlo:boxNorthLimit:graph" INTEGER);
--#
CREATE TABLE "mlo:LocationBoundingBox_mlo:boxSouthWestCorner" (ID
INTEGER NOT NULL, "mlo:boxSouthWestCorner" INTEGER NOT NULL,
"mlo:boxSouthWestCorner:graph" INTEGER);
--#
CREATE TABLE "mlo:LocationBoundingBox_mlo:boxVerticalLimit" (ID
INTEGER NOT NULL, "mlo:boxVerticalLimit" INTEGER NOT NULL,
"mlo:boxVerticalLimit:graph" INTEGER);
--#
CREATE TABLE "mlo:PointOfInterest" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:Route" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mlo:Route_mlo:endTime" (ID INTEGER NOT NULL,
"mlo:endTime" INTEGER NOT NULL, "mlo:endTime:graph" INTEGER,
"mlo:endTime:localDate" INTEGER NOT NULL, "mlo:endTime:localTime"
INTEGER NOT NULL);
--#
CREATE TABLE "mlo:Route_mlo:routeDetails" (ID INTEGER NOT NULL,
"mlo:routeDetails" TEXT NOT NULL, "mlo:routeDetails:graph" INTEGER);
--#
CREATE TABLE "mlo:Route_mlo:startTime" (ID INTEGER NOT NULL,
"mlo:startTime" INTEGER NOT NULL, "mlo:startTime:graph" INTEGER,
"mlo:startTime:localDate" INTEGER NOT NULL, "mlo:startTime:localTime"
INTEGER NOT NULL);
--#
CREATE TABLE "mto:DownloadTransfer" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mto:State" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mto:SyncTransfer" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mto:Transfer" (ID INTEGER NOT NULL PRIMARY KEY,
"mto:transferState" INTEGER, "mto:transferState:graph" INTEGER,
"mto:method" INTEGER, "mto:method:graph" INTEGER, "mto:created"
INTEGER, "mto:created:graph" INTEGER, "mto:created:localDate" INTEGER,
"mto:created:localTime" INTEGER, "mto:account" TEXT COLLATE NOCASE,
"mto:account:graph" INTEGER, "mto:starter" INTEGER,
"mto:starter:graph" INTEGER, "mto:agent" INTEGER, "mto:agent:graph"
INTEGER);
--#
CREATE TABLE "mto:TransferElement" (ID INTEGER NOT NULL PRIMARY KEY,
"mto:source" INTEGER, "mto:source:graph" INTEGER, "mto:destination"
INTEGER, "mto:destination:graph" INTEGER, "mto:startedTime" INTEGER,
"mto:startedTime:graph" INTEGER, "mto:startedTime:localDate" INTEGER,
"mto:startedTime:localTime" INTEGER, "mto:completedTime" INTEGER,
"mto:completedTime:graph" INTEGER, "mto:completedTime:localDate"
INTEGER, "mto:completedTime:localTime" INTEGER, "mto:state" INTEGER,
"mto:state:graph" INTEGER);
--#
CREATE TABLE "mto:TransferMethod" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mto:Transfer_mto:transferList" (ID INTEGER NOT NULL,
"mto:transferList" INTEGER NOT NULL, "mto:transferList:graph"
INTEGER);
--#
CREATE TABLE "mto:Transfer_mto:transferPrivacyLevel" (ID INTEGER NOT
NULL, "mto:transferPrivacyLevel" TEXT NOT NULL,
"mto:transferPrivacyLevel:graph" INTEGER);
--#
CREATE TABLE "mto:UploadTransfer" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "mto:UploadTransfer_mto:transferCategory" (ID INTEGER NOT
NULL, "mto:transferCategory" TEXT NOT NULL,
"mto:transferCategory:graph" INTEGER);
--#
CREATE TABLE "mtp:ScanType" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nao:Property" (ID INTEGER NOT NULL PRIMARY KEY,
"nao:propertyName" TEXT COLLATE NOCASE, "nao:propertyName:graph"
INTEGER, "nao:propertyValue" TEXT COLLATE NOCASE,
"nao:propertyValue:graph" INTEGER);
--#
CREATE TABLE "nao:Tag" (ID INTEGER NOT NULL PRIMARY KEY,
"nao:prefLabel" TEXT COLLATE NOCASE, "nao:prefLabel:graph" INTEGER,
"nao:description" TEXT COLLATE NOCASE, "nao:description:graph"
INTEGER);
--#
CREATE TABLE "nao:Tag_tracker:isDefaultTag" (ID INTEGER NOT NULL,
"tracker:isDefaultTag" INTEGER NOT NULL, "tracker:isDefaultTag:graph"
INTEGER);
--#
CREATE TABLE "nao:Tag_tracker:tagRelatedTo" (ID INTEGER NOT NULL,
"tracker:tagRelatedTo" INTEGER NOT NULL, "tracker:tagRelatedTo:graph"
INTEGER);
--#
CREATE TABLE "ncal:AccessClassification" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Alarm" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:repeat" INTEGER, "ncal:repeat:graph" INTEGER);
--#
CREATE TABLE "ncal:AlarmAction" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Alarm_ncal:action" (ID INTEGER NOT NULL,
"ncal:action" INTEGER NOT NULL, "ncal:action:graph" INTEGER);
--#
CREATE TABLE "ncal:Attachment" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:attachmentUri" INTEGER, "ncal:attachmentUri:graph" INTEGER,
"ncal:fmttype" TEXT COLLATE NOCASE, "ncal:fmttype:graph" INTEGER,
"ncal:encoding" INTEGER, "ncal:encoding:graph" INTEGER,
"ncal:attachmentContent" TEXT COLLATE NOCASE,
"ncal:attachmentContent:graph" INTEGER);
--#
CREATE TABLE "ncal:AttachmentEncoding" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Attendee" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:delegatedTo" INTEGER, "ncal:delegatedTo:graph" INTEGER,
"ncal:delegatedFrom" INTEGER, "ncal:delegatedFrom:graph" INTEGER,
"ncal:cutype" INTEGER, "ncal:cutype:graph" INTEGER, "ncal:member"
INTEGER, "ncal:member:graph" INTEGER, "ncal:role" INTEGER,
"ncal:role:graph" INTEGER, "ncal:rsvp" INTEGER, "ncal:rsvp:graph"
INTEGER, "ncal:partstat" INTEGER, "ncal:partstat:graph" INTEGER);
--#
CREATE TABLE "ncal:AttendeeOrOrganizer" (ID INTEGER NOT NULL PRIMARY
KEY, "ncal:dir" INTEGER, "ncal:dir:graph" INTEGER,
"ncal:involvedContact" INTEGER, "ncal:involvedContact:graph" INTEGER,
"ncal:sentBy" INTEGER, "ncal:sentBy:graph" INTEGER);
--#
CREATE TABLE "ncal:AttendeeRole" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:BydayRulePart" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:BydayRulePart_ncal:bydayModifier" (ID INTEGER NOT
NULL, "ncal:bydayModifier" INTEGER NOT NULL,
"ncal:bydayModifier:graph" INTEGER);
--#
CREATE TABLE "ncal:BydayRulePart_ncal:bydayWeekday" (ID INTEGER NOT
NULL, "ncal:bydayWeekday" INTEGER NOT NULL, "ncal:bydayWeekday:graph"
INTEGER);
--#
CREATE TABLE "ncal:Calendar" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:method" TEXT COLLATE NOCASE, "ncal:method:graph" INTEGER,
"ncal:calscale" INTEGER, "ncal:calscale:graph" INTEGER, "ncal:prodid"
TEXT COLLATE NOCASE, "ncal:prodid:graph" INTEGER, "ncal:version" TEXT
COLLATE NOCASE, "ncal:version:graph" INTEGER);
--#
CREATE TABLE "ncal:CalendarDataObject" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:CalendarScale" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:CalendarUserType" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Calendar_ncal:component" (ID INTEGER NOT NULL,
"ncal:component" INTEGER NOT NULL, "ncal:component:graph" INTEGER);
--#
CREATE TABLE "ncal:Event" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:eventStatus" INTEGER, "ncal:eventStatus:graph" INTEGER,
"ncal:transp" INTEGER, "ncal:transp:graph" INTEGER);
--#
CREATE TABLE "ncal:EventStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Freebusy" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:FreebusyPeriod" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:fbtype" INTEGER, "ncal:fbtype:graph" INTEGER);
--#
CREATE TABLE "ncal:FreebusyType" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Freebusy_ncal:freebusy" (ID INTEGER NOT NULL,
"ncal:freebusy" INTEGER NOT NULL, "ncal:freebusy:graph" INTEGER);
--#
CREATE TABLE "ncal:Journal" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:journalStatus" INTEGER, "ncal:journalStatus:graph" INTEGER);
--#
CREATE TABLE "ncal:JournalStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:NcalDateTime" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:ncalTimezone" INTEGER, "ncal:ncalTimezone:graph" INTEGER,
"ncal:date" INTEGER, "ncal:date:graph" INTEGER, "ncal:date:localDate"
INTEGER, "ncal:date:localTime" INTEGER, "ncal:dateTime" INTEGER,
"ncal:dateTime:graph" INTEGER, "ncal:dateTime:localDate" INTEGER,
"ncal:dateTime:localTime" INTEGER);
--#
CREATE TABLE "ncal:NcalPeriod" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:periodBegin" INTEGER, "ncal:periodBegin:graph" INTEGER,
"ncal:periodBegin:localDate" INTEGER, "ncal:periodBegin:localTime"
INTEGER, "ncal:periodDuration" INTEGER, "ncal:periodDuration:graph"
INTEGER, "ncal:periodEnd" INTEGER, "ncal:periodEnd:graph" INTEGER,
"ncal:periodEnd:localDate" INTEGER, "ncal:periodEnd:localTime"
INTEGER);
--#
CREATE TABLE "ncal:NcalTimeEntity" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Organizer" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:ParticipationStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:RecurrenceFrequency" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:RecurrenceIdentifier" (ID INTEGER NOT NULL PRIMARY
KEY, "ncal:range" INTEGER, "ncal:range:graph" INTEGER,
"ncal:recurrenceIdDateTime" INTEGER, "ncal:recurrenceIdDateTime:graph"
INTEGER);
--#
CREATE TABLE "ncal:RecurrenceIdentifierRange" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:RecurrenceRule" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:until" INTEGER, "ncal:until:graph" INTEGER,
"ncal:until:localDate" INTEGER, "ncal:until:localTime" INTEGER,
"ncal:wkst" INTEGER, "ncal:wkst:graph" INTEGER, "ncal:interval"
INTEGER, "ncal:interval:graph" INTEGER, "ncal:count" INTEGER,
"ncal:count:graph" INTEGER, "ncal:freq" INTEGER, "ncal:freq:graph"
INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:byday" (ID INTEGER NOT NULL,
"ncal:byday" INTEGER NOT NULL, "ncal:byday:graph" INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:byhour" (ID INTEGER NOT NULL,
"ncal:byhour" INTEGER NOT NULL, "ncal:byhour:graph" INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:byminute" (ID INTEGER NOT NULL,
"ncal:byminute" INTEGER NOT NULL, "ncal:byminute:graph" INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:bymonth" (ID INTEGER NOT NULL,
"ncal:bymonth" INTEGER NOT NULL, "ncal:bymonth:graph" INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:bymonthday" (ID INTEGER NOT
NULL, "ncal:bymonthday" INTEGER NOT NULL, "ncal:bymonthday:graph"
INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:bysecond" (ID INTEGER NOT NULL,
"ncal:bysecond" INTEGER NOT NULL, "ncal:bysecond:graph" INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:bysetpos" (ID INTEGER NOT NULL,
"ncal:bysetpos" INTEGER NOT NULL, "ncal:bysetpos:graph" INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:byweekno" (ID INTEGER NOT NULL,
"ncal:byweekno" INTEGER NOT NULL, "ncal:byweekno:graph" INTEGER);
--#
CREATE TABLE "ncal:RecurrenceRule_ncal:byyearday" (ID INTEGER NOT
NULL, "ncal:byyearday" INTEGER NOT NULL, "ncal:byyearday:graph"
INTEGER);
--#
CREATE TABLE "ncal:RequestStatus" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:statusDescription" TEXT COLLATE NOCASE,
"ncal:statusDescription:graph" INTEGER, "ncal:returnStatus" TEXT
COLLATE NOCASE, "ncal:returnStatus:graph" INTEGER,
"ncal:requestStatusData" TEXT COLLATE NOCASE,
"ncal:requestStatusData:graph" INTEGER);
--#
CREATE TABLE "ncal:TimeTransparency" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Timezone" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:tzurl" INTEGER, "ncal:tzurl:graph" INTEGER, "ncal:standard"
INTEGER, "ncal:standard:graph" INTEGER, "ncal:daylight" INTEGER,
"ncal:daylight:graph" INTEGER, "ncal:tzid" TEXT COLLATE NOCASE,
"ncal:tzid:graph" INTEGER);
--#
CREATE TABLE "ncal:TimezoneObservance" (ID INTEGER NOT NULL PRIMARY
KEY, "ncal:tzoffsetfrom" TEXT COLLATE NOCASE,
"ncal:tzoffsetfrom:graph" INTEGER, "ncal:tzoffsetto" TEXT COLLATE
NOCASE, "ncal:tzoffsetto:graph" INTEGER, "ncal:tzname" TEXT COLLATE
NOCASE, "ncal:tzname:graph" INTEGER);
--#
CREATE TABLE "ncal:Todo" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:percentComplete" INTEGER, "ncal:percentComplete:graph" INTEGER,
"ncal:completed" INTEGER, "ncal:completed:graph" INTEGER,
"ncal:completed:localDate" INTEGER, "ncal:completed:localTime"
INTEGER, "ncal:todoStatus" INTEGER, "ncal:todoStatus:graph" INTEGER,
"ncal:due" INTEGER, "ncal:due:graph" INTEGER);
--#
CREATE TABLE "ncal:TodoStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:Trigger" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:related" INTEGER, "ncal:related:graph" INTEGER,
"ncal:triggerDateTime" INTEGER, "ncal:triggerDateTime:graph" INTEGER,
"ncal:triggerDateTime:localDate" INTEGER,
"ncal:triggerDateTime:localTime" INTEGER, "ncal:triggerDuration"
INTEGER, "ncal:triggerDuration:graph" INTEGER);
--#
CREATE TABLE "ncal:TriggerRelation" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "ncal:UnionParentClass" (ID INTEGER NOT NULL PRIMARY KEY,
"ncal:lastModified" INTEGER, "ncal:lastModified:graph" INTEGER,
"ncal:lastModified:localDate" INTEGER, "ncal:lastModified:localTime"
INTEGER, "ncal:trigger" INTEGER, "ncal:trigger:graph" INTEGER,
"ncal:created" INTEGER, "ncal:created:graph" INTEGER,
"ncal:created:localDate" INTEGER, "ncal:created:localTime" INTEGER,
"ncal:url" INTEGER, "ncal:url:graph" INTEGER, "ncal:comment" TEXT
COLLATE NOCASE, "ncal:comment:graph" INTEGER, "ncal:summaryAltRep"
INTEGER, "ncal:summaryAltRep:graph" INTEGER, "ncal:priority" INTEGER,
"ncal:priority:graph" INTEGER, "ncal:location" TEXT COLLATE NOCASE,
"ncal:location:graph" INTEGER, "ncal:uid" TEXT COLLATE NOCASE,
"ncal:uid:graph" INTEGER, "ncal:requestStatus" INTEGER,
"ncal:requestStatus:graph" INTEGER, "ncal:recurrenceId" INTEGER,
"ncal:recurrenceId:graph" INTEGER, "ncal:dtstamp" INTEGER,
"ncal:dtstamp:graph" INTEGER, "ncal:dtstamp:localDate" INTEGER,
"ncal:dtstamp:localTime" INTEGER, "ncal:class" INTEGER,
"ncal:class:graph" INTEGER, "ncal:organizer" INTEGER,
"ncal:organizer:graph" INTEGER, "ncal:dtend" INTEGER,
"ncal:dtend:graph" INTEGER, "ncal:summary" TEXT COLLATE NOCASE,
"ncal:summary:graph" INTEGER, "ncal:descriptionAltRep" INTEGER,
"ncal:descriptionAltRep:graph" INTEGER, "ncal:commentAltRep" INTEGER,
"ncal:commentAltRep:graph" INTEGER, "ncal:sequence" INTEGER,
"ncal:sequence:graph" INTEGER, "ncal:contact" TEXT COLLATE NOCASE,
"ncal:contact:graph" INTEGER, "ncal:contactAltRep" INTEGER,
"ncal:contactAltRep:graph" INTEGER, "ncal:locationAltRep" INTEGER,
"ncal:locationAltRep:graph" INTEGER, "ncal:geo" INTEGER,
"ncal:geo:graph" INTEGER, "ncal:resourcesAltRep" INTEGER,
"ncal:resourcesAltRep:graph" INTEGER, "ncal:dtstart" INTEGER,
"ncal:dtstart:graph" INTEGER, "ncal:description" TEXT COLLATE NOCASE,
"ncal:description:graph" INTEGER, "ncal:relatedToSibling" TEXT COLLATE
NOCASE, "ncal:relatedToSibling:graph" INTEGER, "ncal:duration"
INTEGER, "ncal:duration:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:attach" (ID INTEGER NOT NULL,
"ncal:attach" INTEGER NOT NULL, "ncal:attach:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:attendee" (ID INTEGER NOT
NULL, "ncal:attendee" INTEGER NOT NULL, "ncal:attendee:graph"
INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:categories" (ID INTEGER NOT
NULL, "ncal:categories" TEXT NOT NULL, "ncal:categories:graph"
INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:exdate" (ID INTEGER NOT NULL,
"ncal:exdate" INTEGER NOT NULL, "ncal:exdate:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:exrule" (ID INTEGER NOT NULL,
"ncal:exrule" INTEGER NOT NULL, "ncal:exrule:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:hasAlarm" (ID INTEGER NOT
NULL, "ncal:hasAlarm" INTEGER NOT NULL, "ncal:hasAlarm:graph"
INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:ncalRelation" (ID INTEGER NOT
NULL, "ncal:ncalRelation" TEXT NOT NULL, "ncal:ncalRelation:graph"
INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:rdate" (ID INTEGER NOT NULL,
"ncal:rdate" INTEGER NOT NULL, "ncal:rdate:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:relatedToChild" (ID INTEGER
NOT NULL, "ncal:relatedToChild" TEXT NOT NULL,
"ncal:relatedToChild:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:relatedToParent" (ID INTEGER
NOT NULL, "ncal:relatedToParent" TEXT NOT NULL,
"ncal:relatedToParent:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:resources" (ID INTEGER NOT
NULL, "ncal:resources" TEXT NOT NULL, "ncal:resources:graph" INTEGER);
--#
CREATE TABLE "ncal:UnionParentClass_ncal:rrule" (ID INTEGER NOT NULL,
"ncal:rrule" INTEGER NOT NULL, "ncal:rrule:graph" INTEGER);
--#
CREATE TABLE "ncal:Weekday" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:Affiliation" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:department" TEXT COLLATE NOCASE, "nco:department:graph" INTEGER,
"nco:org" INTEGER, "nco:org:graph" INTEGER, "nco:role" TEXT COLLATE
NOCASE, "nco:role:graph" INTEGER);
--#
CREATE TABLE "nco:Affiliation_nco:title" (ID INTEGER NOT NULL,
"nco:title" TEXT NOT NULL, "nco:title:graph" INTEGER);
--#
CREATE TABLE "nco:AuthorizationStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:BbsNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:CarPhoneNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:CellPhoneNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:Contact" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:fullname" TEXT COLLATE NOCASE, "nco:fullname:graph" INTEGER,
"nco:key" INTEGER, "nco:key:graph" INTEGER, "nco:contactUID" TEXT
COLLATE NOCASE, "nco:contactUID:graph" INTEGER, "nco:contactLocalUID"
TEXT COLLATE NOCASE, "nco:contactLocalUID:graph" INTEGER,
"nco:hasLocation" INTEGER, "nco:hasLocation:graph" INTEGER,
"nco:nickname" TEXT COLLATE NOCASE, "nco:nickname:graph" INTEGER,
"nco:representative" INTEGER, "nco:representative:graph" INTEGER,
"nco:photo" INTEGER, "nco:photo:graph" INTEGER, "nco:birthDate"
INTEGER, "nco:birthDate:graph" INTEGER, "nco:birthDate:localDate"
INTEGER, "nco:birthDate:localTime" INTEGER, "nco:sound" INTEGER,
"nco:sound:graph" INTEGER);
--#
CREATE TABLE "nco:ContactGroup" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:contactGroupName" TEXT COLLATE NOCASE,
"nco:contactGroupName:graph" INTEGER);
--#
CREATE TABLE "nco:ContactList" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:ContactListDataObject" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:ContactList_nco:containsContact" (ID INTEGER NOT
NULL, "nco:containsContact" INTEGER NOT NULL,
"nco:containsContact:graph" INTEGER);
--#
CREATE TABLE "nco:ContactMedium" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:contactMediumComment" TEXT COLLATE NOCASE,
"nco:contactMediumComment:graph" INTEGER);
--#
CREATE TABLE "nco:Contact_ncal:anniversary" (ID INTEGER NOT NULL,
"ncal:anniversary" INTEGER NOT NULL, "ncal:anniversary:graph"
INTEGER);
--#
CREATE TABLE "nco:Contact_ncal:birthday" (ID INTEGER NOT NULL,
"ncal:birthday" INTEGER NOT NULL, "ncal:birthday:graph" INTEGER);
--#
CREATE TABLE "nco:Contact_nco:belongsToGroup" (ID INTEGER NOT NULL,
"nco:belongsToGroup" INTEGER NOT NULL, "nco:belongsToGroup:graph"
INTEGER);
--#
CREATE TABLE "nco:Contact_nco:note" (ID INTEGER NOT NULL, "nco:note"
TEXT NOT NULL, "nco:note:graph" INTEGER);
--#
CREATE TABLE "nco:Contact_scal:anniversary" (ID INTEGER NOT NULL,
"scal:anniversary" INTEGER NOT NULL, "scal:anniversary:graph"
INTEGER);
--#
CREATE TABLE "nco:Contact_scal:birthday" (ID INTEGER NOT NULL,
"scal:birthday" INTEGER NOT NULL, "scal:birthday:graph" INTEGER);
--#
CREATE TABLE "nco:DomesticDeliveryAddress" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:EmailAddress" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:emailAddress" TEXT COLLATE NOCASE UNIQUE,
"nco:emailAddress:graph" INTEGER);
--#
CREATE TABLE "nco:FaxNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:Gender" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:IMAccount" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:imAccountAddress" INTEGER UNIQUE, "nco:imAccountAddress:graph"
INTEGER, "nco:imAccountType" TEXT COLLATE NOCASE,
"nco:imAccountType:graph" INTEGER, "nco:imDisplayName" TEXT COLLATE
NOCASE, "nco:imDisplayName:graph" INTEGER, "nco:imEnabled" INTEGER,
"nco:imEnabled:graph" INTEGER);
--#
CREATE TABLE "nco:IMAccount_nco:hasIMContact" (ID INTEGER NOT NULL,
"nco:hasIMContact" INTEGER NOT NULL, "nco:hasIMContact:graph"
INTEGER);
--#
CREATE TABLE "nco:IMAddress" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:imID" TEXT COLLATE NOCASE, "nco:imID:graph" INTEGER,
"nco:imNickname" TEXT COLLATE NOCASE, "nco:imNickname:graph" INTEGER,
"nco:imAvatar" INTEGER, "nco:imAvatar:graph" INTEGER, "nco:imProtocol"
TEXT COLLATE NOCASE, "nco:imProtocol:graph" INTEGER,
"nco:imStatusMessage" TEXT COLLATE NOCASE,
"nco:imStatusMessage:graph" INTEGER, "nco:imPresence" INTEGER,
"nco:imPresence:graph" INTEGER, "nco:presenceLastModified" INTEGER,
"nco:presenceLastModified:graph" INTEGER,
"nco:presenceLastModified:localDate" INTEGER,
"nco:presenceLastModified:localTime" INTEGER,
"nco:imAddressAuthStatusFrom" INTEGER,
"nco:imAddressAuthStatusFrom:graph" INTEGER,
"nco:imAddressAuthStatusTo" INTEGER, "nco:imAddressAuthStatusTo:graph"
INTEGER);
--#
CREATE TABLE "nco:IMAddress_nco:imCapability" (ID INTEGER NOT NULL,
"nco:imCapability" INTEGER NOT NULL, "nco:imCapability:graph"
INTEGER);
--#
CREATE TABLE "nco:IMCapability" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:InternationalDeliveryAddress" (ID INTEGER NOT NULL
PRIMARY KEY);
--#
CREATE TABLE "nco:IsdnNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:MessagingNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:ModemNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:OrganizationContact" (ID INTEGER NOT NULL PRIMARY
KEY, "nco:logo" INTEGER, "nco:logo:graph" INTEGER);
--#
CREATE TABLE "nco:PagerNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:ParcelDeliveryAddress" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:PcsNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:PersonContact" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:nameFamily" TEXT COLLATE NOCASE, "nco:nameFamily:graph" INTEGER,
"nco:nameGiven" TEXT COLLATE NOCASE, "nco:nameGiven:graph" INTEGER,
"nco:nameAdditional" TEXT COLLATE NOCASE, "nco:nameAdditional:graph"
INTEGER, "nco:nameHonorificSuffix" TEXT COLLATE NOCASE,
"nco:nameHonorificSuffix:graph" INTEGER, "nco:nameHonorificPrefix"
TEXT COLLATE NOCASE, "nco:nameHonorificPrefix:graph" INTEGER,
"nco:hobby" TEXT COLLATE NOCASE, "nco:hobby:graph" INTEGER,
"nco:gender" INTEGER, "nco:gender:graph" INTEGER);
--#
CREATE TABLE "nco:PersonContact_nco:hasAffiliation" (ID INTEGER NOT
NULL, "nco:hasAffiliation" INTEGER NOT NULL,
"nco:hasAffiliation:graph" INTEGER);
--#
CREATE TABLE "nco:PhoneNumber" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:phoneNumber" TEXT COLLATE NOCASE, "nco:phoneNumber:graph"
INTEGER);
--#
CREATE TABLE "nco:PostalAddress" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:region" TEXT COLLATE NOCASE, "nco:region:graph" INTEGER,
"nco:country" TEXT COLLATE NOCASE, "nco:country:graph" INTEGER,
"nco:extendedAddress" TEXT COLLATE NOCASE,
"nco:extendedAddress:graph" INTEGER, "nco:addressLocation" INTEGER,
"nco:addressLocation:graph" INTEGER, "nco:streetAddress" TEXT COLLATE
NOCASE, "nco:streetAddress:graph" INTEGER, "nco:postalcode" TEXT
COLLATE NOCASE, "nco:postalcode:graph" INTEGER, "nco:locality" TEXT
COLLATE NOCASE, "nco:locality:graph" INTEGER, "nco:county" TEXT
COLLATE NOCASE, "nco:county:graph" INTEGER, "nco:district" TEXT
COLLATE NOCASE, "nco:district:graph" INTEGER, "nco:pobox" TEXT
COLLATE NOCASE, "nco:pobox:graph" INTEGER);
--#
CREATE TABLE "nco:PresenceStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:Role" (ID INTEGER NOT NULL PRIMARY KEY, "nco:video"
INTEGER, "nco:video:graph" INTEGER);
--#
CREATE TABLE "nco:Role_nco:blogUrl" (ID INTEGER NOT NULL,
"nco:blogUrl" INTEGER NOT NULL, "nco:blogUrl:graph" INTEGER);
--#
CREATE TABLE "nco:Role_nco:foafUrl" (ID INTEGER NOT NULL,
"nco:foafUrl" INTEGER NOT NULL, "nco:foafUrl:graph" INTEGER);
--#
CREATE TABLE "nco:Role_nco:hasContactMedium" (ID INTEGER NOT NULL,
"nco:hasContactMedium" INTEGER NOT NULL, "nco:hasContactMedium:graph"
INTEGER);
--#
CREATE TABLE "nco:Role_nco:hasEmailAddress" (ID INTEGER NOT NULL,
"nco:hasEmailAddress" INTEGER NOT NULL, "nco:hasEmailAddress:graph"
INTEGER);
--#
CREATE TABLE "nco:Role_nco:hasIMAddress" (ID INTEGER NOT NULL,
"nco:hasIMAddress" INTEGER NOT NULL, "nco:hasIMAddress:graph"
INTEGER);
--#
CREATE TABLE "nco:Role_nco:hasPhoneNumber" (ID INTEGER NOT NULL,
"nco:hasPhoneNumber" INTEGER NOT NULL, "nco:hasPhoneNumber:graph"
INTEGER);
--#
CREATE TABLE "nco:Role_nco:hasPostalAddress" (ID INTEGER NOT NULL,
"nco:hasPostalAddress" INTEGER NOT NULL, "nco:hasPostalAddress:graph"
INTEGER);
--#
CREATE TABLE "nco:Role_nco:url" (ID INTEGER NOT NULL, "nco:url"
INTEGER NOT NULL, "nco:url:graph" INTEGER);
--#
CREATE TABLE "nco:Role_nco:websiteUrl" (ID INTEGER NOT NULL,
"nco:websiteUrl" INTEGER NOT NULL, "nco:websiteUrl:graph" INTEGER);
--#
CREATE TABLE "nco:VideoTelephoneNumber" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nco:VoicePhoneNumber" (ID INTEGER NOT NULL PRIMARY KEY,
"nco:voiceMail" INTEGER, "nco:voiceMail:graph" INTEGER);
--#
CREATE TABLE "nfo:Application" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Archive" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:uncompressedSize" INTEGER, "nfo:uncompressedSize:graph" INTEGER);
--#
CREATE TABLE "nfo:ArchiveItem" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:isPasswordProtected" INTEGER, "nfo:isPasswordProtected:graph"
INTEGER);
--#
CREATE TABLE "nfo:Attachment" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Audio" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:channels" INTEGER, "nfo:channels:graph" INTEGER,
"nfo:sideChannels" INTEGER, "nfo:sideChannels:graph" INTEGER,
"nfo:lfeChannels" INTEGER, "nfo:lfeChannels:graph" INTEGER,
"nfo:sampleCount" INTEGER, "nfo:sampleCount:graph" INTEGER,
"nfo:bitsPerSample" INTEGER, "nfo:bitsPerSample:graph" INTEGER,
"nfo:frontChannels" INTEGER, "nfo:frontChannels:graph" INTEGER,
"nfo:sampleRate" REAL, "nfo:sampleRate:graph" INTEGER,
"nfo:averageAudioBitrate" REAL, "nfo:averageAudioBitrate:graph"
INTEGER, "nfo:rearChannels" INTEGER, "nfo:rearChannels:graph" INTEGER,
"nfo:gain" INTEGER, "nfo:gain:graph" INTEGER, "nfo:peakGain" INTEGER,
"nfo:peakGain:graph" INTEGER, "nfo:audioOffset" REAL,
"nfo:audioOffset:graph" INTEGER);
--#
CREATE TABLE "nfo:Bookmark" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:bookmarks" INTEGER, "nfo:bookmarks:graph" INTEGER,
"nfo:characterPosition" INTEGER, "nfo:characterPosition:graph"
INTEGER, "nfo:pageNumber" INTEGER, "nfo:pageNumber:graph" INTEGER,
"nfo:streamPosition" INTEGER, "nfo:streamPosition:graph" INTEGER,
"nfo:streamDuration" INTEGER, "nfo:streamDuration:graph" INTEGER);
--#
CREATE TABLE "nfo:BookmarkFolder" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:BookmarkFolder_nfo:containsBookmark" (ID INTEGER NOT
NULL, "nfo:containsBookmark" INTEGER NOT NULL,
"nfo:containsBookmark:graph" INTEGER);
--#
CREATE TABLE "nfo:BookmarkFolder_nfo:containsBookmarkFolder" (ID
INTEGER NOT NULL, "nfo:containsBookmarkFolder" INTEGER NOT NULL,
"nfo:containsBookmarkFolder:graph" INTEGER);
--#
CREATE TABLE "nfo:CompressionType" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Cursor" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:DataContainer" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:DeletedResource" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:originalLocation" TEXT COLLATE NOCASE,
"nfo:originalLocation:graph" INTEGER, "nfo:deletionDate" INTEGER,
"nfo:deletionDate:graph" INTEGER, "nfo:deletionDate:localDate"
INTEGER, "nfo:deletionDate:localTime" INTEGER);
--#
CREATE TABLE "nfo:Document" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:tableOfContents" TEXT COLLATE NOCASE,
"nfo:tableOfContents:graph" INTEGER);
--#
CREATE TABLE "nfo:EmbeddedFileDataObject" (ID INTEGER NOT NULL PRIMARY
KEY, "nfo:encoding" TEXT COLLATE NOCASE, "nfo:encoding:graph"
INTEGER);
--#
CREATE TABLE "nfo:Equipment" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:manufacturer" TEXT COLLATE NOCASE, "nfo:manufacturer:graph"
INTEGER, "nfo:model" TEXT COLLATE NOCASE, "nfo:model:graph" INTEGER,
"nfo:equipmentSoftware" TEXT COLLATE NOCASE,
"nfo:equipmentSoftware:graph" INTEGER);
--#
CREATE TABLE "nfo:Executable" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:FileDataObject" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:fileLastAccessed" INTEGER, "nfo:fileLastAccessed:graph" INTEGER,
"nfo:fileLastAccessed:localDate" INTEGER,
"nfo:fileLastAccessed:localTime" INTEGER, "nfo:fileCreated" INTEGER,
"nfo:fileCreated:graph" INTEGER, "nfo:fileCreated:localDate" INTEGER,
"nfo:fileCreated:localTime" INTEGER, "nfo:fileSize" INTEGER,
"nfo:fileSize:graph" INTEGER, "nfo:permissions" TEXT COLLATE NOCASE,
"nfo:permissions:graph" INTEGER, "nfo:fileName" TEXT COLLATE NOCASE,
"nfo:fileName:graph" INTEGER, "nfo:hasHash" INTEGER,
"nfo:hasHash:graph" INTEGER, "nfo:fileOwner" INTEGER,
"nfo:fileOwner:graph" INTEGER, "nfo:fileLastModified" INTEGER,
"nfo:fileLastModified:graph" INTEGER, "nfo:fileLastModified:localDate"
INTEGER, "nfo:fileLastModified:localTime" INTEGER);
--#
CREATE TABLE "nfo:FileHash" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:hashValue" TEXT COLLATE NOCASE, "nfo:hashValue:graph" INTEGER,
"nfo:hashAlgorithm" TEXT COLLATE NOCASE, "nfo:hashAlgorithm:graph"
INTEGER);
--#
CREATE TABLE "nfo:Filesystem" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:FilesystemImage" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Folder" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Font" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:fontFamily" TEXT COLLATE NOCASE, "nfo:fontFamily:graph" INTEGER,
"nfo:foundry" INTEGER, "nfo:foundry:graph" INTEGER);
--#
CREATE TABLE "nfo:HardDiskPartition" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:HelpDocument" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:HtmlDocument" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Icon" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Image" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:verticalResolution" INTEGER, "nfo:verticalResolution:graph"
INTEGER, "nfo:horizontalResolution" INTEGER,
"nfo:horizontalResolution:graph" INTEGER, "nfo:orientation" INTEGER,
"nfo:orientation:graph" INTEGER);
--#
CREATE TABLE "nfo:Image_nfo:depicts" (ID INTEGER NOT NULL,
"nfo:depicts" INTEGER NOT NULL, "nfo:depicts:graph" INTEGER);
--#
CREATE TABLE "nfo:Image_nfo:hasRegionOfInterest" (ID INTEGER NOT NULL,
"nfo:hasRegionOfInterest" INTEGER NOT NULL,
"nfo:hasRegionOfInterest:graph" INTEGER);
--#
CREATE TABLE "nfo:Media" (ID INTEGER NOT NULL PRIMARY KEY, "nfo:count"
INTEGER, "nfo:count:graph" INTEGER, "nfo:duration" INTEGER,
"nfo:duration:graph" INTEGER, "nfo:compressionType" INTEGER,
"nfo:compressionType:graph" INTEGER, "nfo:hasMediaStream" INTEGER,
"nfo:hasMediaStream:graph" INTEGER, "nfo:bitDepth" INTEGER,
"nfo:bitDepth:graph" INTEGER, "nfo:codec" TEXT COLLATE NOCASE,
"nfo:codec:graph" INTEGER, "nfo:encodedBy" TEXT COLLATE NOCASE,
"nfo:encodedBy:graph" INTEGER, "nfo:bitrateType" TEXT COLLATE NOCASE,
"nfo:bitrateType:graph" INTEGER, "nfo:averageBitrate" REAL,
"nfo:averageBitrate:graph" INTEGER, "nfo:genre" TEXT COLLATE NOCASE,
"nfo:genre:graph" INTEGER, "nfo:equipment" INTEGER,
"nfo:equipment:graph" INTEGER, "nfo:lastPlayedPosition" INTEGER,
"nfo:lastPlayedPosition:graph" INTEGER, "nmm:genre" TEXT COLLATE
NOCASE, "nmm:genre:graph" INTEGER, "nmm:skipCounter" INTEGER,
"nmm:skipCounter:graph" INTEGER, "nmm:dlnaProfile" TEXT COLLATE
NOCASE, "nmm:dlnaProfile:graph" INTEGER, "nmm:dlnaMime" TEXT COLLATE
NOCASE, "nmm:dlnaMime:graph" INTEGER, "nmm:uPnPShared" INTEGER,
"nmm:uPnPShared:graph" INTEGER, "mtp:credits" TEXT COLLATE NOCASE,
"mtp:credits:graph" INTEGER, "mtp:creator" TEXT COLLATE NOCASE,
"mtp:creator:graph" INTEGER);
--#
CREATE TABLE "nfo:MediaFileListEntry" (ID INTEGER NOT NULL PRIMARY
KEY, "nfo:listPosition" REAL, "nfo:listPosition:graph" INTEGER,
"nfo:entryUrl" TEXT COLLATE NOCASE, "nfo:entryUrl:graph" INTEGER);
--#
CREATE TABLE "nfo:MediaList" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:entryCounter" INTEGER, "nfo:entryCounter:graph" INTEGER,
"nfo:listDuration" INTEGER, "nfo:listDuration:graph" INTEGER);
--#
CREATE TABLE "nfo:MediaList_nfo:hasMediaFileListEntry" (ID INTEGER NOT
NULL, "nfo:hasMediaFileListEntry" INTEGER NOT NULL,
"nfo:hasMediaFileListEntry:graph" INTEGER);
--#
CREATE TABLE "nfo:MediaList_nfo:mediaListEntry" (ID INTEGER NOT NULL,
"nfo:mediaListEntry" INTEGER NOT NULL, "nfo:mediaListEntry:graph"
INTEGER);
--#
CREATE TABLE "nfo:MediaStream" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Media_mtp:hidden" (ID INTEGER NOT NULL, "mtp:hidden"
INTEGER NOT NULL, "mtp:hidden:graph" INTEGER);
--#
CREATE TABLE "nfo:Media_nmm:alternativeMedia" (ID INTEGER NOT NULL,
"nmm:alternativeMedia" INTEGER NOT NULL, "nmm:alternativeMedia:graph"
INTEGER);
--#
CREATE TABLE "nfo:MindMap" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Note" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:OperatingSystem" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Orientation" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:PaginatedTextDocument" (ID INTEGER NOT NULL PRIMARY
KEY, "nfo:pageCount" INTEGER, "nfo:pageCount:graph" INTEGER);
--#
CREATE TABLE "nfo:PlainTextDocument" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Presentation" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:RasterImage" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:RegionOfInterest" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:regionOfInterestX" REAL, "nfo:regionOfInterestX:graph" INTEGER,
"nfo:regionOfInterestY" REAL, "nfo:regionOfInterestY:graph" INTEGER,
"nfo:regionOfInterestWidth" REAL, "nfo:regionOfInterestWidth:graph"
INTEGER, "nfo:regionOfInterestHeight" REAL,
"nfo:regionOfInterestHeight:graph" INTEGER, "nfo:regionOfInterestType"
INTEGER, "nfo:regionOfInterestType:graph" INTEGER, "nfo:roiRefersTo"
INTEGER, "nfo:roiRefersTo:graph" INTEGER);
--#
CREATE TABLE "nfo:RegionOfInterestContent" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:RemoteDataObject" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:RemotePortAddress" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Software" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:conflicts" INTEGER, "nfo:conflicts:graph" INTEGER,
"nfo:supercedes" INTEGER, "nfo:supercedes:graph" INTEGER,
"nfo:softwareIcon" INTEGER, "nfo:softwareIcon:graph" INTEGER,
"nfo:softwareCmdLine" TEXT COLLATE NOCASE,
"nfo:softwareCmdLine:graph" INTEGER);
--#
CREATE TABLE "nfo:SoftwareApplication" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:SoftwareCategory" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:softwareCategoryIcon" INTEGER, "nfo:softwareCategoryIcon:graph"
INTEGER);
--#
CREATE TABLE "nfo:SoftwareItem" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:SoftwareService" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:SourceCode" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:commentCharacterCount" INTEGER, "nfo:commentCharacterCount:graph"
INTEGER, "nfo:programmingLanguage" TEXT COLLATE NOCASE,
"nfo:programmingLanguage:graph" INTEGER, "nfo:definesClass" TEXT
COLLATE NOCASE, "nfo:definesClass:graph" INTEGER,
"nfo:definesFunction" TEXT COLLATE NOCASE,
"nfo:definesFunction:graph" INTEGER, "nfo:definesGlobalVariable" TEXT
COLLATE NOCASE, "nfo:definesGlobalVariable:graph" INTEGER);
--#
CREATE TABLE "nfo:Spreadsheet" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:TextDocument" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:wordCount" INTEGER, "nfo:wordCount:graph" INTEGER,
"nfo:lineCount" INTEGER, "nfo:lineCount:graph" INTEGER,
"nfo:characterCount" INTEGER, "nfo:characterCount:graph" INTEGER);
--#
CREATE TABLE "nfo:Trash" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:VectorImage" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nfo:Video" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:frameRate" REAL, "nfo:frameRate:graph" INTEGER, "nfo:frameCount"
INTEGER, "nfo:frameCount:graph" INTEGER, "nfo:averageVideoBitrate"
REAL, "nfo:averageVideoBitrate:graph" INTEGER);
--#
CREATE TABLE "nfo:Visual" (ID INTEGER NOT NULL PRIMARY KEY,
"nie:contentCreated" INTEGER, "nie:contentCreated:graph" INTEGER,
"nie:contentCreated:localDate" INTEGER, "nie:contentCreated:localTime"
INTEGER, "nfo:aspectRatio" REAL, "nfo:aspectRatio:graph" INTEGER,
"nfo:heading" REAL, "nfo:heading:graph" INTEGER, "nfo:tilt" REAL,
"nfo:tilt:graph" INTEGER, "nfo:interlaceMode" INTEGER,
"nfo:interlaceMode:graph" INTEGER, "nfo:height" INTEGER,
"nfo:height:graph" INTEGER, "nfo:width" INTEGER, "nfo:width:graph"
INTEGER, "nfo:colorDepth" INTEGER, "nfo:colorDepth:graph" INTEGER);
--#
CREATE TABLE "nfo:WebHistory" (ID INTEGER NOT NULL PRIMARY KEY,
"nfo:domain" TEXT COLLATE NOCASE, "nfo:domain:graph" INTEGER,
"nfo:uri" TEXT COLLATE NOCASE, "nfo:uri:graph" INTEGER);
--#
CREATE TABLE "nfo:Website" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nid3:ID3Audio" (ID INTEGER NOT NULL PRIMARY KEY,
"nid3:title" TEXT COLLATE NOCASE, "nid3:title:graph" INTEGER,
"nid3:albumTitle" TEXT COLLATE NOCASE, "nid3:albumTitle:graph"
INTEGER, "nid3:contentType" TEXT COLLATE NOCASE,
"nid3:contentType:graph" INTEGER, "nid3:length" INTEGER,
"nid3:length:graph" INTEGER, "nid3:recordingYear" INTEGER,
"nid3:recordingYear:graph" INTEGER, "nid3:trackNumber" TEXT COLLATE
NOCASE, "nid3:trackNumber:graph" INTEGER, "nid3:partOfSet" TEXT
COLLATE NOCASE, "nid3:partOfSet:graph" INTEGER, "nid3:comments" TEXT
COLLATE NOCASE, "nid3:comments:graph" INTEGER);
--#
CREATE TABLE "nid3:ID3Audio_nid3:leadArtist" (ID INTEGER NOT NULL,
"nid3:leadArtist" INTEGER NOT NULL, "nid3:leadArtist:graph" INTEGER);
--#
CREATE TABLE "nie:DataObject" (ID INTEGER NOT NULL PRIMARY KEY,
"nie:url" TEXT COLLATE NOCASE UNIQUE, "nie:url:graph" INTEGER,
"nie:byteSize" INTEGER, "nie:byteSize:graph" INTEGER,
"nie:interpretedAs" INTEGER, "nie:interpretedAs:graph" INTEGER,
"nie:lastRefreshed" INTEGER, "nie:lastRefreshed:graph" INTEGER,
"nie:lastRefreshed:localDate" INTEGER, "nie:lastRefreshed:localTime"
INTEGER, "nie:created" INTEGER, "nie:created:graph" INTEGER,
"nie:created:localDate" INTEGER, "nie:created:localTime" INTEGER,
"nfo:belongsToContainer" INTEGER, "nfo:belongsToContainer:graph"
INTEGER, "tracker:available" INTEGER, "tracker:available:graph"
INTEGER);
--#
CREATE TABLE "nie:DataObject_nie:dataSource" (ID INTEGER NOT NULL,
"nie:dataSource" INTEGER NOT NULL, "nie:dataSource:graph" INTEGER);
--#
CREATE TABLE "nie:DataObject_nie:isPartOf" (ID INTEGER NOT NULL,
"nie:isPartOf" INTEGER NOT NULL, "nie:isPartOf:graph" INTEGER);
--#
CREATE TABLE "nie:DataSource" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nie:InformationElement" (ID INTEGER NOT NULL PRIMARY
KEY, "nie:title" TEXT COLLATE NOCASE, "nie:title:graph" INTEGER,
"nie:contentLastModified" INTEGER, "nie:contentLastModified:graph"
INTEGER, "nie:contentLastModified:localDate" INTEGER,
"nie:contentLastModified:localTime" INTEGER, "nie:subject" TEXT
COLLATE NOCASE, "nie:subject:graph" INTEGER, "nie:mimeType" TEXT
COLLATE NOCASE, "nie:mimeType:graph" INTEGER, "nie:language" TEXT
COLLATE NOCASE, "nie:language:graph" INTEGER, "nie:plainTextContent"
TEXT COLLATE NOCASE, "nie:plainTextContent:graph" INTEGER,
"nie:legal" TEXT COLLATE NOCASE, "nie:legal:graph" INTEGER,
"nie:generator" TEXT COLLATE NOCASE, "nie:generator:graph" INTEGER,
"nie:description" TEXT COLLATE NOCASE, "nie:description:graph"
INTEGER, "nie:disclaimer" TEXT COLLATE NOCASE, "nie:disclaimer:graph"
INTEGER, "nie:depends" INTEGER, "nie:depends:graph" INTEGER,
"nie:links" INTEGER, "nie:links:graph" INTEGER, "nie:copyright" TEXT
COLLATE NOCASE, "nie:copyright:graph" INTEGER, "nie:comment" TEXT
COLLATE NOCASE, "nie:comment:graph" INTEGER, "nie:isStoredAs"
INTEGER, "nie:isStoredAs:graph" INTEGER, "nie:version" TEXT COLLATE
NOCASE, "nie:version:graph" INTEGER, "nie:contentCreated" INTEGER,
"nie:contentCreated:graph" INTEGER, "nie:contentCreated:localDate"
INTEGER, "nie:contentCreated:localTime" INTEGER, "nie:contentAccessed"
INTEGER, "nie:contentAccessed:graph" INTEGER,
"nie:contentAccessed:localDate" INTEGER,
"nie:contentAccessed:localTime" INTEGER, "nie:license" TEXT COLLATE
NOCASE, "nie:license:graph" INTEGER, "nie:identifier" TEXT COLLATE
NOCASE, "nie:identifier:graph" INTEGER, "nie:licenseType" TEXT
COLLATE NOCASE, "nie:licenseType:graph" INTEGER, "nie:characterSet"
TEXT COLLATE NOCASE, "nie:characterSet:graph" INTEGER,
"nie:contentSize" INTEGER, "nie:contentSize:graph" INTEGER,
"nie:rootElementOf" INTEGER, "nie:rootElementOf:graph" INTEGER,
"nie:usageCounter" INTEGER, "nie:usageCounter:graph" INTEGER,
"nco:publisher" INTEGER, "nco:publisher:graph" INTEGER,
"nfo:isContentEncrypted" INTEGER, "nfo:isContentEncrypted:graph"
INTEGER, "slo:location" INTEGER, "slo:location:graph" INTEGER,
"nfo:isBootable" INTEGER, "nfo:isBootable:graph" INTEGER, "osinfo:id"
TEXT COLLATE NOCASE, "osinfo:id:graph" INTEGER, "osinfo:mediaId" TEXT
COLLATE NOCASE, "osinfo:mediaId:graph" INTEGER);
--#
CREATE TABLE "nie:InformationElement_mlo:location" (ID INTEGER NOT
NULL, "mlo:location" INTEGER NOT NULL, "mlo:location:graph" INTEGER);
--#
CREATE TABLE "nie:InformationElement_nao:hasProperty" (ID INTEGER NOT
NULL, "nao:hasProperty" INTEGER NOT NULL, "nao:hasProperty:graph"
INTEGER);
--#
CREATE TABLE "nie:InformationElement_nco:contributor" (ID INTEGER NOT
NULL, "nco:contributor" INTEGER NOT NULL, "nco:contributor:graph"
INTEGER);
--#
CREATE TABLE "nie:InformationElement_nco:creator" (ID INTEGER NOT
NULL, "nco:creator" INTEGER NOT NULL, "nco:creator:graph" INTEGER);
--#
CREATE TABLE "nie:InformationElement_nie:hasLogicalPart" (ID INTEGER
NOT NULL, "nie:hasLogicalPart" INTEGER NOT NULL,
"nie:hasLogicalPart:graph" INTEGER);
--#
CREATE TABLE "nie:InformationElement_nie:hasPart" (ID INTEGER NOT
NULL, "nie:hasPart" INTEGER NOT NULL, "nie:hasPart:graph" INTEGER);
--#
CREATE TABLE "nie:InformationElement_nie:informationElementDate" (ID
INTEGER NOT NULL, "nie:informationElementDate" INTEGER NOT NULL,
"nie:informationElementDate:graph" INTEGER,
"nie:informationElementDate:localDate" INTEGER NOT NULL,
"nie:informationElementDate:localTime" INTEGER NOT NULL);
--#
CREATE TABLE "nie:InformationElement_nie:isLogicalPartOf" (ID INTEGER
NOT NULL, "nie:isLogicalPartOf" INTEGER NOT NULL,
"nie:isLogicalPartOf:graph" INTEGER);
--#
CREATE TABLE "nie:InformationElement_nie:keyword" (ID INTEGER NOT
NULL, "nie:keyword" TEXT NOT NULL, "nie:keyword:graph" INTEGER);
--#
CREATE TABLE "nie:InformationElement_nie:relatedTo" (ID INTEGER NOT
NULL, "nie:relatedTo" INTEGER NOT NULL, "nie:relatedTo:graph"
INTEGER);
--#
CREATE TABLE "nmm:AnalogRadio" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:modulation" INTEGER, "nmm:modulation:graph" INTEGER,
"nmm:frequency" INTEGER, "nmm:frequency:graph" INTEGER);
--#
CREATE TABLE "nmm:Artist" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:artistName" TEXT COLLATE NOCASE, "nmm:artistName:graph"
INTEGER);
--#
CREATE TABLE "nmm:DigitalRadio" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:streamingBitrate" INTEGER, "nmm:streamingBitrate:graph" INTEGER,
"nmm:encoding" TEXT COLLATE NOCASE, "nmm:encoding:graph" INTEGER,
"nmm:protocol" TEXT COLLATE NOCASE, "nmm:protocol:graph" INTEGER);
--#
CREATE TABLE "nmm:Flash" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmm:ImageList" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmm:MeteringMode" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmm:MusicAlbum" (ID INTEGER NOT NULL PRIMARY KEY,
"nie:title" TEXT COLLATE NOCASE, "nie:title:graph" INTEGER,
"nmm:albumTrackCount" INTEGER, "nmm:albumTrackCount:graph" INTEGER,
"nmm:albumTitle" TEXT COLLATE NOCASE, "nmm:albumTitle:graph" INTEGER,
"nmm:albumDuration" INTEGER, "nmm:albumDuration:graph" INTEGER,
"nmm:albumGain" INTEGER, "nmm:albumGain:graph" INTEGER,
"nmm:albumPeakGain" INTEGER, "nmm:albumPeakGain:graph" INTEGER);
--#
CREATE TABLE "nmm:MusicAlbumDisc" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:albumDiscAlbum" INTEGER, "nmm:albumDiscAlbum:graph" INTEGER,
"nmm:musicCDIdentifier" TEXT COLLATE NOCASE,
"nmm:musicCDIdentifier:graph" INTEGER, "nmm:setNumber" INTEGER,
"nmm:setNumber:graph" INTEGER);
--#
CREATE TABLE "nmm:MusicAlbum_nmm:albumArtist" (ID INTEGER NOT NULL,
"nmm:albumArtist" INTEGER NOT NULL, "nmm:albumArtist:graph" INTEGER);
--#
CREATE TABLE "nmm:MusicPiece" (ID INTEGER NOT NULL PRIMARY KEY,
"nie:title" TEXT COLLATE NOCASE, "nie:title:graph" INTEGER,
"nmm:musicAlbum" INTEGER, "nmm:musicAlbum:graph" INTEGER,
"nmm:musicAlbumDisc" INTEGER, "nmm:musicAlbumDisc:graph" INTEGER,
"nmm:beatsPerMinute" INTEGER, "nmm:beatsPerMinute:graph" INTEGER,
"nmm:performer" INTEGER, "nmm:performer:graph" INTEGER, "nmm:composer"
INTEGER, "nmm:composer:graph" INTEGER, "nmm:lyricist" INTEGER,
"nmm:lyricist:graph" INTEGER, "nmm:trackNumber" INTEGER,
"nmm:trackNumber:graph" INTEGER,
"nmm:internationalStandardRecordingCode" TEXT COLLATE NOCASE,
"nmm:internationalStandardRecordingCode:graph" INTEGER);
--#
CREATE TABLE "nmm:MusicPiece_nmm:lyrics" (ID INTEGER NOT NULL,
"nmm:lyrics" INTEGER NOT NULL, "nmm:lyrics:graph" INTEGER);
--#
CREATE TABLE "nmm:Photo" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:exposureTime" REAL, "nmm:exposureTime:graph" INTEGER, "nmm:flash"
INTEGER, "nmm:flash:graph" INTEGER, "nmm:fnumber" REAL,
"nmm:fnumber:graph" INTEGER, "nmm:focalLength" REAL,
"nmm:focalLength:graph" INTEGER, "nmm:isoSpeed" REAL,
"nmm:isoSpeed:graph" INTEGER, "nmm:meteringMode" INTEGER,
"nmm:meteringMode:graph" INTEGER, "nmm:whiteBalance" INTEGER,
"nmm:whiteBalance:graph" INTEGER, "nmm:isCropped" INTEGER,
"nmm:isCropped:graph" INTEGER, "nmm:isColorCorrected" INTEGER,
"nmm:isColorCorrected:graph" INTEGER);
--#
CREATE TABLE "nmm:Playlist" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmm:RadioModulation" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmm:RadioStation" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:radioIcon" INTEGER, "nmm:radioIcon:graph" INTEGER, "nmm:radioPTY"
INTEGER, "nmm:radioPTY:graph" INTEGER);
--#
CREATE TABLE "nmm:RadioStation_nmm:carrier" (ID INTEGER NOT NULL,
"nmm:carrier" INTEGER NOT NULL, "nmm:carrier:graph" INTEGER);
--#
CREATE TABLE "nmm:SynchronizedText" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:isForHearingImpaired" INTEGER, "nmm:isForHearingImpaired:graph"
INTEGER);
--#
CREATE TABLE "nmm:Video" (ID INTEGER NOT NULL PRIMARY KEY,
"nmm:videoAlbum" INTEGER, "nmm:videoAlbum:graph" INTEGER,
"nmm:isSeries" INTEGER, "nmm:isSeries:graph" INTEGER, "nmm:season"
INTEGER, "nmm:season:graph" INTEGER, "nmm:episodeNumber" INTEGER,
"nmm:episodeNumber:graph" INTEGER, "nmm:runTime" INTEGER,
"nmm:runTime:graph" INTEGER, "nmm:synopsis" TEXT COLLATE NOCASE,
"nmm:synopsis:graph" INTEGER, "nmm:MPAARating" TEXT COLLATE NOCASE,
"nmm:MPAARating:graph" INTEGER, "nmm:category" TEXT COLLATE NOCASE,
"nmm:category:graph" INTEGER, "nmm:producedBy" INTEGER,
"nmm:producedBy:graph" INTEGER, "nmm:hasSubtitle" INTEGER,
"nmm:hasSubtitle:graph" INTEGER, "nmm:isContentEncrypted" INTEGER,
"nmm:isContentEncrypted:graph" INTEGER, "mtp:fourCC" TEXT COLLATE
NOCASE, "mtp:fourCC:graph" INTEGER, "mtp:waveformat" TEXT COLLATE
NOCASE, "mtp:waveformat:graph" INTEGER);
--#
CREATE TABLE "nmm:Video_mtp:scantype" (ID INTEGER NOT NULL,
"mtp:scantype" INTEGER NOT NULL, "mtp:scantype:graph" INTEGER);
--#
CREATE TABLE "nmm:Video_nmm:director" (ID INTEGER NOT NULL,
"nmm:director" INTEGER NOT NULL, "nmm:director:graph" INTEGER);
--#
CREATE TABLE "nmm:Video_nmm:leadActor" (ID INTEGER NOT NULL,
"nmm:leadActor" INTEGER NOT NULL, "nmm:leadActor:graph" INTEGER);
--#
CREATE TABLE "nmm:Video_nmm:subtitle" (ID INTEGER NOT NULL,
"nmm:subtitle" INTEGER NOT NULL, "nmm:subtitle:graph" INTEGER);
--#
CREATE TABLE "nmm:WhiteBalance" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:Attachment" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:Call" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:sentDate" INTEGER, "nmo:sentDate:graph" INTEGER,
"nmo:sentDate:localDate" INTEGER, "nmo:sentDate:localTime" INTEGER,
"nmo:duration" INTEGER, "nmo:duration:graph" INTEGER);
--#
CREATE TABLE "nmo:CommunicationChannel" (ID INTEGER NOT NULL PRIMARY
KEY, "nmo:lastMessageDate" INTEGER, "nmo:lastMessageDate:graph"
INTEGER, "nmo:lastMessageDate:localDate" INTEGER,
"nmo:lastMessageDate:localTime" INTEGER,
"nmo:lastSuccessfulMessageDate" INTEGER,
"nmo:lastSuccessfulMessageDate:graph" INTEGER,
"nmo:lastSuccessfulMessageDate:localDate" INTEGER,
"nmo:lastSuccessfulMessageDate:localTime" INTEGER);
--#
CREATE TABLE "nmo:CommunicationChannel_nmo:hasParticipant" (ID INTEGER
NOT NULL, "nmo:hasParticipant" INTEGER NOT NULL,
"nmo:hasParticipant:graph" INTEGER);
--#
CREATE TABLE "nmo:Conversation" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:DeliveryStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:Email" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:hasContent" INTEGER, "nmo:hasContent:graph" INTEGER,
"nmo:isFlagged" INTEGER, "nmo:isFlagged:graph" INTEGER, "nmo:isRecent"
INTEGER, "nmo:isRecent:graph" INTEGER, "nmo:status" TEXT COLLATE
NOCASE, "nmo:status:graph" INTEGER, "nmo:responseType" TEXT COLLATE
NOCASE, "nmo:responseType:graph" INTEGER);
--#
CREATE TABLE "nmo:Email_nmo:contentMimeType" (ID INTEGER NOT NULL,
"nmo:contentMimeType" TEXT NOT NULL, "nmo:contentMimeType:graph"
INTEGER);
--#
CREATE TABLE "nmo:IMMessage" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:MMSMessage" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:mmsHasContent" INTEGER, "nmo:mmsHasContent:graph" INTEGER);
--#
CREATE TABLE "nmo:MailAccount" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:accountName" TEXT COLLATE NOCASE, "nmo:accountName:graph"
INTEGER, "nmo:accountDisplayName" TEXT COLLATE NOCASE,
"nmo:accountDisplayName:graph" INTEGER, "nmo:fromAddress" INTEGER,
"nmo:fromAddress:graph" INTEGER, "nmo:signature" TEXT COLLATE NOCASE,
"nmo:signature:graph" INTEGER);
--#
CREATE TABLE "nmo:MailFolder" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:folderName" TEXT COLLATE NOCASE, "nmo:folderName:graph" INTEGER,
"nmo:serverCount" INTEGER, "nmo:serverCount:graph" INTEGER,
"nmo:serverUnreadCount" INTEGER, "nmo:serverUnreadCount:graph"
INTEGER);
--#
CREATE TABLE "nmo:MailboxDataObject" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:Message" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:sentDate" INTEGER, "nmo:sentDate:graph" INTEGER,
"nmo:sentDate:localDate" INTEGER, "nmo:sentDate:localTime" INTEGER,
"nmo:from" INTEGER, "nmo:from:graph" INTEGER, "nmo:isAnswered"
INTEGER, "nmo:isAnswered:graph" INTEGER, "nmo:isDeleted" INTEGER,
"nmo:isDeleted:graph" INTEGER, "nmo:isDraft" INTEGER,
"nmo:isDraft:graph" INTEGER, "nmo:isRead" INTEGER, "nmo:isRead:graph"
INTEGER, "nmo:isSent" INTEGER, "nmo:isSent:graph" INTEGER,
"nmo:isEmergency" INTEGER, "nmo:isEmergency:graph" INTEGER,
"nmo:htmlMessageContent" TEXT COLLATE NOCASE,
"nmo:htmlMessageContent:graph" INTEGER, "nmo:messageId" TEXT COLLATE
NOCASE, "nmo:messageId:graph" INTEGER, "nmo:messageSubject" TEXT
COLLATE NOCASE, "nmo:messageSubject:graph" INTEGER,
"nmo:receivedDate" INTEGER, "nmo:receivedDate:graph" INTEGER,
"nmo:receivedDate:localDate" INTEGER, "nmo:receivedDate:localTime"
INTEGER, "nmo:replyTo" INTEGER, "nmo:replyTo:graph" INTEGER,
"nmo:sender" INTEGER, "nmo:sender:graph" INTEGER, "nmo:conversation"
INTEGER, "nmo:conversation:graph" INTEGER, "nmo:communicationChannel"
INTEGER, "nmo:communicationChannel:graph" INTEGER,
"nmo:deliveryStatus" INTEGER, "nmo:deliveryStatus:graph" INTEGER,
"nmo:reportDelivery" INTEGER, "nmo:reportDelivery:graph" INTEGER,
"nmo:sentWithReportRead" INTEGER, "nmo:sentWithReportRead:graph"
INTEGER, "nmo:reportReadStatus" INTEGER, "nmo:reportReadStatus:graph"
INTEGER, "nmo:mustAnswerReportRead" INTEGER,
"nmo:mustAnswerReportRead:graph" INTEGER, "nmo:mmsId" TEXT COLLATE
NOCASE, "nmo:mmsId:graph" INTEGER);
--#
CREATE TABLE "nmo:MessageHeader" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:headerName" TEXT COLLATE NOCASE, "nmo:headerName:graph" INTEGER,
"nmo:headerValue" TEXT COLLATE NOCASE, "nmo:headerValue:graph"
INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:bcc" (ID INTEGER NOT NULL, "nmo:bcc"
INTEGER NOT NULL, "nmo:bcc:graph" INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:cc" (ID INTEGER NOT NULL, "nmo:cc"
INTEGER NOT NULL, "nmo:cc:graph" INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:hasAttachment" (ID INTEGER NOT NULL,
"nmo:hasAttachment" INTEGER NOT NULL, "nmo:hasAttachment:graph"
INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:inReplyTo" (ID INTEGER NOT NULL,
"nmo:inReplyTo" INTEGER NOT NULL, "nmo:inReplyTo:graph" INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:messageHeader" (ID INTEGER NOT NULL,
"nmo:messageHeader" INTEGER NOT NULL, "nmo:messageHeader:graph"
INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:recipient" (ID INTEGER NOT NULL,
"nmo:recipient" INTEGER NOT NULL, "nmo:recipient:graph" INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:references" (ID INTEGER NOT NULL,
"nmo:references" INTEGER NOT NULL, "nmo:references:graph" INTEGER);
--#
CREATE TABLE "nmo:Message_nmo:to" (ID INTEGER NOT NULL, "nmo:to"
INTEGER NOT NULL, "nmo:to:graph" INTEGER);
--#
CREATE TABLE "nmo:MimePart" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:charSet" TEXT COLLATE NOCASE, "nmo:charSet:graph" INTEGER,
"nmo:contentId" TEXT COLLATE NOCASE, "nmo:contentId:graph" INTEGER,
"nmo:contentTransferEncoding" TEXT COLLATE NOCASE,
"nmo:contentTransferEncoding:graph" INTEGER, "nmo:contentDescription"
TEXT COLLATE NOCASE, "nmo:contentDescription:graph" INTEGER,
"nmo:contentDisposition" TEXT COLLATE NOCASE,
"nmo:contentDisposition:graph" INTEGER);
--#
CREATE TABLE "nmo:MimePart_nmo:mimeHeader" (ID INTEGER NOT NULL,
"nmo:mimeHeader" INTEGER NOT NULL, "nmo:mimeHeader:graph" INTEGER);
--#
CREATE TABLE "nmo:Multipart" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:Multipart_nmo:partBoundary" (ID INTEGER NOT NULL,
"nmo:partBoundary" TEXT NOT NULL, "nmo:partBoundary:graph" INTEGER);
--#
CREATE TABLE "nmo:PermanentChannel" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:PhoneMessage" (ID INTEGER NOT NULL PRIMARY KEY,
"nmo:fromVCard" INTEGER, "nmo:fromVCard:graph" INTEGER, "nmo:encoding"
TEXT COLLATE NOCASE, "nmo:encoding:graph" INTEGER,
"nmo:phoneMessageId" INTEGER, "nmo:phoneMessageId:graph" INTEGER,
"nmo:validityPeriod" INTEGER, "nmo:validityPeriod:graph" INTEGER);
--#
CREATE TABLE "nmo:PhoneMessageFolder" (ID INTEGER NOT NULL PRIMARY
KEY, "nmo:phoneMessageFolderId" TEXT COLLATE NOCASE,
"nmo:phoneMessageFolderId:graph" INTEGER);
--#
CREATE TABLE "nmo:PhoneMessageFolder_nmo:containsPhoneMessage" (ID
INTEGER NOT NULL, "nmo:containsPhoneMessage" INTEGER NOT NULL,
"nmo:containsPhoneMessage:graph" INTEGER);
--#
CREATE TABLE "nmo:PhoneMessageFolder_nmo:containsPhoneMessageFolder"
(ID INTEGER NOT NULL, "nmo:containsPhoneMessageFolder" INTEGER NOT
NULL, "nmo:containsPhoneMessageFolder:graph" INTEGER);
--#
CREATE TABLE "nmo:PhoneMessage_nmo:toVCard" (ID INTEGER NOT NULL,
"nmo:toVCard" INTEGER NOT NULL, "nmo:toVCard:graph" INTEGER);
--#
CREATE TABLE "nmo:ReportReadStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:SMSMessage" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:TransientChannel" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nmo:VOIPCall" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "nrl:InverseFunctionalProperty" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "osinfo:Installer" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "poi:ObjectOfInterest" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "rdf:Property" (ID INTEGER NOT NULL PRIMARY KEY,
"rdfs:domain" INTEGER, "rdfs:domain:graph" INTEGER, "rdfs:range"
INTEGER, "rdfs:range:graph" INTEGER, "tracker:indexed" INTEGER,
"tracker:indexed:graph" INTEGER, "tracker:secondaryIndex" INTEGER,
"tracker:secondaryIndex:graph" INTEGER, "tracker:fulltextIndexed"
INTEGER, "tracker:fulltextIndexed:graph" INTEGER,
"tracker:fulltextNoLimit" INTEGER, "tracker:fulltextNoLimit:graph"
INTEGER, "tracker:transient" INTEGER, "tracker:transient:graph"
INTEGER, "tracker:weight" INTEGER, "tracker:weight:graph" INTEGER,
"tracker:defaultValue" TEXT COLLATE NOCASE,
"tracker:defaultValue:graph" INTEGER, "nrl:maxCardinality" INTEGER,
"nrl:maxCardinality:graph" INTEGER, "tracker:writeback" INTEGER,
"tracker:writeback:graph" INTEGER, "tracker:forceJournal" INTEGER,
"tracker:forceJournal:graph" INTEGER);
--#
CREATE TABLE "rdf:Property_rdfs:subPropertyOf" (ID INTEGER NOT NULL,
"rdfs:subPropertyOf" INTEGER NOT NULL, "rdfs:subPropertyOf:graph"
INTEGER);
--#
CREATE TABLE "rdfs:Class" (ID INTEGER NOT NULL PRIMARY KEY,
"tracker:notify" INTEGER, "tracker:notify:graph" INTEGER);
--#
CREATE TABLE "rdfs:Class_rdfs:subClassOf" (ID INTEGER NOT NULL,
"rdfs:subClassOf" INTEGER NOT NULL, "rdfs:subClassOf:graph" INTEGER);
--#
CREATE TABLE "rdfs:Class_tracker:domainIndex" (ID INTEGER NOT NULL,
"tracker:domainIndex" INTEGER NOT NULL, "tracker:domainIndex:graph"
INTEGER);
--#
CREATE TABLE "rdfs:Literal" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "rdfs:Resource" (ID INTEGER NOT NULL PRIMARY KEY,
Available INTEGER NOT NULL, "rdfs:comment" TEXT COLLATE NOCASE,
"rdfs:comment:graph" INTEGER, "rdfs:label" TEXT COLLATE NOCASE,
"rdfs:label:graph" INTEGER, "tracker:added" INTEGER,
"tracker:added:graph" INTEGER, "tracker:added:localDate" INTEGER,
"tracker:added:localTime" INTEGER, "tracker:modified" INTEGER,
"tracker:modified:graph" INTEGER, "tracker:damaged" INTEGER,
"tracker:damaged:graph" INTEGER, "dc:title" TEXT COLLATE NOCASE,
"dc:title:graph" INTEGER, "dc:creator" TEXT COLLATE NOCASE,
"dc:creator:graph" INTEGER, "dc:subject" TEXT COLLATE NOCASE,
"dc:subject:graph" INTEGER, "dc:description" TEXT COLLATE NOCASE,
"dc:description:graph" INTEGER, "dc:publisher" TEXT COLLATE NOCASE,
"dc:publisher:graph" INTEGER, "dc:type" TEXT COLLATE NOCASE,
"dc:type:graph" INTEGER, "dc:format" TEXT COLLATE NOCASE,
"dc:format:graph" INTEGER, "dc:identifier" TEXT COLLATE NOCASE,
"dc:identifier:graph" INTEGER, "dc:language" TEXT COLLATE NOCASE,
"dc:language:graph" INTEGER, "dc:coverage" TEXT COLLATE NOCASE,
"dc:coverage:graph" INTEGER, "dc:rights" TEXT COLLATE NOCASE,
"dc:rights:graph" INTEGER, "nao:identifier" TEXT COLLATE NOCASE,
"nao:identifier:graph" INTEGER, "nao:numericRating" REAL,
"nao:numericRating:graph" INTEGER, "nao:lastModified" INTEGER,
"nao:lastModified:graph" INTEGER, "nao:lastModified:localDate"
INTEGER, "nao:lastModified:localTime" INTEGER);
--#
CREATE TABLE "rdfs:Resource_dc:contributor" (ID INTEGER NOT NULL,
"dc:contributor" TEXT NOT NULL, "dc:contributor:graph" INTEGER);
--#
CREATE TABLE "rdfs:Resource_dc:date" (ID INTEGER NOT NULL, "dc:date"
INTEGER NOT NULL, "dc:date:graph" INTEGER, "dc:date:localDate" INTEGER
NOT NULL, "dc:date:localTime" INTEGER NOT NULL);
--#
CREATE TABLE "rdfs:Resource_dc:relation" (ID INTEGER NOT NULL,
"dc:relation" TEXT NOT NULL, "dc:relation:graph" INTEGER);
--#
CREATE TABLE "rdfs:Resource_dc:source" (ID INTEGER NOT NULL,
"dc:source" INTEGER NOT NULL, "dc:source:graph" INTEGER);
--#
CREATE TABLE "rdfs:Resource_nao:deprecated" (ID INTEGER NOT NULL,
"nao:deprecated" INTEGER NOT NULL, "nao:deprecated:graph" INTEGER);
--#
CREATE TABLE "rdfs:Resource_nao:hasTag" (ID INTEGER NOT NULL,
"nao:hasTag" INTEGER NOT NULL, "nao:hasTag:graph" INTEGER);
--#
CREATE TABLE "rdfs:Resource_nao:isRelated" (ID INTEGER NOT NULL,
"nao:isRelated" INTEGER NOT NULL, "nao:isRelated:graph" INTEGER);
--#
CREATE TABLE "rdfs:Resource_rdf:type" (ID INTEGER NOT NULL, "rdf:type"
INTEGER NOT NULL, "rdf:type:graph" INTEGER);
--#
CREATE TABLE "scal:AccessLevel" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:AttendanceStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:Attendee" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:attendanceStatus" INTEGER, "scal:attendanceStatus:graph"
INTEGER, "scal:attendeeRole" INTEGER, "scal:attendeeRole:graph"
INTEGER, "scal:attendeeContact" INTEGER, "scal:attendeeContact:graph"
INTEGER, "scal:rsvp" INTEGER, "scal:rsvp:graph" INTEGER,
"scal:calendarUserType" INTEGER, "scal:calendarUserType:graph"
INTEGER);
--#
CREATE TABLE "scal:AttendeeRole" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:Attendee_scal:delegated-from" (ID INTEGER NOT NULL,
"scal:delegated-from" INTEGER NOT NULL, "scal:delegated-from:graph"
INTEGER);
--#
CREATE TABLE "scal:Attendee_scal:delegated-to" (ID INTEGER NOT NULL,
"scal:delegated-to" INTEGER NOT NULL, "scal:delegated-to:graph"
INTEGER);
--#
CREATE TABLE "scal:Attendee_scal:member" (ID INTEGER NOT NULL,
"scal:member" INTEGER NOT NULL, "scal:member:graph" INTEGER);
--#
CREATE TABLE "scal:Attendee_scal:sent-by" (ID INTEGER NOT NULL,
"scal:sent-by" INTEGER NOT NULL, "scal:sent-by:graph" INTEGER);
--#
CREATE TABLE "scal:Calendar" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:CalendarAlarm" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:alarmOffset" INTEGER, "scal:alarmOffset:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarAlarm_scal:alarmAttendee" (ID INTEGER NOT
NULL, "scal:alarmAttendee" INTEGER NOT NULL,
"scal:alarmAttendee:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarItem" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:textLocation" INTEGER, "scal:textLocation:graph" INTEGER,
"scal:resources" TEXT COLLATE NOCASE, "scal:resources:graph" INTEGER,
"scal:transparency" INTEGER, "scal:transparency:graph" INTEGER,
"scal:calendarItemAlarm" INTEGER, "scal:calendarItemAlarm:graph"
INTEGER, "scal:start" INTEGER, "scal:start:graph" INTEGER, "scal:end"
INTEGER, "scal:end:graph" INTEGER, "scal:isAllDay" INTEGER,
"scal:isAllDay:graph" INTEGER, "scal:priority" INTEGER,
"scal:priority:graph" INTEGER, "scal:rdate" INTEGER,
"scal:rdate:graph" INTEGER, "scal:exceptionRDate" INTEGER,
"scal:exceptionRDate:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarItem_scal:access" (ID INTEGER NOT NULL,
"scal:access" INTEGER NOT NULL, "scal:access:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarItem_scal:attachment" (ID INTEGER NOT NULL,
"scal:attachment" INTEGER NOT NULL, "scal:attachment:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarItem_scal:attendee" (ID INTEGER NOT NULL,
"scal:attendee" INTEGER NOT NULL, "scal:attendee:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarItem_scal:belongsToCalendar" (ID INTEGER
NOT NULL, "scal:belongsToCalendar" INTEGER NOT NULL,
"scal:belongsToCalendar:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarItem_scal:contact" (ID INTEGER NOT NULL,
"scal:contact" INTEGER NOT NULL, "scal:contact:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarItem_scal:rrule" (ID INTEGER NOT NULL,
"scal:rrule" INTEGER NOT NULL, "scal:rrule:graph" INTEGER);
--#
CREATE TABLE "scal:CalendarUserType" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:Event" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:eventStatus" INTEGER, "scal:eventStatus:graph" INTEGER);
--#
CREATE TABLE "scal:EventStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:Journal" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:journalStatus" INTEGER, "scal:journalStatus:graph" INTEGER);
--#
CREATE TABLE "scal:JournalStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:RSVPValues" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:RecurrenceRule" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:recurrencePattern" TEXT COLLATE NOCASE,
"scal:recurrencePattern:graph" INTEGER, "scal:recurrenceStartDate"
INTEGER, "scal:recurrenceStartDate:graph" INTEGER, "scal:exception"
INTEGER, "scal:exception:graph" INTEGER);
--#
CREATE TABLE "scal:TimePoint" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:dateTime" INTEGER, "scal:dateTime:graph" INTEGER,
"scal:dateTime:localDate" INTEGER, "scal:dateTime:localTime" INTEGER,
"scal:TimeZone" TEXT COLLATE NOCASE, "scal:TimeZone:graph" INTEGER);
--#
CREATE TABLE "scal:Todo" (ID INTEGER NOT NULL PRIMARY KEY,
"scal:todoStatus" INTEGER, "scal:todoStatus:graph" INTEGER, "scal:due"
INTEGER, "scal:due:graph" INTEGER, "scal:completed" INTEGER,
"scal:completed:graph" INTEGER, "scal:percentComplete" INTEGER,
"scal:percentComplete:graph" INTEGER);
--#
CREATE TABLE "scal:TodoStatus" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "scal:TransparencyValues" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "slo:GeoLocation" (ID INTEGER NOT NULL PRIMARY KEY,
"slo:latitude" REAL, "slo:latitude:graph" INTEGER, "slo:longitude"
REAL, "slo:longitude:graph" INTEGER, "slo:verticalAccuracy" REAL,
"slo:verticalAccuracy:graph" INTEGER, "slo:horizontalAccuracy" REAL,
"slo:horizontalAccuracy:graph" INTEGER, "slo:altitude" REAL,
"slo:altitude:graph" INTEGER, "slo:boundingLatitudeMin" REAL,
"slo:boundingLatitudeMin:graph" INTEGER, "slo:boundingLatitudeMax"
REAL, "slo:boundingLatitudeMax:graph" INTEGER,
"slo:boundingLongitudeMin" REAL, "slo:boundingLongitudeMin:graph"
INTEGER, "slo:boundingLongitudeMax" REAL,
"slo:boundingLongitudeMax:graph" INTEGER, "slo:radius" REAL,
"slo:radius:graph" INTEGER, "slo:timestamp" INTEGER,
"slo:timestamp:graph" INTEGER, "slo:timestamp:localDate" INTEGER,
"slo:timestamp:localTime" INTEGER, "slo:postalAddress" INTEGER,
"slo:postalAddress:graph" INTEGER);
--#
CREATE TABLE "slo:Landmark" (ID INTEGER NOT NULL PRIMARY KEY,
"slo:iconUrl" INTEGER, "slo:iconUrl:graph" INTEGER);
--#
CREATE TABLE "slo:LandmarkCategory" (ID INTEGER NOT NULL PRIMARY KEY,
"slo:isRemovable" INTEGER, "slo:isRemovable:graph" INTEGER,
"slo:categoryIconUrl" INTEGER, "slo:categoryIconUrl:graph" INTEGER);
--#
CREATE TABLE "slo:Landmark_slo:belongsToCategory" (ID INTEGER NOT
NULL, "slo:belongsToCategory" INTEGER NOT NULL,
"slo:belongsToCategory:graph" INTEGER);
--#
CREATE TABLE "slo:Landmark_slo:hasContact" (ID INTEGER NOT NULL,
"slo:hasContact" INTEGER NOT NULL, "slo:hasContact:graph" INTEGER);
--#
CREATE TABLE "slo:Route" (ID INTEGER NOT NULL PRIMARY KEY,
"slo:startTime" INTEGER, "slo:startTime:graph" INTEGER,
"slo:startTime:localDate" INTEGER, "slo:startTime:localTime" INTEGER,
"slo:endTime" INTEGER, "slo:endTime:graph" INTEGER,
"slo:endTime:localDate" INTEGER, "slo:endTime:localTime" INTEGER);
--#
CREATE TABLE "slo:Route_slo:routeDetails" (ID INTEGER NOT NULL,
"slo:routeDetails" TEXT NOT NULL, "slo:routeDetails:graph" INTEGER);
--#
CREATE TABLE "tracker:Namespace" (ID INTEGER NOT NULL PRIMARY KEY,
"tracker:prefix" TEXT COLLATE NOCASE, "tracker:prefix:graph"
INTEGER);
--#
CREATE TABLE "tracker:Ontology" (ID INTEGER NOT NULL PRIMARY KEY);
--#
CREATE TABLE "tracker:Volume" (ID INTEGER NOT NULL PRIMARY KEY,
"tracker:isMounted" INTEGER, "tracker:isMounted:graph" INTEGER,
"tracker:unmountDate" INTEGER, "tracker:unmountDate:graph" INTEGER,
"tracker:unmountDate:localDate" INTEGER,
"tracker:unmountDate:localTime" INTEGER, "tracker:mountPoint" INTEGER,
"tracker:mountPoint:graph" INTEGER, "tracker:isRemovable" INTEGER,
"tracker:isRemovable:graph" INTEGER, "tracker:isOptical" INTEGER,
"tracker:isOptical:graph" INTEGER);
--#
CREATE UNIQUE INDEX "mfo:FeedMessage_mfo:enclosureList_ID_ID" ON
"mfo:FeedMessage_mfo:enclosureList" (ID, "mfo:enclosureList");
--#
CREATE UNIQUE INDEX "mlo:GeoBoundingBox_mlo:bbNorthWest_ID_ID" ON
"mlo:GeoBoundingBox_mlo:bbNorthWest" (ID, "mlo:bbNorthWest");
--#
CREATE UNIQUE INDEX "mlo:GeoBoundingBox_mlo:bbSouthEast_ID_ID" ON
"mlo:GeoBoundingBox_mlo:bbSouthEast" (ID, "mlo:bbSouthEast");
--#
CREATE INDEX "mlo:GeoLocation_mlo:asBoundingBox_ID" ON
"mlo:GeoLocation_mlo:asBoundingBox" (ID);
--#
CREATE UNIQUE INDEX "mlo:GeoLocation_mlo:asBoundingBox_ID_ID" ON
"mlo:GeoLocation_mlo:asBoundingBox" ("mlo:asBoundingBox", ID);
--#
CREATE INDEX "mlo:GeoLocation_mlo:asGeoPoint_ID" ON
"mlo:GeoLocation_mlo:asGeoPoint" (ID);
--#
CREATE UNIQUE INDEX "mlo:GeoLocation_mlo:asGeoPoint_ID_ID" ON
"mlo:GeoLocation_mlo:asGeoPoint" ("mlo:asGeoPoint", ID);
--#
CREATE INDEX "mlo:GeoLocation_mlo:asPostalAddress_ID" ON
"mlo:GeoLocation_mlo:asPostalAddress" (ID);
--#
CREATE UNIQUE INDEX "mlo:GeoLocation_mlo:asPostalAddress_ID_ID" ON
"mlo:GeoLocation_mlo:asPostalAddress" ("mlo:asPostalAddress", ID);
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:address_ID_ID" ON
"mlo:GeoPoint_mlo:address" (ID, "mlo:address");
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:altitude_ID_ID" ON
"mlo:GeoPoint_mlo:altitude" (ID, "mlo:altitude");
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:city_ID_ID" ON
"mlo:GeoPoint_mlo:city" (ID, "mlo:city");
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:country_ID_ID" ON
"mlo:GeoPoint_mlo:country" (ID, "mlo:country");
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:latitude_ID_ID" ON
"mlo:GeoPoint_mlo:latitude" (ID, "mlo:latitude");
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:longitude_ID_ID" ON
"mlo:GeoPoint_mlo:longitude" (ID, "mlo:longitude");
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:state_ID_ID" ON
"mlo:GeoPoint_mlo:state" (ID, "mlo:state");
--#
CREATE UNIQUE INDEX "mlo:GeoPoint_mlo:timestamp_ID_ID" ON
"mlo:GeoPoint_mlo:timestamp" (ID, "mlo:timestamp");
--#
CREATE UNIQUE INDEX "mlo:GeoSphere_mlo:radius_ID_ID" ON
"mlo:GeoSphere_mlo:radius" (ID, "mlo:radius");
--#
CREATE UNIQUE INDEX "mlo:LandmarkCategory_mlo:isRemovable_ID_ID" ON
"mlo:LandmarkCategory_mlo:isRemovable" (ID, "mlo:isRemovable");
--#
CREATE UNIQUE INDEX "mlo:Landmark_mlo:belongsToCategory_ID_ID" ON
"mlo:Landmark_mlo:belongsToCategory" (ID, "mlo:belongsToCategory");
--#
CREATE UNIQUE INDEX "mlo:Landmark_mlo:poiLocation_ID_ID" ON
"mlo:Landmark_mlo:poiLocation" (ID, "mlo:poiLocation");
--#
CREATE UNIQUE INDEX "mlo:LocationBoundingBox_mlo:boxEastLimit_ID_ID"
ON "mlo:LocationBoundingBox_mlo:boxEastLimit" (ID,
"mlo:boxEastLimit");
--#
CREATE UNIQUE INDEX "mlo:LocationBoundingBox_mlo:boxNorthLimit_ID_ID"
ON "mlo:LocationBoundingBox_mlo:boxNorthLimit" (ID,
"mlo:boxNorthLimit");
--#
CREATE UNIQUE INDEX
"mlo:LocationBoundingBox_mlo:boxSouthWestCorner_ID_ID" ON
"mlo:LocationBoundingBox_mlo:boxSouthWestCorner" (ID,
"mlo:boxSouthWestCorner");
--#
CREATE UNIQUE INDEX
"mlo:LocationBoundingBox_mlo:boxVerticalLimit_ID_ID" ON
"mlo:LocationBoundingBox_mlo:boxVerticalLimit" (ID,
"mlo:boxVerticalLimit");
--#
CREATE UNIQUE INDEX "mlo:Route_mlo:endTime_ID_ID" ON
"mlo:Route_mlo:endTime" (ID, "mlo:endTime");
--#
CREATE UNIQUE INDEX "mlo:Route_mlo:routeDetails_ID_ID" ON
"mlo:Route_mlo:routeDetails" (ID, "mlo:routeDetails");
--#
CREATE UNIQUE INDEX "mlo:Route_mlo:startTime_ID_ID" ON
"mlo:Route_mlo:startTime" (ID, "mlo:startTime");
--#
CREATE UNIQUE INDEX "mto:Transfer_mto:transferList_ID_ID" ON
"mto:Transfer_mto:transferList" (ID, "mto:transferList");
--#
CREATE UNIQUE INDEX "mto:Transfer_mto:transferPrivacyLevel_ID_ID" ON
"mto:Transfer_mto:transferPrivacyLevel" (ID,
"mto:transferPrivacyLevel");
--#
CREATE UNIQUE INDEX "mto:UploadTransfer_mto:transferCategory_ID_ID" ON
"mto:UploadTransfer_mto:transferCategory" (ID,
"mto:transferCategory");
--#
CREATE UNIQUE INDEX "nao:Tag_tracker:isDefaultTag_ID_ID" ON
"nao:Tag_tracker:isDefaultTag" (ID, "tracker:isDefaultTag");
--#
CREATE UNIQUE INDEX "nao:Tag_tracker:tagRelatedTo_ID_ID" ON
"nao:Tag_tracker:tagRelatedTo" (ID, "tracker:tagRelatedTo");
--#
CREATE UNIQUE INDEX "ncal:Alarm_ncal:action_ID_ID" ON
"ncal:Alarm_ncal:action" (ID, "ncal:action");
--#
CREATE UNIQUE INDEX "ncal:BydayRulePart_ncal:bydayModifier_ID_ID" ON
"ncal:BydayRulePart_ncal:bydayModifier" (ID, "ncal:bydayModifier");
--#
CREATE UNIQUE INDEX "ncal:BydayRulePart_ncal:bydayWeekday_ID_ID" ON
"ncal:BydayRulePart_ncal:bydayWeekday" (ID, "ncal:bydayWeekday");
--#
CREATE UNIQUE INDEX "ncal:Calendar_ncal:component_ID_ID" ON
"ncal:Calendar_ncal:component" (ID, "ncal:component");
--#
CREATE UNIQUE INDEX "ncal:Freebusy_ncal:freebusy_ID_ID" ON
"ncal:Freebusy_ncal:freebusy" (ID, "ncal:freebusy");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:byday_ID_ID" ON
"ncal:RecurrenceRule_ncal:byday" (ID, "ncal:byday");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:byhour_ID_ID" ON
"ncal:RecurrenceRule_ncal:byhour" (ID, "ncal:byhour");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:byminute_ID_ID" ON
"ncal:RecurrenceRule_ncal:byminute" (ID, "ncal:byminute");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:bymonth_ID_ID" ON
"ncal:RecurrenceRule_ncal:bymonth" (ID, "ncal:bymonth");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:bymonthday_ID_ID" ON
"ncal:RecurrenceRule_ncal:bymonthday" (ID, "ncal:bymonthday");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:bysecond_ID_ID" ON
"ncal:RecurrenceRule_ncal:bysecond" (ID, "ncal:bysecond");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:bysetpos_ID_ID" ON
"ncal:RecurrenceRule_ncal:bysetpos" (ID, "ncal:bysetpos");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:byweekno_ID_ID" ON
"ncal:RecurrenceRule_ncal:byweekno" (ID, "ncal:byweekno");
--#
CREATE UNIQUE INDEX "ncal:RecurrenceRule_ncal:byyearday_ID_ID" ON
"ncal:RecurrenceRule_ncal:byyearday" (ID, "ncal:byyearday");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:attach_ID_ID" ON
"ncal:UnionParentClass_ncal:attach" (ID, "ncal:attach");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:attendee_ID_ID" ON
"ncal:UnionParentClass_ncal:attendee" (ID, "ncal:attendee");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:categories_ID_ID" ON
"ncal:UnionParentClass_ncal:categories" (ID, "ncal:categories");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:exdate_ID_ID" ON
"ncal:UnionParentClass_ncal:exdate" (ID, "ncal:exdate");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:exrule_ID_ID" ON
"ncal:UnionParentClass_ncal:exrule" (ID, "ncal:exrule");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:hasAlarm_ID_ID" ON
"ncal:UnionParentClass_ncal:hasAlarm" (ID, "ncal:hasAlarm");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:ncalRelation_ID_ID" ON
"ncal:UnionParentClass_ncal:ncalRelation" (ID, "ncal:ncalRelation");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:rdate_ID_ID" ON
"ncal:UnionParentClass_ncal:rdate" (ID, "ncal:rdate");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:relatedToChild_ID_ID"
ON "ncal:UnionParentClass_ncal:relatedToChild" (ID,
"ncal:relatedToChild");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:relatedToParent_ID_ID"
ON "ncal:UnionParentClass_ncal:relatedToParent" (ID,
"ncal:relatedToParent");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:resources_ID_ID" ON
"ncal:UnionParentClass_ncal:resources" (ID, "ncal:resources");
--#
CREATE UNIQUE INDEX "ncal:UnionParentClass_ncal:rrule_ID_ID" ON
"ncal:UnionParentClass_ncal:rrule" (ID, "ncal:rrule");
--#
CREATE UNIQUE INDEX "nco:Affiliation_nco:title_ID_ID" ON
"nco:Affiliation_nco:title" (ID, "nco:title");
--#
CREATE UNIQUE INDEX "nco:ContactList_nco:containsContact_ID_ID" ON
"nco:ContactList_nco:containsContact" (ID, "nco:containsContact");
--#
CREATE UNIQUE INDEX "nco:Contact_ncal:anniversary_ID_ID" ON
"nco:Contact_ncal:anniversary" (ID, "ncal:anniversary");
--#
CREATE UNIQUE INDEX "nco:Contact_ncal:birthday_ID_ID" ON
"nco:Contact_ncal:birthday" (ID, "ncal:birthday");
--#
CREATE UNIQUE INDEX "nco:Contact_nco:belongsToGroup_ID_ID" ON
"nco:Contact_nco:belongsToGroup" (ID, "nco:belongsToGroup");
--#
CREATE UNIQUE INDEX "nco:Contact_nco:note_ID_ID" ON
"nco:Contact_nco:note" (ID, "nco:note");
--#
CREATE UNIQUE INDEX "nco:Contact_scal:anniversary_ID_ID" ON
"nco:Contact_scal:anniversary" (ID, "scal:anniversary");
--#
CREATE UNIQUE INDEX "nco:Contact_scal:birthday_ID_ID" ON
"nco:Contact_scal:birthday" (ID, "scal:birthday");
--#
CREATE UNIQUE INDEX "nco:IMAccount_nco:hasIMContact_ID_ID" ON
"nco:IMAccount_nco:hasIMContact" (ID, "nco:hasIMContact");
--#
CREATE UNIQUE INDEX "nco:IMAddress_nco:imCapability_ID_ID" ON
"nco:IMAddress_nco:imCapability" (ID, "nco:imCapability");
--#
CREATE UNIQUE INDEX "nco:PersonContact_nco:hasAffiliation_ID_ID" ON
"nco:PersonContact_nco:hasAffiliation" (ID, "nco:hasAffiliation");
--#
CREATE INDEX "nco:PersonContact_nco:nameFamily" ON "nco:PersonContact"
("nco:nameFamily");
--#
CREATE INDEX "nco:PhoneNumber_nco:phoneNumber" ON "nco:PhoneNumber"
("nco:phoneNumber");
--#
CREATE UNIQUE INDEX "nco:Role_nco:blogUrl_ID_ID" ON
"nco:Role_nco:blogUrl" (ID, "nco:blogUrl");
--#
CREATE UNIQUE INDEX "nco:Role_nco:foafUrl_ID_ID" ON
"nco:Role_nco:foafUrl" (ID, "nco:foafUrl");
--#
CREATE UNIQUE INDEX "nco:Role_nco:hasContactMedium_ID_ID" ON
"nco:Role_nco:hasContactMedium" (ID, "nco:hasContactMedium");
--#
CREATE INDEX "nco:Role_nco:hasEmailAddress_ID" ON
"nco:Role_nco:hasEmailAddress" (ID);
--#
CREATE UNIQUE INDEX "nco:Role_nco:hasEmailAddress_ID_ID" ON
"nco:Role_nco:hasEmailAddress" ("nco:hasEmailAddress", ID);
--#
CREATE UNIQUE INDEX "nco:Role_nco:hasIMAddress_ID_ID" ON
"nco:Role_nco:hasIMAddress" (ID, "nco:hasIMAddress");
--#
CREATE UNIQUE INDEX "nco:Role_nco:hasPhoneNumber_ID_ID" ON
"nco:Role_nco:hasPhoneNumber" (ID, "nco:hasPhoneNumber");
--#
CREATE INDEX "nco:Role_nco:hasPostalAddress_ID" ON
"nco:Role_nco:hasPostalAddress" (ID);
--#
CREATE UNIQUE INDEX "nco:Role_nco:hasPostalAddress_ID_ID" ON
"nco:Role_nco:hasPostalAddress" ("nco:hasPostalAddress", ID);
--#
CREATE UNIQUE INDEX "nco:Role_nco:url_ID_ID" ON "nco:Role_nco:url"
(ID, "nco:url");
--#
CREATE UNIQUE INDEX "nco:Role_nco:websiteUrl_ID_ID" ON
"nco:Role_nco:websiteUrl" (ID, "nco:websiteUrl");
--#
CREATE UNIQUE INDEX
"nfo:BookmarkFolder_nfo:containsBookmarkFolder_ID_ID" ON
"nfo:BookmarkFolder_nfo:containsBookmarkFolder" (ID,
"nfo:containsBookmarkFolder");
--#
CREATE UNIQUE INDEX "nfo:BookmarkFolder_nfo:containsBookmark_ID_ID" ON
"nfo:BookmarkFolder_nfo:containsBookmark" (ID,
"nfo:containsBookmark");
--#
CREATE INDEX "nfo:FileDataObject_nfo:fileLastModified" ON
"nfo:FileDataObject" ("nfo:fileLastModified");
--#
CREATE UNIQUE INDEX "nfo:Image_nfo:depicts_ID_ID" ON
"nfo:Image_nfo:depicts" (ID, "nfo:depicts");
--#
CREATE UNIQUE INDEX "nfo:Image_nfo:hasRegionOfInterest_ID_ID" ON
"nfo:Image_nfo:hasRegionOfInterest" (ID, "nfo:hasRegionOfInterest");
--#
CREATE UNIQUE INDEX "nfo:MediaList_nfo:hasMediaFileListEntry_ID_ID" ON
"nfo:MediaList_nfo:hasMediaFileListEntry" (ID,
"nfo:hasMediaFileListEntry");
--#
CREATE UNIQUE INDEX "nfo:MediaList_nfo:mediaListEntry_ID_ID" ON
"nfo:MediaList_nfo:mediaListEntry" (ID, "nfo:mediaListEntry");
--#
CREATE UNIQUE INDEX "nfo:Media_mtp:hidden_ID_ID" ON
"nfo:Media_mtp:hidden" (ID, "mtp:hidden");
--#
CREATE UNIQUE INDEX "nfo:Media_nmm:alternativeMedia_ID_ID" ON
"nfo:Media_nmm:alternativeMedia" (ID, "nmm:alternativeMedia");
--#
CREATE INDEX "nfo:Visual_nie:contentCreated" ON "nfo:Visual"
("nie:contentCreated");
--#
CREATE UNIQUE INDEX "nid3:ID3Audio_nid3:leadArtist_ID_ID" ON
"nid3:ID3Audio_nid3:leadArtist" (ID, "nid3:leadArtist");
--#
CREATE UNIQUE INDEX "nie:DataObject_nie:dataSource_ID_ID" ON
"nie:DataObject_nie:dataSource" (ID, "nie:dataSource");
--#
CREATE UNIQUE INDEX "nie:DataObject_nie:isPartOf_ID_ID" ON
"nie:DataObject_nie:isPartOf" (ID, "nie:isPartOf");
--#
CREATE INDEX "nie:DataObject_nie:url" ON "nie:DataObject" ("nie:url");
--#
CREATE INDEX "nie:InformationElement_mlo:location_ID" ON
"nie:InformationElement_mlo:location" (ID);
--#
CREATE UNIQUE INDEX "nie:InformationElement_mlo:location_ID_ID" ON
"nie:InformationElement_mlo:location" ("mlo:location", ID);
--#
CREATE UNIQUE INDEX "nie:InformationElement_nao:hasProperty_ID_ID" ON
"nie:InformationElement_nao:hasProperty" (ID, "nao:hasProperty");
--#
CREATE UNIQUE INDEX "nie:InformationElement_nco:contributor_ID_ID" ON
"nie:InformationElement_nco:contributor" (ID, "nco:contributor");
--#
CREATE UNIQUE INDEX "nie:InformationElement_nco:creator_ID_ID" ON
"nie:InformationElement_nco:creator" (ID, "nco:creator");
--#
CREATE UNIQUE INDEX "nie:InformationElement_nie:hasLogicalPart_ID_ID"
ON "nie:InformationElement_nie:hasLogicalPart" (ID,
"nie:hasLogicalPart");
--#
CREATE UNIQUE INDEX "nie:InformationElement_nie:hasPart_ID_ID" ON
"nie:InformationElement_nie:hasPart" (ID, "nie:hasPart");
--#
CREATE UNIQUE INDEX
"nie:InformationElement_nie:informationElementDate_ID_ID" ON
"nie:InformationElement_nie:informationElementDate" (ID,
"nie:informationElementDate");
--#
CREATE UNIQUE INDEX "nie:InformationElement_nie:isLogicalPartOf_ID_ID"
ON "nie:InformationElement_nie:isLogicalPartOf" (ID,
"nie:isLogicalPartOf");
--#
CREATE UNIQUE INDEX "nie:InformationElement_nie:keyword_ID_ID" ON
"nie:InformationElement_nie:keyword" (ID, "nie:keyword");
--#
CREATE UNIQUE INDEX "nie:InformationElement_nie:relatedTo_ID_ID" ON
"nie:InformationElement_nie:relatedTo" (ID, "nie:relatedTo");
--#
CREATE INDEX "nie:InformationElement_slo:location" ON
"nie:InformationElement" ("slo:location");
--#
CREATE INDEX "nmm:Artist_nmm:artistName" ON "nmm:Artist" ("nmm:artistName");
--#
CREATE INDEX "nmm:MusicAlbum_nie:title" ON "nmm:MusicAlbum" ("nie:title");
--#
CREATE UNIQUE INDEX "nmm:MusicAlbum_nmm:albumArtist_ID_ID" ON
"nmm:MusicAlbum_nmm:albumArtist" (ID, "nmm:albumArtist");
--#
CREATE INDEX "nmm:MusicPiece_nie:title" ON "nmm:MusicPiece" ("nie:title");
--#
CREATE UNIQUE INDEX "nmm:MusicPiece_nmm:lyrics_ID_ID" ON
"nmm:MusicPiece_nmm:lyrics" (ID, "nmm:lyrics");
--#
CREATE INDEX "nmm:MusicPiece_nmm:musicAlbum" ON "nmm:MusicPiece"
("nmm:musicAlbum");
--#
CREATE INDEX "nmm:MusicPiece_nmm:performer" ON "nmm:MusicPiece"
("nmm:performer");
--#
CREATE UNIQUE INDEX "nmm:RadioStation_nmm:carrier_ID_ID" ON
"nmm:RadioStation_nmm:carrier" (ID, "nmm:carrier");
--#
CREATE UNIQUE INDEX "nmm:Video_mtp:scantype_ID_ID" ON
"nmm:Video_mtp:scantype" (ID, "mtp:scantype");
--#
CREATE UNIQUE INDEX "nmm:Video_nmm:director_ID_ID" ON
"nmm:Video_nmm:director" (ID, "nmm:director");
--#
CREATE UNIQUE INDEX "nmm:Video_nmm:leadActor_ID_ID" ON
"nmm:Video_nmm:leadActor" (ID, "nmm:leadActor");
--#
CREATE UNIQUE INDEX "nmm:Video_nmm:subtitle_ID_ID" ON
"nmm:Video_nmm:subtitle" (ID, "nmm:subtitle");
--#
CREATE INDEX "nmo:Call_nmo:sentDate" ON "nmo:Call" ("nmo:sentDate");
--#
CREATE INDEX "nmo:CommunicationChannel_nmo:hasParticipant_ID" ON
"nmo:CommunicationChannel_nmo:hasParticipant" (ID);
--#
CREATE UNIQUE INDEX
"nmo:CommunicationChannel_nmo:hasParticipant_ID_ID" ON
"nmo:CommunicationChannel_nmo:hasParticipant" ("nmo:hasParticipant",
ID);
--#
CREATE INDEX "nmo:CommunicationChannel_nmo:lastMessageDate" ON
"nmo:CommunicationChannel" ("nmo:lastMessageDate");
--#
CREATE UNIQUE INDEX "nmo:Email_nmo:contentMimeType_ID_ID" ON
"nmo:Email_nmo:contentMimeType" (ID, "nmo:contentMimeType");
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:bcc_ID_ID" ON
"nmo:Message_nmo:bcc" (ID, "nmo:bcc");
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:cc_ID_ID" ON "nmo:Message_nmo:cc"
(ID, "nmo:cc");
--#
CREATE INDEX "nmo:Message_nmo:communicationChannel" ON "nmo:Message"
("nmo:communicationChannel", "nmo:receivedDate");
--#
CREATE INDEX "nmo:Message_nmo:conversation" ON "nmo:Message"
("nmo:conversation");
--#
CREATE INDEX "nmo:Message_nmo:from" ON "nmo:Message" ("nmo:from");
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:hasAttachment_ID_ID" ON
"nmo:Message_nmo:hasAttachment" (ID, "nmo:hasAttachment");
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:inReplyTo_ID_ID" ON
"nmo:Message_nmo:inReplyTo" (ID, "nmo:inReplyTo");
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:messageHeader_ID_ID" ON
"nmo:Message_nmo:messageHeader" (ID, "nmo:messageHeader");
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:recipient_ID_ID" ON
"nmo:Message_nmo:recipient" (ID, "nmo:recipient");
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:references_ID_ID" ON
"nmo:Message_nmo:references" (ID, "nmo:references");
--#
CREATE INDEX "nmo:Message_nmo:sender" ON "nmo:Message" ("nmo:sender");
--#
CREATE INDEX "nmo:Message_nmo:sentDate" ON "nmo:Message" ("nmo:sentDate");
--#
CREATE INDEX "nmo:Message_nmo:to_ID" ON "nmo:Message_nmo:to" (ID);
--#
CREATE UNIQUE INDEX "nmo:Message_nmo:to_ID_ID" ON "nmo:Message_nmo:to"
("nmo:to", ID);
--#
CREATE UNIQUE INDEX "nmo:MimePart_nmo:mimeHeader_ID_ID" ON
"nmo:MimePart_nmo:mimeHeader" (ID, "nmo:mimeHeader");
--#
CREATE UNIQUE INDEX "nmo:Multipart_nmo:partBoundary_ID_ID" ON
"nmo:Multipart_nmo:partBoundary" (ID, "nmo:partBoundary");
--#
CREATE UNIQUE INDEX
"nmo:PhoneMessageFolder_nmo:containsPhoneMessageFolder_ID_ID" ON
"nmo:PhoneMessageFolder_nmo:containsPhoneMessageFolder" (ID,
"nmo:containsPhoneMessageFolder");
--#
CREATE UNIQUE INDEX
"nmo:PhoneMessageFolder_nmo:containsPhoneMessage_ID_ID" ON
"nmo:PhoneMessageFolder_nmo:containsPhoneMessage" (ID,
"nmo:containsPhoneMessage");
--#
CREATE UNIQUE INDEX "nmo:PhoneMessage_nmo:toVCard_ID_ID" ON
"nmo:PhoneMessage_nmo:toVCard" (ID, "nmo:toVCard");
--#
CREATE UNIQUE INDEX "rdf:Property_rdfs:subPropertyOf_ID_ID" ON
"rdf:Property_rdfs:subPropertyOf" (ID, "rdfs:subPropertyOf");
--#
CREATE UNIQUE INDEX "rdfs:Class_rdfs:subClassOf_ID_ID" ON
"rdfs:Class_rdfs:subClassOf" (ID, "rdfs:subClassOf");
--#
CREATE UNIQUE INDEX "rdfs:Class_tracker:domainIndex_ID_ID" ON
"rdfs:Class_tracker:domainIndex" (ID, "tracker:domainIndex");
--#
CREATE UNIQUE INDEX "rdfs:Resource_dc:contributor_ID_ID" ON
"rdfs:Resource_dc:contributor" (ID, "dc:contributor");
--#
CREATE UNIQUE INDEX "rdfs:Resource_dc:date_ID_ID" ON
"rdfs:Resource_dc:date" (ID, "dc:date");
--#
CREATE UNIQUE INDEX "rdfs:Resource_dc:relation_ID_ID" ON
"rdfs:Resource_dc:relation" (ID, "dc:relation");
--#
CREATE UNIQUE INDEX "rdfs:Resource_dc:source_ID_ID" ON
"rdfs:Resource_dc:source" (ID, "dc:source");
--#
CREATE UNIQUE INDEX "rdfs:Resource_nao:deprecated_ID_ID" ON
"rdfs:Resource_nao:deprecated" (ID, "nao:deprecated");
--#
CREATE INDEX "rdfs:Resource_nao:hasTag_ID" ON "rdfs:Resource_nao:hasTag" (ID);
--#
CREATE UNIQUE INDEX "rdfs:Resource_nao:hasTag_ID_ID" ON
"rdfs:Resource_nao:hasTag" ("nao:hasTag", ID);
--#
CREATE UNIQUE INDEX "rdfs:Resource_nao:isRelated_ID_ID" ON
"rdfs:Resource_nao:isRelated" (ID, "nao:isRelated");
--#
CREATE UNIQUE INDEX "rdfs:Resource_rdf:type_ID_ID" ON
"rdfs:Resource_rdf:type" (ID, "rdf:type");
--#
CREATE INDEX "rdfs:Resource_tracker:added" ON "rdfs:Resource" ("tracker:added");
--#
CREATE UNIQUE INDEX "scal:Attendee_scal:delegated-from_ID_ID" ON
"scal:Attendee_scal:delegated-from" (ID, "scal:delegated-from");
--#
CREATE UNIQUE INDEX "scal:Attendee_scal:delegated-to_ID_ID" ON
"scal:Attendee_scal:delegated-to" (ID, "scal:delegated-to");
--#
CREATE UNIQUE INDEX "scal:Attendee_scal:member_ID_ID" ON
"scal:Attendee_scal:member" (ID, "scal:member");
--#
CREATE UNIQUE INDEX "scal:Attendee_scal:sent-by_ID_ID" ON
"scal:Attendee_scal:sent-by" (ID, "scal:sent-by");
--#
CREATE UNIQUE INDEX "scal:CalendarAlarm_scal:alarmAttendee_ID_ID" ON
"scal:CalendarAlarm_scal:alarmAttendee" (ID, "scal:alarmAttendee");
--#
CREATE UNIQUE INDEX "scal:CalendarItem_scal:access_ID_ID" ON
"scal:CalendarItem_scal:access" (ID, "scal:access");
--#
CREATE UNIQUE INDEX "scal:CalendarItem_scal:attachment_ID_ID" ON
"scal:CalendarItem_scal:attachment" (ID, "scal:attachment");
--#
CREATE UNIQUE INDEX "scal:CalendarItem_scal:attendee_ID_ID" ON
"scal:CalendarItem_scal:attendee" (ID, "scal:attendee");
--#
CREATE UNIQUE INDEX "scal:CalendarItem_scal:belongsToCalendar_ID_ID"
ON "scal:CalendarItem_scal:belongsToCalendar" (ID,
"scal:belongsToCalendar");
--#
CREATE UNIQUE INDEX "scal:CalendarItem_scal:contact_ID_ID" ON
"scal:CalendarItem_scal:contact" (ID, "scal:contact");
--#
CREATE UNIQUE INDEX "scal:CalendarItem_scal:rrule_ID_ID" ON
"scal:CalendarItem_scal:rrule" (ID, "scal:rrule");
--#
CREATE INDEX "slo:GeoLocation_slo:postalAddress" ON "slo:GeoLocation"
("slo:postalAddress");
--#
CREATE UNIQUE INDEX "slo:Landmark_slo:belongsToCategory_ID_ID" ON
"slo:Landmark_slo:belongsToCategory" (ID, "slo:belongsToCategory");
--#
CREATE UNIQUE INDEX "slo:Landmark_slo:hasContact_ID_ID" ON
"slo:Landmark_slo:hasContact" (ID, "slo:hasContact");
--#
CREATE UNIQUE INDEX "slo:Route_slo:routeDetails_ID_ID" ON
"slo:Route_slo:routeDetails" (ID, "slo:routeDetails");
--#
EXPLAIN SELECT "1_u", (SELECT "nco:fullname" FROM "nco:Contact" WHERE
ID = "1_u") COLLATE NOCASE, (SELECT "nco:nameFamily" FROM
"nco:PersonContact" WHERE ID = "1_u") COLLATE NOCASE, (SELECT
"nco:nameGiven" FROM "nco:PersonContact" WHERE ID = "1_u")
COLLATE NOCASE, (SELECT "nco:nameAdditional" FROM
"nco:PersonContact" WHERE ID = "1_u") COLLATE NOCASE, (SELECT
"nco:nameHonorificPrefix" FROM "nco:PersonContact" WHERE ID =
"1_u") COLLATE NOCASE, (SELECT "nco:nameHonorificSuffix" FROM
"nco:PersonContact" WHERE ID = "1_u") COLLATE NOCASE, (SELECT
"nco:nickname" FROM "nco:Contact" WHERE ID = "1_u") COLLATE
NOCASE, strftime("%s",(SELECT "nco:birthDate" FROM
"nco:Contact" WHERE ID = "1_u")), (SELECT "nie:url" FROM
"nie:DataObject" WHERE ID = (SELECT "nco:photo" FROM
"nco:Contact" WHERE ID = "1_u")) COLLATE NOCASE, (SELECT
GROUP_CONCAT("2_u"||? COLLATE NOCASE||COALESCE((SELECT
"nco:imProtocol" FROM "nco:IMAddress" WHERE ID = "3_u") COLLATE
NOCASE, ? COLLATE NOCASE)||? COLLATE NOCASE||COALESCE((SELECT
"nco:imID" FROM "nco:IMAddress" WHERE ID = "3_u") COLLATE
NOCASE, ? COLLATE NOCASE)||? COLLATE NOCASE||COALESCE((SELECT
"nco:imNickname" FROM "nco:IMAddress" WHERE ID = "3_u") COLLATE
NOCASE, ? COLLATE NOCASE), '\n') FROM (SELECT
"nco:PersonContact_nco:hasAffiliation2"."nco:hasAffiliation" AS
"2_u", "nco:Role_nco:hasIMAddress3"."nco:hasIMAddress" AS
"3_u" FROM "nco:PersonContact_nco:hasAffiliation" AS
"nco:PersonContact_nco:hasAffiliation2",
"nco:Role_nco:hasIMAddress" AS "nco:Role_nco:hasIMAddress3" WHERE
"1_u" = "nco:PersonContact_nco:hasAffiliation2"."ID" AND
"nco:PersonContact_nco:hasAffiliation2"."nco:hasAffiliation" =
"nco:Role_nco:hasIMAddress3"."ID")), (SELECT
GROUP_CONCAT("2_u"||? COLLATE NOCASE||(SELECT "nco:phoneNumber"
FROM "nco:PhoneNumber" WHERE ID = "4_u") COLLATE NOCASE, '\n')
FROM (SELECT "nco:PersonContact_nco:hasAffiliation4"."nco:hasAffiliation"
AS "2_u", "nco:Role_nco:hasPhoneNumber5"."nco:hasPhoneNumber" AS
"4_u" FROM "nco:PersonContact_nco:hasAffiliation" AS
"nco:PersonContact_nco:hasAffiliation4",
"nco:Role_nco:hasPhoneNumber" AS "nco:Role_nco:hasPhoneNumber5"
WHERE "1_u" = "nco:PersonContact_nco:hasAffiliation4"."ID" AND
"nco:PersonContact_nco:hasAffiliation4"."nco:hasAffiliation" =
"nco:Role_nco:hasPhoneNumber5"."ID")), (SELECT
GROUP_CONCAT("2_u"||? COLLATE NOCASE||(SELECT "nco:emailAddress"
FROM "nco:EmailAddress" WHERE ID = "5_u") COLLATE NOCASE, ',')
FROM (SELECT "nco:PersonContact_nco:hasAffiliation6"."nco:hasAffiliation"
AS "2_u", "nco:Role_nco:hasEmailAddress7"."nco:hasEmailAddress"
AS "5_u" FROM "nco:PersonContact_nco:hasAffiliation" AS
"nco:PersonContact_nco:hasAffiliation6",
"nco:Role_nco:hasEmailAddress" AS "nco:Role_nco:hasEmailAddress7"
WHERE "1_u" = "nco:PersonContact_nco:hasAffiliation6"."ID" AND
"nco:PersonContact_nco:hasAffiliation6"."nco:hasAffiliation" =
"nco:Role_nco:hasEmailAddress7"."ID")), (SELECT
GROUP_CONCAT("2_u"||? COLLATE NOCASE||COALESCE((SELECT
GROUP_CONCAT((SELECT Uri FROM Resource WHERE ID =
"nco:blogUrl"),',') FROM "nco:Role_nco:blogUrl" WHERE ID =
"2_u"), ? COLLATE NOCASE)||? COLLATE NOCASE||COALESCE((SELECT
GROUP_CONCAT((SELECT Uri FROM Resource WHERE ID =
"nco:websiteUrl"),',') FROM "nco:Role_nco:websiteUrl" WHERE ID =
"2_u"), ? COLLATE NOCASE)||? COLLATE NOCASE||COALESCE((SELECT
GROUP_CONCAT((SELECT Uri FROM Resource WHERE ID = "nco:url"),',')
FROM "nco:Role_nco:url" WHERE ID = "2_u"), ? COLLATE NOCASE),
'\n') FROM (SELECT
"nco:PersonContact_nco:hasAffiliation8"."nco:hasAffiliation" AS
"2_u" FROM "nco:PersonContact_nco:hasAffiliation" AS
"nco:PersonContact_nco:hasAffiliation8" WHERE "1_u" =
"nco:PersonContact_nco:hasAffiliation8"."ID")), (SELECT
GROUP_CONCAT("6_u", ',') FROM (SELECT
"rdfs:Resource_nao:hasTag9"."nao:hasTag" AS "6_u" FROM
"rdfs:Resource_nao:hasTag" AS "rdfs:Resource_nao:hasTag9" WHERE
"1_u" = "rdfs:Resource_nao:hasTag9"."ID")), (SELECT Uri FROM
Resource WHERE ID = "1_u"), (SELECT GROUP_CONCAT("2_u"||? COLLATE
NOCASE||COALESCE((SELECT "nco:role" FROM "nco:Affiliation" WHERE
ID = "2_u") COLLATE NOCASE, ? COLLATE NOCASE)||? COLLATE
NOCASE||COALESCE((SELECT "nco:department" FROM "nco:Affiliation"
WHERE ID = "2_u") COLLATE NOCASE, ? COLLATE NOCASE)||? COLLATE
NOCASE||COALESCE((SELECT GROUP_CONCAT("nco:title",',') FROM
"nco:Affiliation_nco:title" WHERE ID = "2_u"), ? COLLATE NOCASE),
'\n') FROM (SELECT
"nco:PersonContact_nco:hasAffiliation10"."nco:hasAffiliation" AS
"2_u" FROM "nco:PersonContact_nco:hasAffiliation" AS
"nco:PersonContact_nco:hasAffiliation10" WHERE "1_u" =
"nco:PersonContact_nco:hasAffiliation10"."ID")), (SELECT
GROUP_CONCAT("nco:note",',') FROM "nco:Contact_nco:note" WHERE ID
= "1_u"), (SELECT "nco:gender" FROM "nco:PersonContact" WHERE ID
= "1_u"), (SELECT GROUP_CONCAT("2_u"||? COLLATE
NOCASE||COALESCE((SELECT "nco:pobox" FROM "nco:PostalAddress"
WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE NOCASE)||? COLLATE
NOCASE||COALESCE((SELECT "nco:district" FROM "nco:PostalAddress"
WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE NOCASE)||? COLLATE
NOCASE||COALESCE((SELECT "nco:county" FROM "nco:PostalAddress"
WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE NOCASE)||? COLLATE
NOCASE||COALESCE((SELECT "nco:locality" FROM "nco:PostalAddress"
WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE NOCASE)||? COLLATE
NOCASE||COALESCE((SELECT "nco:postalcode" FROM
"nco:PostalAddress" WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE
NOCASE)||? COLLATE NOCASE||COALESCE((SELECT "nco:streetAddress"
FROM "nco:PostalAddress" WHERE ID = "7_u") COLLATE NOCASE, ?
COLLATE NOCASE)||? COLLATE NOCASE||COALESCE((SELECT Uri FROM
Resource WHERE ID = (SELECT "nco:addressLocation" FROM
"nco:PostalAddress" WHERE ID = "7_u")), ? COLLATE NOCASE)||?
COLLATE NOCASE||COALESCE((SELECT "nco:extendedAddress" FROM
"nco:PostalAddress" WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE
NOCASE)||? COLLATE NOCASE||COALESCE((SELECT "nco:country" FROM
"nco:PostalAddress" WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE
NOCASE)||? COLLATE NOCASE||COALESCE((SELECT "nco:region" FROM
"nco:PostalAddress" WHERE ID = "7_u") COLLATE NOCASE, ? COLLATE
NOCASE), '\n') FROM (SELECT
"nco:PersonContact_nco:hasAffiliation11"."nco:hasAffiliation" AS
"2_u", "nco:Role_nco:hasPostalAddress12"."nco:hasPostalAddress"
AS "7_u" FROM "nco:PersonContact_nco:hasAffiliation" AS
"nco:PersonContact_nco:hasAffiliation11",
"nco:Role_nco:hasPostalAddress" AS
"nco:Role_nco:hasPostalAddress12" WHERE "1_u" =
"nco:PersonContact_nco:hasAffiliation11"."ID" AND
"nco:PersonContact_nco:hasAffiliation11"."nco:hasAffiliation" =
"nco:Role_nco:hasPostalAddress12"."ID")), (SELECT
GROUP_CONCAT("10_u" COLLATE NOCASE, ',') FROM (SELECT
"nie:InformationElement_nao:hasProperty13"."nao:hasProperty" AS
"8_u", "nao:Property14"."nao:propertyName" AS "9_u",
"nao:Property14"."nao:propertyValue" AS "10_u" FROM
"nie:InformationElement_nao:hasProperty" AS
"nie:InformationElement_nao:hasProperty13", "nao:Property" AS
"nao:Property14" WHERE "1_u" =
"nie:InformationElement_nao:hasProperty13"."ID" AND
"nie:InformationElement_nao:hasProperty13"."nao:hasProperty" =
"nao:Property14"."ID" AND "9_u" IS NOT NULL AND "10_u" IS NOT
NULL AND ("9_u" COLLATE NOCASE = ? COLLATE NOCASE))) FROM (SELECT
"nco:PersonContact1"."ID" AS "1_u" FROM "nco:PersonContact" AS
"nco:PersonContact1") ORDER BY "1_u";
--#
SELECT 'abc' LIKE X'ABCD';
--#
SELECT 'abc' LIKE zeroblob(10);
--#
SELECT zeroblob(10) LIKE 'abc';
--#
SELECT (- -21) % NOT (456 LIKE zeroblob(10));
--#
SELECT (SELECT (
        SELECT (SELECT -2147483648) FROM (SELECT 1) ORDER BY 1
    ))
--#
SELECT 'abc', zeroblob(1) FROM (SELECT 1) ORDER BY 1
--#
SELECT 'abc', zeroblob(1)
--#
SELECT ( SELECT zeroblob(1000) FROM ( 
      SELECT * FROM (SELECT 'first') ORDER BY NOT 'in') 
    )
--#
SELECT zeroblob(1000)
--#
SELECT CAST(zeroblob(1000) AS text);
--#
SELECT 1 FROM (SELECT * FROM sqlite_master WHERE random())
--#
SELECT coalesce(1, substr( 1, 2, length('in' IN (SELECT 1))))
--#
SELECT 'A' FROM (SELECT 'B') ORDER BY EXISTS (
      SELECT 'C' FROM (SELECT 'D' LIMIT 0)
    )
--#
CREATE TABLE abc(b);
--#
INSERT INTO abc VALUES('ABCDE');
--#
SELECT 1 IN ( SELECT b UNION SELECT 1 ) FROM (SELECT b FROM abc);
--#
SELECT 'abcd' UNION SELECT 'efgh' ORDER BY 1 ASC, 1 ASC;
--#
INSERT INTO abc VALUES(123, 456, 789);
--#
SELECT 1 FROM abc
    GROUP BY c HAVING EXISTS (SELECT a UNION SELECT 123);
--#
SELECT hex(CAST(zeroblob(1000) AS integer))
--#
CREATE TABLE ghi(a, b, c);
--#
DROP TABLE abc; DROP TABLE def; DROP TABLE ghi;
--#
CREATE TABLE t1(a)
--#
INSERT INTO def VALUES(1, 2, 3);
--#
INSERT INTO def VALUES(4, 5, 6);
--#
INSERT INTO def VALUES(7, 8, 9);
--#
INSERT INTO ghi VALUES(1, 2, 3);
--#
INSERT INTO ghi VALUES(4, 5, 6);
--#
INSERT INTO ghi VALUES(7, 8, 9);
--#
CREATE INDEX abc_i ON abc(a, b, c);
--#
CREATE INDEX def_i ON def(c, a, b);
--#
CREATE INDEX ghi_i ON ghi(b, c, a);
--#
SELECT DISTINCT EXISTS(
       SELECT 1
       FROM (
         SELECT C FROM (SELECT 1)
       )
       WHERE (SELECT c)
    )
    FROM abc
--#
SELECT DISTINCT substr(-456 ISNULL,zeroblob(1000), EXISTS(
         SELECT DISTINCT EXISTS(
           SELECT DISTINCT b FROM abc
           ORDER BY EXISTS (
             SELECT DISTINCT 2147483647 UNION ALL SELECT -2147483648
           ) ASC
         )
         FROM (
           SELECT c, c FROM (
             SELECT 456, 'injection' ORDER BY 56.1 ASC, -56.1 DESC
           )
         )
         GROUP BY (SELECT ALL (SELECT DISTINCT 'hardware')) 
         HAVING (
           SELECT DISTINCT c
           FROM (
             SELECT ALL -2147483648, 'experiments'
             ORDER BY -56.1 ASC, -56.1 DESC
           )
           GROUP BY (SELECT DISTINCT 456) IN 
                   (SELECT DISTINCT 'injection') NOT IN (SELECT ALL -456)
           HAVING EXISTS (
             SELECT ALL 'injection'
           )
         )
         UNION ALL
         SELECT a IN (
           SELECT -2147483647
           UNION ALL
           SELECT ALL 'injection'
         )
         FROM sqlite_master
       ) -- end EXISTS
    ) /* end SUBSTR() */, c NOTNULL ISNULL
    FROM abc
    ORDER BY CAST(-56.1 AS blob) ASC
--#
SELECT 'hardware', 56.1 NOTNULL, random()&0
    FROM (
       SELECT ALL lower(~ EXISTS (
           SELECT 1 NOT IN (SELECT ALL 1)
       )), CAST(456 AS integer), -2147483647
       FROM (
         SELECT DISTINCT -456, CAST(1 AS integer) ISNULL
         FROM (SELECT ALL 2147483647, typeof(2147483649))
       )
    )
    GROUP BY CAST(CAST('experiments' AS blob) AS blob)
    HAVING random()
--#
SELECT -2147483649 << upper('fault' NOT IN (
        SELECT ALL (
           SELECT ALL -1
           ORDER BY -2147483649
           LIMIT (
              SELECT ALL (
                 SELECT 0 EXCEPT SELECT DISTINCT 'experiments' ORDER BY 1 ASC
              )
           )
           OFFSET EXISTS (
              SELECT ALL 
                  (SELECT ALL -2147483648) NOT IN (
                     SELECT ALL 123456789.1234567899
                  ) IN (SELECT 2147483649) 
              FROM sqlite_master
           ) NOT IN (SELECT ALL 'The')
        )
     ))
--#
INSERT INTO t1 VALUES( 
      CASE WHEN NULL THEN NULL ELSE ( SELECT 0 ORDER BY 456 ) END 
    )
--#
SELECT n()AND+#0;
--#
SELECT strftime()
--#
DETACH(SELECT group_concat(q));
--#
INSERT INTO t0 SELECT strftime();
--#
select e.*,0 from(s,(L))e;
--#
SELECT c.* FROM (a,b) AS c
--#
DROP TABLE IF EXISTS t0; CREATE TABLE t0(t);
--#
SELECT quote(t) FROM t0
--#
SELECT md5sum(a, b, c) FROM t1
--#
SELECT md5sum(d, e, f) FROM t2
--#
CREATE INDEX i2 ON t2(d, e, f);
--#
CREATE TABLE Table0 (Col0  NOT NULL DEFAULT (CURRENT_TIME IS 1 > 1));
--#
INSERT OR REPLACE INTO Table0 DEFAULT VALUES ;
--#
SELECT * FROM Table0;
--#
CREATE TABLE Table1(
    Col0 TEXT DEFAULT (CASE WHEN 1 IS 3530822107858468864 
                            THEN 1 ELSE quote(1) IS 3530822107858468864 END)
  );
--#
INSERT INTO Table1 DEFAULT VALUES;
--#
SELECT * FROM Table1;
--#
CREATE TABLE Table2a(
     Col0  NOT NULL   DEFAULT (CURRENT_TIME IS 1  IS NOT 1  > 1)
  );
--#
INSERT OR REPLACE INTO Table2a DEFAULT VALUES;
--#
SELECT * FROM Table2a;
--#
CREATE TABLE Table2b (Col0  NOT NULL  DEFAULT (CURRENT_TIME  IS NOT FALSE)) ;
--#
INSERT OR REPLACE INTO Table2b DEFAULT VALUES ;
--#
SELECT * FROM Table2b;
--#
CREATE TABLE Table3 (Col0 DEFAULT (CURRENT_TIMESTAMP BETWEEN 1 AND 1));
--#
INSERT INTO Table3 DEFAULT VALUES;
--#
SELECT * FROM Table3;
--#
CREATE TABLE Table4 (Col0 DEFAULT (1 BETWEEN CURRENT_TIMESTAMP AND 1));
--#
INSERT INTO Table4 DEFAULT VALUES;
--#
SELECT * FROM Table4;
--#
CREATE TABLE Table5 (Col0 DEFAULT (1 BETWEEN 1 AND CURRENT_TIMESTAMP));
--#
INSERT INTO Table5 DEFAULT VALUES;
--#
SELECT * FROM Table5;
--#
CREATE TEMPORARY TABLE Table6(
    Col0 DEFAULT (CASE x'5d' WHEN 1 THEN
        CASE CURRENT_TIMESTAMP WHEN 1 THEN 1 ELSE 1 END
        ELSE CASE WHEN 1 THEN FALSE END  END )
  );
--#
INSERT INTO temp.Table6 DEFAULT VALUES ;
--#
SELECT * FROM Table6;
--#
WITH TableX AS (SELECT DISTINCT * ORDER BY 1  , 1 COLLATE RTRIM)
      DELETE FROM Table6  WHERE Col0 || +8388608  ;
--#
CREATE TABLE f1_rules(ruleset DEFAULT 0, cfrom, cto, cost);
--#
INSERT INTO f1_rules(cfrom, cto, cost) VALUES('e','a',1);
--#
INSERT INTO f1_rules(cfrom, cto, cost) VALUES('a','e',10);
--#
INSERT INTO f1_rules(cfrom, cto, cost) VALUES('e','o',100);
--#
CREATE VIRTUAL TABLE f1 USING fuzzer(f1_rules);
--#
SELECT word, distance FROM f1 WHERE word MATCH 'abcde'
--#
INSERT INTO f1_rules(ruleset, cfrom, cto, cost) VALUES(1,'b','x',1);
--#
INSERT INTO f1_rules(ruleset, cfrom, cto, cost) VALUES(1,'d','y',10);
--#
INSERT INTO f1_rules(ruleset, cfrom, cto, cost) VALUES(1,'y','z',100);
--#
SELECT word, distance FROM f1 WHERE word MATCH 'abcde' AND ruleset=0
--#
SELECT word, distance FROM f1 WHERE word MATCH 'abcde' AND ruleset=1
--#
CREATE TABLE aux.f3_rules(ruleset, cfrom, cto, cost);
--#
INSERT INTO f3_rules(ruleset, cfrom, cto, cost) VALUES(0, 'x','y', 10);
--#
INSERT INTO f3_rules(ruleset, cfrom, cto, cost) VALUES(1, 'a','b', 10);
--#
CREATE VIRTUAL TABLE aux.f3 USING fuzzer(f3_rules);
--#
SELECT word FROM f3 WHERE word MATCH 'ax'
--#
CREATE TABLE "fuzzer [x] rules table"(a, b, c, d);
--#
INSERT INTO "fuzzer [x] rules table" VALUES(0, NULL, 'abc', 10);
--#
CREATE VIRTUAL TABLE x USING fuzzer('fuzzer [x] rules table');
--#
SELECT word, distance FROM x WHERE word MATCH '123' LIMIT 4;
--#
DELETE FROM "fuzzer [x] rules table";
--#
INSERT INTO "fuzzer [x] rules table" VALUES(0, 'x', NULL, 20);
--#
INSERT INTO "fuzzer [x] rules table" VALUES(0, NULL, NULL, 10);
--#
INSERT INTO "fuzzer [x] rules table" VALUES(0, 'x', 'x', 10);
--#
DROP TABLE x;
--#
SELECT word, distance FROM x WHERE word MATCH 'xx';
--#
DROP TABLE IF EXISTS x;
--#
INSERT INTO "fuzzer [x] rules table" VALUES(0, 'c', 'd', 1001);
--#
INSERT INTO "fuzzer [x] rules table" VALUES(0, 'd', 'c', 0);
--#
INSERT INTO "fuzzer [x] rules table" VALUES(0, 'd', 'c', -20);
--#
INSERT INTO "fuzzer [x] rules table" VALUES(
    0, 'x', '12345678901234567890123456789012345678901234567890', 2
  );
--#
SELECT word FROM x WHERE word MATCH 'x';
--#
INSERT INTO "fuzzer [x] rules table" VALUES(
    0, 'x', '123456789012345678901234567890123456789012345678901', 2
  );
--#
INSERT INTO "fuzzer [x] rules table" VALUES(
    0, '123456789012345678901234567890123456789012345678901', 'x', 2
  );
--#
INSERT INTO "fuzzer [x] rules table" VALUES(-1, 'x', 'y', 2);
--#
INSERT INTO "fuzzer [x] rules table" VALUES((1<<32)+100, 'x', 'y', 2);
--#
DROP TABLE IF EXISTS x2
--#
SELECT word FROM x2 WHERE word MATCH 'aaa'
--#
CREATE TABLE x3_rules(rule_set, cFrom, cTo, cost);
--#
INSERT INTO x3_rules VALUES(2, 'a', 'x', 10);
--#
INSERT INTO x3_rules VALUES(2, 'a', 'y',  9);
--#
INSERT INTO x3_rules VALUES(2, 'a', 'z',  8);
--#
CREATE VIRTUAL TABLE x3 USING fuzzer(x3_rules);
--#
SELECT cFrom, cTo, word 
    FROM x3_rules CROSS JOIN x3 
    WHERE word MATCH 'a' AND cost=distance AND ruleset=2
    ORDER BY +cTo;
--#
SELECT cFrom, cTo, word 
    FROM x3 CROSS JOIN x3_rules
    WHERE word MATCH 'a' AND cost=distance AND ruleset=2
    ORDER BY +cTo DESC
--#
SELECT cFrom, cTo, word 
    FROM x3_rules, x3 
    WHERE word MATCH 'a' AND cost=distance AND ruleset=2
    ORDER BY +cTo DESC;
--#
SELECT cFrom, cTo, word 
    FROM x3, x3_rules
    WHERE word MATCH 'a' AND cost=distance AND ruleset=2
    ORDER BY +cTo DESC;
--#
CREATE INDEX i1 ON x3_rules(cost);
--#
SELECT word FROM x3_rules, x3 WHERE word MATCH x3_rules.cFrom AND ruleset=2
--#
SELECT word FROM x3_rules, x3 
  WHERE word MATCH x3_rules.cFrom 
    AND ruleset=2 
    AND x3_rules.cost=8;
--#
SELECT word, distance FROM x3, t1 
    WHERE x3.word MATCH t1.a AND ruleset=2 AND distance=t1.b;
--#
INSERT INTO x3_rules VALUES(1, 'a', 't',  5);
--#
INSERT INTO x3_rules VALUES(1, 'a', 'u',  4);
--#
INSERT INTO x3_rules VALUES(1, 'a', 'v',  3);
--#
DROP TABLE x3;
--#
SELECT * FROM x3_rules;
--#
SELECT word FROM x3 WHERE ruleset=1 AND word MATCH 'a'
--#
SELECT word FROM x3 WHERE ruleset<=1 AND word MATCH 'a'
--#
SELECT word FROM x3 WHERE ruleset=1 AND word MATCH 'a' ORDER BY distance ASC;
--#
SELECT word FROM x3 WHERE ruleset=1 AND word MATCH 'a' ORDER BY distance DESC;
--#
SELECT word FROM x3 WHERE ruleset=1 AND word MATCH 'a' ORDER BY word ASC;
--#
SELECT word FROM x3 WHERE ruleset=1 AND word MATCH 'a' ORDER BY word DESC;
--#
CREATE TABLE x4_rules(a, b, c, d);
--#
INSERT INTO x4_rules VALUES(0, 'a', 'b', 10);
--#
INSERT INTO x4_rules VALUES(0, 'a', 'c', 11);
--#
INSERT INTO x4_rules VALUES(0, 'bx', 'zz', 20);
--#
INSERT INTO x4_rules VALUES(0, 'cx', 'yy', 15);
--#
INSERT INTO x4_rules VALUES(0, 'zz', '!!', 50);
--#
CREATE VIRTUAL TABLE x4 USING fuzzer(x4_rules);
--#
SELECT word, distance FROM x4 WHERE word MATCH 'ax';
--#
CREATE TABLE x5_rules(a, b, c, d);
--#
CREATE VIRTUAL TABLE x5 USING fuzzer(x5_rules);
--#
SELECT word, distance FROM x5 WHERE word MATCH 
    'aaaaaaaaaXaaaaaaaaaXaaaaaaaaaXaaaaaaaaaXaaaaaaaaa' || 
    'aaaaaaaaaXaaaaaaaaaXaaaaaaaaaXaaaaaaaaaXaaaaaaaaa' || 
    'aaaaaaaaaXaaaaaaaaaXaaaaaaaaaXaaaaaaaaaXaaaaaaaaa'
--#
INSERT INTO x5_rules VALUES(0, 'a', '0.1.2.3.4.5.6.7.8.9.a', 1);
--#
DROP TABLE x5;
--#
SELECT length(word) FROM x5 WHERE word MATCH 'a' LIMIT 50;
--#
CREATE VIRTUAL TABLE f USING fuzzer;
--#
CREATE VIRTUAL TABLE f USING fuzzer(one, two);
--#
CREATE VIRTUAL TABLE f USING fuzzer(nosuchtable);
--#
CREATE TEMP TABLE nosuchtable(a, b, c, d);
--#
DROP TABLE temp.nosuchtable;
--#
CREATE TABLE nosuchtable(a, b, c, d);
--#
CREATE VIRTUAL TABLE temp.f USING fuzzer(nosuchtable);
--#
DROP TABLE IF EXISTS f_rules;
--#
CREATE TABLE f_rules(a, b, c);
--#
CREATE VIRTUAL TABLE f USING fuzzer(f_rules);
--#
CREATE TABLE f_rules(a, b, c, d, e);
--#
SELECT word FROM x3 WHERE ruleset=2 AND word MATCH 'a' AND WORD MATCH 'b';
--#
SELECT n, distance FROM f2, streetname
     WHERE f2.word MATCH 'wersley'
       AND f2.distance<=150
       AND f2.word=streetname.n
--#
SELECT n, distance FROM f2, streetname
     WHERE f2.word MATCH 'testledown'
       AND f2.distance<=150
       AND f2.word=streetname.n
--#
SELECT DISTINCT streetname.n FROM f2, streetname
     WHERE f2.word MATCH 'tayle'
       AND f2.distance<=200
       AND streetname.n>=f2.word AND streetname.n<=(f2.word || x'F7BFBFBF')
--#
SELECT DISTINCT streetname.n
      FROM f2 JOIN streetname
        ON (streetname.n>=f2.word AND streetname.n<=(f2.word || 'zzzzzz'))
     WHERE f2.word MATCH 'duck'
       AND f2.distance<150
       AND f2.ruleset=3
     ORDER BY 1
--#
SELECT DISTINCT streetname.n
      FROM f2 JOIN streetname
        ON (streetname.n>=f2.word AND streetname.n<=(f2.word || 'zzzzzz'))
     WHERE f2.word MATCH 'duck'
       AND f2.distance<150
       AND f2.ruleset=2
     ORDER BY 1
--#
INSERT INTO f1 VALUES(1)
--#
DELETE FROM f1
--#
UPDATE f1 SET rowid=rowid+10000
--#
SELECT word, distance FROM f1 WHERE word MATCH 'abcde' AND distance<100
--#
SELECT word, distance FROM f1 WHERE word MATCH 'abcde' AND distance<=100
--#
SELECT word, distance FROM f1
     WHERE word MATCH 'abcde' AND distance<100 AND ruleset=0
--#
SELECT word, distance FROM f1
    WHERE word MATCH 'abcde' AND distance<=100 AND ruleset=0
--#
SELECT word, distance FROM f1
     WHERE word MATCH 'abcde' AND distance<11 AND ruleset=1
--#
SELECT word, distance FROM f1
    WHERE word MATCH 'abcde' AND distance<=11 AND ruleset=1
--#
DROP TABLE IF EXISTS x1_rules;
--#
CREATE TABLE x1_rules(ruleset, cFrom, cTo, cost);
--#
SELECT count(*) FROM x1_rules WHERE cTo!=cFrom;
--#
CREATE VIRTUAL TABLE x1 USING fuzzer(x1_rules);
--#
SELECT word FROM x1 WHERE word MATCH 'xx' LIMIT 10;
--#
SELECT cTo FROM x1_rules WHERE cFrom='xx' 
  ORDER BY cost asc, rowid asc LIMIT 9;
--#
UPDATE x1_rules SET cost = 20 WHERE cost<20 AND cFrom!='xx'
--#
CREATE TABLE t1_a(a INTEFDR PRIMARY KEY, b TEXT);
--#
CREATE TABLE t3_a(k FnTEGER PRIMARY KEY, v TEXT);
--#
CREATE TABLE t3_b(k INTEÀ5R PRIMARY KEY, v TEXT);
--#
CREATE VIEW t3 AS SELECT * FROM t3_a UNION ALL SELECT * FROM t3_b;
--#
INSERT INTO x1_rules VALUES(0, 'a', 'b', 1);
--#
INSERT INTO x1_rules VALUES(0, 'a', 'c', 2);
--#
INSERT INTO x1_rules VALUES(0, 'a', 'd', 3);
--#
SELECT word FROM x1 WHERE word MATCH 'xax';
--#
CREATE TABLE x2_rules(ruleset, cFrom, cTo, cost);
--#
INSERT INTO x2_rules VALUES(0, 'a', 'x', 1);
--#
INSERT INTO x2_rules VALUES(0, 'b', 'x', 2);
--#
INSERT INTO x2_rules VALUES(0, 'c', 'x', 3);
--#
CREATE VIRTUAL TABLE x2 USING fuzzer(x2_rules);
--#
SELECT count(*) FROM x2 WHERE word MATCH 'abc';
--#
INSERT INTO x1_rules VALUES(0, 'a', 
      '123456789012345678901234567890a1234567890123456789', 10
    );
--#
SELECT count(*) FROM (SELECT * FROM x1 WHERE word MATCH 'a' LIMIT 2);
--#
SELECT 1 FROM t1_a LEFT JOIN t3 ON ((1+1) AND k=1)
--#
CREATE TABLE s(i, s);
--#
INSERT INTO s VALUES(1, ',0123456789,');
--#
INSERT INTO s VALUES(2, X'2c303132333435363738392c');
--#
CREATE TABLE e(e);
--#
INSERT INTO e VALUES('v1'), ('v2');
--#
SELECT group_concat(e, (SELECT s FROM s WHERE i=1)) FROM e
--#
SELECT string_agg(e, (SELECT s FROM s WHERE i=2)) FROM e
--#
CREATE TABLE t0(c0 AS(TYPEOF(c1)), c1);
--#
INSERT INTO t0(c1) VALUES(0);
--#
CREATE TABLE t1(x AS (typeof(y)), y);
--#
INSERT INTO t1 SELECT * FROM t0;
--#
INSERT INTO t1(a,b,c) VALUES(1,'abcdef',5.5),(3,'cantaloupe',NULL);
--#
SELECT w, x, y, '|' FROM t1 ORDER BY a;
--#
SELECT w, x, y, '|' FROM t1 ORDER BY w;
--#
SELECT a FROM t1 WHERE w=30;
--#
SELECT a FROM t1 WHERE x='real';
--#
SELECT a FROM t1 WHERE y LIKE '%tal%' OR x='real' ORDER BY b;
--#
CREATE INDEX t1w ON t1(w);
--#
SELECT a FROM t1 WHERE w=10;
--#
CREATE INDEX t1x ON t1(x) WHERE w BETWEEN 20 AND 40;
--#
SELECT a FROM t1 WHERE x='null' AND w BETWEEN 20 AND 40;
--#
UPDATE t1 SET a=a+100 WHERE w<20;
--#
SELECT a, w, '|' FROM t1 ORDER BY w;
--#
INSERT INTO t1 VALUES(4,'jambalaya','Chef John'),(15,87719874135,0);
--#
CREATE TABLE t0(c0 PRIMARY KEY, c1, c2 AS (c0+c1-c3) REFERENCES t0, c3);
--#
INSERT INTO t0 VALUES (0, 0, 0), (11, 5, 5);
--#
UPDATE t0 SET c1 = c0, c3 = c0;
--#
SELECT *, '|' FROM t0 ORDER BY +c0;
--#
CREATE TABLE t0 (
    c0,
    c1 a UNIQUE AS (1),
    c2,
    c3 REFERENCES t0(c1)
  );
--#
INSERT INTO t0(c0,c2,c3) VALUES(0,0,1);
--#
CREATE TABLE t1(
    gcb AS (b*1),
    a INTEGER PRIMARY KEY,
    gcc AS (c+0),
    b UNIQUE,
    gca AS (1*a+0),
    c UNIQUE
  ) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(4,5,6);
--#
INSERT INTO t1 VALUES(7,8,9);
--#
CREATE TABLE t1a(
    gcx AS (x+0) REFERENCES t1(a) ON DELETE CASCADE,
    id,
    x,
    gcid AS (1*id)
  );
--#
INSERT INTO t1a VALUES(1, 1);
--#
INSERT INTO t1a VALUES(2, 4);
--#
INSERT INTO t1a VALUES(3, 7);
--#
DELETE FROM t1 WHERE b=5;
--#
SELECT id,x,'|' FROM t1a ORDER BY id;
--#
CREATE TABLE t0 (c0 GENERATED ALWAYS AS (1), c1 UNIQUE, c2 UNIQUE);
--#
INSERT INTO t0(c1) VALUES (1);
--#
SELECT quote(0 = t0.c2 OR t0.c1 BETWEEN t0.c2 AND 1) FROM t0;
--#
CREATE TABLE t0(c0 NOT NULL DEFAULT 'xyz', c1 AS(c0) NOT NULL);
--#
REPLACE INTO t0(c0) VALUES(NULL);
--#
CREATE TABLE t0(c0 NOT NULL DEFAULT 'xyz', c1 AS(c0) STORED NOT NULL);
--#
CREATE TABLE t1(
   a NOT NULL DEFAULT 'aaa',
   b AS(c) NOT NULL,
   c NOT NULL DEFAULT 'ccc');
--#
REPLACE INTO t1(a,c) VALUES(NULL,NULL);
--#
CREATE TABLE t1(
   a NOT NULL DEFAULT 'aaa',
   b AS(c) STORED NOT NULL,
   c NOT NULL DEFAULT 'ccc');
--#
CREATE TABLE t2(
   a NOT NULL DEFAULT 'aaa',
   b AS(a) NOT NULL,
   c NOT NULL DEFAULT 'ccc');
--#
REPLACE INTO t2(a,c) VALUES(NULL,NULL);
--#
CREATE TABLE t2(
   a NOT NULL DEFAULT 'aaa',
   b AS(a) STORED NOT NULL,
   c NOT NULL DEFAULT 'ccc');
--#
CREATE TABLE t3(a NOT NULL DEFAULT 123, b AS(a) UNIQUE);
--#
REPLACE INTO t3 VALUES(NULL);
--#
SELECT * FROM t3 WHERE b=123;
--#
CREATE TABLE t4(a NOT NULL DEFAULT 123, b AS(a*10+4) STORED UNIQUE);
--#
REPLACE INTO t4 VALUES(NULL);
--#
SELECT * FROM t4 WHERE b=1234;
--#
CREATE TABLE t0(
    c0 AS (('a', 9) < ('b', c1)),
    c1 AS (1),
    c2 CHECK (1 = c1)
  );
--#
INSERT INTO t0 VALUES (0),(99);
--#
CREATE TABLE t1(aa , bb AS (17) UNIQUE);
--#
INSERT INTO t1 VALUES(17);
--#
CREATE TABLE t2(cc);
--#
INSERT INTO t2 VALUES(41);
--#
SELECT * FROM t2 JOIN t1 WHERE t1.bb=t1.aa AND t1.bb=17;
--#
CREATE TABLE t3(aa INT PRIMARY KEY, bb UNIQUE AS(aa));
--#
SELECT 100, * FROM t3;
--#
DELETE FROM t3 WHERE (SELECT bb FROM t3);
--#
SELECT 200, * FROM t3;
--#
CREATE TABLE t1(aa,bb);
--#
CREATE TABLE IF NOT EXISTS t1(aa, bb AS (aa+1));
--#
CREATE TABLE t0(
    c0,
    c1 INTEGER PRIMARY KEY,
    c2 BLOB UNIQUE DEFAULT x'00',
    c3 BLOB GENERATED ALWAYS AS (1), 
    FOREIGN KEY(c1) REFERENCES t0(c2)
  );
--#
CREATE TABLE t0(
    c0,
    c1 INTEGER PRIMARY KEY,
    c3 BLOB GENERATED ALWAYS AS (1), 
    c2 BLOB UNIQUE DEFAULT x'00',
    FOREIGN KEY(c1) REFERENCES t0(c2)
  );
--#
CREATE TABLE t0(
    c0,
    c3 BLOB GENERATED ALWAYS AS (1), 
    c1 INTEGER PRIMARY KEY,
    c2 BLOB UNIQUE DEFAULT x'00',
    FOREIGN KEY(c1) REFERENCES t0(c2)
  );
--#
CREATE TABLE t0(
    c3 BLOB GENERATED ALWAYS AS (1), 
    c0,
    c1 INTEGER PRIMARY KEY,
    c2 BLOB UNIQUE DEFAULT x'00',
    FOREIGN KEY(c1) REFERENCES t0(c2)
  );
--#
CREATE TABLE t0 (c0, c1 NOT NULL AS (c0==0));
--#
CREATE TABLE t1(x, y AS(x+1));
--#
INSERT INTO t1 VALUES(10);
--#
SELECT y FROM t1 JOIN t1 USING (y,y);
--#
SELECT 123 FROM t1 JOIN t1 USING (x);
--#
SELECT 456 FROM t1 JOIN t1 USING (x,x);
--#
CREATE TABLE t0(c0 AS(1 >= 1), c1 UNIQUE AS(TYPEOF(c0)), c2);
--#
INSERT INTO t0 VALUES(0);
--#
REPLACE INTO t1 VALUES(9);
--#
SELECT a, quote(b) FROM t1
--#
CREATE TABLE t1(c1, c2 AS(1));
--#
SELECT c0, c1, c2 FROM t0 LEFT JOIN t1;
--#
CREATE TABLE t1(c1, c2 AS (c1 ISNULL));
--#
INSERT INTO t1(c1) VALUES(1),(NULL);
--#
SELECT c0, c1, c2 FROM t0 LEFT JOIN t1 ON c0=c1;
--#
CREATE TABLE t0(c0 REAL AS(1) UNIQUE, c1 INT);
--#
INSERT INTO t0 VALUES('');
--#
SELECT quote(c0), quote(c1) from t0;
--#
SELECT *, (1 BETWEEN CAST(t0.c0 AS TEXT) AND t0.c0) FROM t0;
--#
SELECT * FROM t0 WHERE (1 BETWEEN CAST(t0.c0 AS TEXT) AND t0.c0);
--#
CREATE TABLE t1(a TEXT AS(b) COLLATE nocase, b TEXT, c INT, d DEFAULT 1);
--#
INSERT INTO t1(b,c) VALUES('abc',11),('DEF',22),('ghi',33);
--#
SELECT a FROM t1 WHERE b='DEF' AND a='def';
--#
CREATE INDEX t1bca ON t1(b,c,a);
--#
CREATE TABLE t0(c0 UNIQUE AS(0), c1, c2);
--#
UPDATE t0 SET c1=0, c2=0 WHERE c0>=0;
--#
CREATE TEMPORARY TABLE tab (
    prim DATE PRIMARY KEY,
    a INTEGER,
    comp INTEGER AS (a),
    b INTEGER,
    x INTEGER
  );
--#
-- Add some data
  INSERT INTO tab (prim, a, b) VALUES ('2001-01-01', 0, 0);
--#
-- Check that each column is 0 like I expect
  SELECT * FROM tab;
--#
CREATE TABLE t1(
      a integer primary key,
      b int generated always as (a+5),
      c text    GENERATED   ALWAYS as (printf('%08x',a)),
      d Generated
        Always
        AS ('xyzzy'),
      e int                         Always default(5)
    );
--#
INSERT INTO t1(a) VALUES(5);
--#
SELECT name, type FROM pragma_table_xinfo('t1');
--#
CREATE TABLE t0(a PRIMARY KEY,b TEXT AS ('2') UNIQUE);
--#
INSERT INTO t0(a) VALUES(2);
--#
SELECT * FROM t0 AS x JOIN t0 AS y
   WHERE x.b='2'
     AND (y.a=2 OR (x.b LIKE '2*' AND y.a=x.b));
--#
CREATE TABLE t1(
    x,
    a INT AS (x) VIRTUAL,
    b BLOB AS (x) VIRTUAL
  );
--#
CREATE INDEX x2 ON t1(a);
--#
INSERT INTO t1(x) VALUES(NULL),('1'),('xyz'),(2),(3.5);
--#
SELECT quote(a) FROM t1 INDEXED BY x2;
--#
EXPLAIN SELECT a FROM t1 INDEXED BY x2;
--#
EXPLAIN SELECT b FROM t1 INDEXED BY x2;
--#
UPDATE t0 SET c1 = c0, c3 = c0+1;
--#
REPLACE INTO t0(c0,c2,c3) VALUES(0,0,0),(0,0,0);
--#
CREATE TABLE t0(c0 NOT NULL AS(c1), c1);
--#
REPLACE INTO t0(c1) VALUES(NULL);
--#
CREATE TABLE t0(
    c0,
    c1 AS(c0 + c2),
    c2 AS(c1) CHECK(c2)
  );
--#
UPDATE t0 SET c0 = NULL;
--#
INSERT OR REPLACE INTO t0(c0, c1) VALUES (2, 1), (1, 0)
--#
INSERT INTO t0 VALUES(2);
--#
CREATE TABLE t0(
    c0 INT AS(2) UNIQUE,
    c1 TEXT UNIQUE,
    FOREIGN KEY(c0) REFERENCES t0(c1)
  );
--#
INSERT INTO t0(c1) VALUES(0.16334143182538696), (0);
--#
CREATE TABLE v0(c1 INT, c2 AS (RAISE(IGNORE)));
--#
SELECT typeof(b) FROM t1
--#
SELECT typeof(b) FROM t1 INDEXED BY x2
--#
INSERT INTO t1 VALUES(2, 6);
--#
SELECT x,y FROM (
    SELECT a AS x, sum(b) AS y FROM t1 
    GROUP BY a
  ) WHERE x BETWEEN 2 AND 9999
--#
SELECT x,y FROM (
    SELECT a AS x, sum(b) AS y FROM t1 
    WHERE x BETWEEN 2 AND 9999 
    GROUP BY a
  )
--#
INSERT INTO t3 VALUES(1, 1);
--#
INSERT INTO t3 VALUES(1, 3);
--#
INSERT INTO t3 VALUES(2, 1);
--#
INSERT INTO t3 VALUES(2, 2);
--#
INSERT INTO t3 VALUES(2, 3);
--#
SELECT a, sum(b) FROM t3 GROUP BY a HAVING nondeter(a)
--#
SELECT a, sum(b) FROM t3 WHERE nondeter(a) GROUP BY a
--#
SELECT min(b), (
    SELECT x FROM t2 WHERE a=2 GROUP BY y HAVING 0
  ) FROM t1;
--#
SELECT EXISTS (
    SELECT * FROM (
      SELECT * FROM (
        SELECT 1
      ) WHERE Col0 = 1   GROUP BY 1
    )   WHERE 0
  )
  FROM (SELECT 1 Col0)   GROUP BY 1
--#
CREATE TABLE t1(x INT, y REAL);
--#
INSERT INTO t1 VALUES('1234','4567'),('0x1234','0x4567');
--#
SELECT typeof(x), x, typeof(y), y, '#' FROM t1 ORDER BY rowid;
--#
SELECT CAST('0x1234' AS INTEGER);
--#
SELECT 0x10000000000000000;
--#
SELECT DISTINCT 0x10000000000000000;
--#
SELECT DISTINCT -0x08000000000000000;
--#
INSERT INTO t1 VALUES(1+0x10000000000000000);
--#
CREATE TABLE t1(__hidden__a, b);
--#
INSERT INTO t1(__hidden__a, b) VALUES('x', 'y');
--#
SELECT __hidden__a, * FROM t1;
--#
INSERT INTO x1 VALUES(1, 2, 3);
--#
SELECT a, b, __hidden__c FROM v1;
--#
CREATE TRIGGER tr1 INSTEAD OF INSERT ON v1 BEGIN
      INSERT INTO x1 VALUES(new.a, new.b, new.__hidden__c);
    END;
--#
INSERT INTO v1 VALUES(4, 5);
--#
INSERT INTO v1(a, b, __hidden__c) VALUES(7, 8, 9);
--#
CREATE TABLE t4(a, __hidden__b, c);
--#
INSERT INTO t4 SELECT 1, 2;
--#
SELECT a, __hidden__b, c FROM t4;
--#
CREATE TABLE t5(__hidden__a, b, c);
--#
CREATE TABLE t6(__hidden__a, b, c);
--#
INSERT INTO t6(__hidden__a, b, c) VALUES(1, 2, 3);
--#
INSERT INTO t6(__hidden__a, b, c) VALUES(4, 5, 6);
--#
INSERT INTO t6(__hidden__a, b, c) VALUES(7, 8, 9);
--#
INSERT INTO t5 SELECT * FROM t6;
--#
SELECT __hidden__a FROM t5;
--#
CREATE TABLE t5a(a, b, __hidden__c);
--#
CREATE TABLE t6a(a, b, __hidden__c);
--#
INSERT INTO t6a(a, b, __hidden__c) VALUES(1, 2, 3);
--#
INSERT INTO t6a(a, b, __hidden__c) VALUES(4, 5, 6);
--#
INSERT INTO t6a(a, b, __hidden__c) VALUES(7, 8, 9);
--#
INSERT INTO t5a SELECT * FROM t6a;
--#
SELECT * FROM t5a;
--#
SELECT __hidden__c FROM t5a;
--#
CREATE TABLE t5b(a, __hidden__b, c);
--#
CREATE TABLE t6b(a, b, __hidden__c);
--#
INSERT INTO t6b(a, b, __hidden__c) VALUES(1, 2, 3);
--#
INSERT INTO t6b(a, b, __hidden__c) VALUES(4, 5, 6);
--#
INSERT INTO t6b(a, b, __hidden__c) VALUES(7, 8, 9);
--#
INSERT INTO t5b SELECT * FROM t6b;
--#
SELECT * FROM t5b;
--#
SELECT __hidden__b FROM t5b;
--#
CREATE TABLE t1(a, __hidden__b, c UNIQUE);
--#
INSERT INTO t1(a, __hidden__b, c) VALUES(1, 2, 3);
--#
INSERT INTO t1(a, __hidden__b, c) VALUES(4, 5, 6);
--#
INSERT INTO t1(a, __hidden__b, c) VALUES(7, 8, 9);
--#
DELETE FROM t1 WHERE __hidden__b = 5;
--#
SELECT rowid, a, __hidden__b, c FROM t1;
--#
SELECT * FROM t4 ORDER BY a;
--#
CREATE TABLE t3(i, j, UNIQUE(i));
--#
INSERT INTO t3 VALUES(4, 16);
--#
INSERT INTO t3 VALUES(5, 25);
--#
INSERT INTO t3 VALUES(6, 36);
--#
INSERT INTO t3 VALUES(10, 100);
--#
SELECT rowid, * FROM t3;
--#
INSERT INTO t4 VALUES('a', 1);
--#
INSERT INTO t4 VALUES('c', 3);
--#
CREATE TRIGGER t4t BEFORE DELETE ON t4 BEGIN
    DELETE FROM t4 WHERE b = 1;
  END;
--#
INSERT INTO t4(rowid, a, b) VALUES(1, 'a', 1);
--#
INSERT INTO t4(rowid, a, b) VALUES(3, 'c', 3);
--#
INSERT INTO t5 VALUES('a', 1);
--#
INSERT INTO t5 VALUES('b', 2);
--#
INSERT INTO t5 VALUES('c', 3);
--#
CREATE TRIGGER t5t BEFORE UPDATE ON t5 BEGIN
    DELETE FROM t5 WHERE b = 1;
  END;
--#
INSERT INTO t5(rowid, a, b) VALUES(1, 'a', 1);
--#
INSERT INTO t7 VALUES('one', 'two');
--#
INSERT INTO t7 VALUES('three', 'four');
--#
ALTER TABLE t7 ADD COLUMN c DEFAULT NULL;
--#
INSERT INTO t8 VALUES('one', 'two');
--#
INSERT INTO t8 VALUES('three', 'four');
--#
ALTER TABLE t8 ADD COLUMN c DEFAULT 'xxx';
--#
CREATE TABLE t9(a, b INTEGER PRIMARY KEY, c)
--#
CREATE TABLE t3(x PRIMARY KEY);
--#
CREATE TABLE t4(x PRIMARY KEY);
--#
CREATE TRIGGER a AFTER INSERT ON t1 BEGIN INSERT INTO t2 VALUES(new.x); END;
--#
CREATE TRIGGER b AFTER INSERT ON t2 BEGIN INSERT INTO t3 VALUES(new.x); END;
--#
CREATE TRIGGER c AFTER INSERT ON t3 BEGIN INSERT INTO t4 VALUES(new.x); END;
--#
CREATE TRIGGER d AFTER UPDATE ON t1 BEGIN UPDATE t2 SET x = new.x; END;
--#
CREATE TRIGGER e AFTER UPDATE ON t2 BEGIN UPDATE t3 SET x = new.x; END;
--#
CREATE TRIGGER f AFTER UPDATE ON t3 BEGIN UPDATE t4 SET x = new.x; END;
--#
CREATE TRIGGER g AFTER DELETE ON t1 BEGIN DELETE FROM t2 WHERE 1; END;
--#
CREATE TRIGGER h AFTER DELETE ON t2 BEGIN DELETE FROM t3 WHERE 1; END;
--#
CREATE TRIGGER i AFTER DELETE ON t3 BEGIN DELETE FROM t4 WHERE 1; END;
--#
DROP TRIGGER a; DROP TRIGGER b; DROP TRIGGER c;
--#
DROP TRIGGER d; DROP TRIGGER e; DROP TRIGGER f;
--#
DROP TRIGGER g; DROP TRIGGER h; DROP TRIGGER i;
--#
CREATE TRIGGER a BEFORE INSERT ON t1 BEGIN INSERT INTO t2 VALUES(new.x); END;
--#
CREATE TRIGGER b BEFORE INSERT ON t2 BEGIN INSERT INTO t3 VALUES(new.x); END;
--#
CREATE TRIGGER c BEFORE INSERT ON t3 BEGIN INSERT INTO t4 VALUES(new.x); END;
--#
CREATE TRIGGER d BEFORE UPDATE ON t1 BEGIN UPDATE t2 SET x = new.x; END;
--#
CREATE TRIGGER e BEFORE UPDATE ON t2 BEGIN UPDATE t3 SET x = new.x; END;
--#
CREATE TRIGGER f BEFORE UPDATE ON t3 BEGIN UPDATE t4 SET x = new.x; END;
--#
CREATE TRIGGER g BEFORE DELETE ON t1 BEGIN DELETE FROM t2 WHERE 1; END;
--#
CREATE TRIGGER h BEFORE DELETE ON t2 BEGIN DELETE FROM t3 WHERE 1; END;
--#
CREATE TRIGGER i BEFORE DELETE ON t3 BEGIN DELETE FROM t4 WHERE 1; END;
--#
CREATE TABLE t2(a, b INTEGER PRIMARY KEY);
--#
CREATE TABLE t3(a, b INTEGER PRIMARY KEY);
--#
CREATE INDEX idx1 ON t1(a);
--#
CREATE INDEX idx2 ON t1(b);
--#
INSERT INTO t1 VALUES(15, 16);
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b) WITHOUT ROWID;
--#
CREATE TABLE t3 (a INTEGER PRIMARY KEY, b) WITHOUT ROWID;
--#
CREATE TABLE t4(a COLLATE nocase PRIMARY KEY, b) WITHOUT ROWID;
--#
INSERT INTO t4 VALUES('abc', 1);
--#
INSERT INTO t4 VALUES('DEF', 2);
--#
INSERT INTO t1 VALUES(100), (200), (300), (400);
--#
ALTER TABLE t1 ADD COLUMN b DEFAULT 1234;
--#
ALTER TABLE t1 ADD COLUMN c DEFAULT 'abcdef';
--#
ALTER TABLE t1 ADD COLUMN d DEFAULT NULL;
--#
INSERT INTO t4 VALUES('def', 3);
--#
INSERT INTO t2 SELECT a+1, b+1 FROM t2;
--#
INSERT INTO t2 SELECT a+2, b+2 FROM t2;
--#
INSERT INTO t2 VALUES(5,6);
--#
INSERT INTO t2 VALUES(7,8);
--#
CREATE TABLE t1w(a INT PRIMARY KEY, b) WITHOUT ROWID;
--#
INSERT INTO t1w SELECT * FROM t1;
--#
DELETE FROM t1 WHERE b = 'two';
--#
UPDATE t1 SET b = '' WHERE a = 1 OR a = 3;
--#
DELETE FROM t1 WHERE 1; -- Avoid the truncate optimization (for now)
--#
INSERT INTO t1w VALUES(4, 'four');
--#
DELETE FROM t1w WHERE b = 'two';
--#
UPDATE t1w SET b = '' WHERE a = 1 OR a = 3;
--#
DELETE FROM t1w WHERE 1; -- Avoid the truncate optimization (for now)
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN SELECT RAISE(IGNORE); END;
--#
CREATE TRIGGER t1_trigger AFTER INSERT ON t1 BEGIN
        INSERT INTO t2 VALUES(new.a, new.b);
        UPDATE t2 SET d = d || ' via trigger' WHERE new.a = c;
        DELETE FROM t2 WHERE new.a = c;
      END;
--#
CREATE TABLE aux.t3(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO aux.t3 SELECT * FROM t1;
--#
UPDATE t3 SET b = 'two or so' WHERE a = 2;
--#
DELETE FROM t3 WHERE 1; -- Avoid the truncate optimization (for now)
--#
DROP TRIGGER t1_trigger;
--#
CREATE INDEX t1_i ON t1(b);
--#
UPDATE t1 SET b = '';
--#
DELETE FROM t1 WHERE a > 1;
--#
SELECT * FROM t1 UNION SELECT * FROM t3;
--#
SELECT * FROM t1 INTERSECT SELECT * FROM t3;
--#
SELECT * FROM t1 EXCEPT SELECT * FROM t3;
--#
SELECT * FROM t1 ORDER BY b;
--#
SELECT * FROM t1 GROUP BY b;
--#
CREATE TABLE t4(a UNIQUE, b);
--#
INSERT INTO t4 VALUES(1, 'a');
--#
INSERT INTO t4 VALUES(2, 'b');
--#
REPLACE INTO t4 VALUES(1, 'c');
--#
PRAGMA recursive_triggers = on;
--#
REPLACE INTO t4 VALUES(1, 'd');
--#
INSERT INTO t3 SELECT a, b FROM t2
--#
INSERT INTO t3 SELECT * FROM t2
--#
INSERT INTO t2 VALUES(6,7);
--#
INSERT INTO t3 VALUES(1,2)
--#
INSERT INTO t3 VALUES(11,12)
--#
INSERT INTO t3 VALUES(3,4)
--#
INSERT INTO t1 VALUES('one', 'I');
--#
INSERT INTO t1 VALUES('two', 'II');
--#
CREATE TABLE t3(x,y)
--#
SELECT * FROM t3 ORDER BY x;
--#
CREATE TABLE t1(a PRIMARY KEY, b) WITHOUT ROWID;
--#
CREATE TABLE t2(a DEFAULT 4, b, c, PRIMARY KEY(b, c)) WITHOUT ROWID;
--#
CREATE UNIQUE INDEX t2a ON t2(a);
--#
CREATE TABLE d1(a DEFAULT 4, b, c, PRIMARY KEY(b, c)) WITHOUT ROWID;
--#
CREATE UNIQUE INDEX d1a ON d1(a);
--#
INSERT INTO d1 VALUES(11, 12, 13);
--#
SELECT * FROM t2 ORDER BY b, c;
--#
SELECT * FROM t2 ORDER BY b,c;
--#
CREATE TABLE t3(x, y PRIMARY KEY, z UNIQUE) WITHOUT ROWID;
--#
INSERT INTO t3 VALUES('a', 'b', 'c');
--#
INSERT INTO t3 VALUES('d', 'e', 'f');
--#
SELECT upper(char(0xfb04,0xfb04,0xfb04,0xfb04));
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY, x TEXT);
--#
INSERT INTO t1 VALUES
    (1,'abcde'),
    (2,'abc_'),
    (3,'abc__'),
    (4,'abc%'),
    (5,'abc%%');
--#
SELECT id FROM t1 WHERE x LIKE 'abc%%' ESCAPE '%';
--#
SELECT id FROM t1 WHERE x LIKE 'abc__' ESCAPE '_';
--#
SELECT icu_load_collation('en_US','prim','PRIMARY'),
         icu_load_collation('en_US','dflt','DEFAULT');
--#
SELECT char(0x100)=='a', char(0x100)=='a' COLLATE dflt, char(0x100)=='a' COLLATE prim;
--#
SELECT regexp('a[abc]c.*', 'abc')
--#
SELECT regexp('a[abc]c.*')
--#
SELECT regexp('a[abc]c.*', 'abc', 'c')
--#
SELECT 'abc' REGEXP 'a[abc]c.*'
--#
SELECT 'abc' REGEXP
--#
SELECT 'abc' REGEXP, 1
--#
SELECT icu_load_collation('en_US','error','xyzzy');
--#
CREATE TABLE fruit(name);
--#
INSERT INTO fruit VALUES('plum');
--#
INSERT INTO fruit VALUES('cherry');
--#
INSERT INTO fruit VALUES('apricot');
--#
INSERT INTO fruit VALUES('peach');
--#
INSERT INTO fruit VALUES('chokecherry');
--#
INSERT INTO fruit VALUES('yamot');
--#
SELECT icu_load_collation('en_US', 'AmericanEnglish');
--#
SELECT icu_load_collation('lt_LT', 'Lithuanian');
--#
SELECT name FROM fruit ORDER BY name COLLATE AmericanEnglish ASC;
--#
SELECT name FROM fruit ORDER BY name COLLATE Lithuanian ASC;
--#
UPDATE test1 SET %s;
--#
SELECT %s FROM test1;
--#
SELECT ieee754(4503599627370495,973) is null;
--#
SELECT ieee754(1,1024), ieee754(4503599627370495,972);
--#
SELECT ieee754(-1,1024), ieee754(-4503599627370495,972);
--#
SELECT rowid FROM xt1 WHERE a IS NOT NULL;
--#
SELECT a,b,c,d FROM t1 EXCEPT SELECT rowid,b,c,d FROM xt1;
--#
SELECT rowid,b,c,d FROM xt1 EXCEPT SELECT a,b,c,d FROM t1;
--#
DELETE FROM xt1 WHERE rowid=5;
--#
INSERT INTO xt1(rowid,a,b,c,d) VALUES(99,'hello',1099,2022,NULL);
--#
SELECT * FROM chnglog ORDER BY rowid;
--#
WITH RECURSIVE c(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM c WHERE i<10)
   INSERT INTO t1(a,b,c,d) SELECT i,i,i,i FROM c;
--#
UPDATE xt1c SET c=NULL WHERE rowid=5;
--#
UPDATE xt1c SET c=99 WHERE rowid IN (5,7,9);
--#
UPDATE xt1 SET c=99 WHERE rowid IN (5,7,9);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, d NOT NULL);
--#
CREATE UNIQUE INDEX t1c ON t1(c);
--#
WITH RECURSIVE c(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM c WHERE i<30)
      INSERT INTO t1(a,b,c,d) SELECT i,1000+i,2000+i,3000+i FROM c;
--#
CREATE TABLE xt1(a,b,c,d)
--#
CREATE TABLE xt1c(c,rowid,PRIMARY KEY(c,rowid))WITHOUT ROWID;
--#
CREATE TEMP TABLE chnglog(desc TEXT);
--#
CREATE TEMP TRIGGER xt1_del AFTER DELETE ON xt1 BEGIN
      INSERT INTO chnglog VALUES(
           printf('DELETE t1: rowid=%d, a=%s, b=%s, c=%s, d=%s',
                  old.rowid, quote(old.a), quote(old.b), quote(old.c),
                  quote(old.d)));
    END;
--#
CREATE TEMP TRIGGER xt1_ins AFTER INSERT ON xt1 BEGIN
      INSERT INTO chnglog VALUES(
           printf('INSERT t1:  rowid=%d, a=%s, b=%s, c=%s, d=%s',
                  new.rowid, quote(new.a), quote(new.b), quote(new.c),
                  quote(new.d)));
    END;
--#
DELETE FROM t1 WHERE rowid IN (5,7,9);
--#
CREATE TABLE c1(a);
--#
INSERT INTO c1 VALUES(1), (2), (4), (3);
--#
SELECT * FROM c1 WHERE a IN (SELECT a FROM c1) ORDER BY 1
--#
CREATE TABLE IF NOT EXISTS t1(id INTEGER PRIMARY KEY);
--#
SELECT a.id FROM t1 AS a JOIN t1 AS b ON a.id=b.id WHERE a.id IN (1,2,3);
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY,b);
--#
INSERT INTO t2 VALUES(1,11);
--#
INSERT INTO t2 VALUES(2,22);
--#
INSERT INTO t2 VALUES(3,33);
--#
SELECT b, a IN (3,4,5) FROM t2 ORDER BY b;
--#
INSERT INTO t3 VALUES(8);
--#
SELECT CASE WHEN x NOT IN (5,6,7) THEN 'yes' ELSE 'no' END FROM t3;
--#
SELECT CASE WHEN x NOT IN (NULL,6,7) THEN 'yes' ELSE 'no' END FROM t3;
--#
SELECT CASE WHEN x NOT IN (5,6,7) OR x=0 THEN 'yes' ELSE 'no' END FROM t3;
--#
SELECT CASE WHEN x NOT IN (NULL,6,7) OR x=0 THEN 'yes' ELSE 'no' END FROM t3;
--#
CREATE TABLE t4(a INTEGER PRIMARY KEY, b INT);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<20)
    INSERT INTO t4(a,b) SELECT x, x+100 FROM c;
--#
SELECT b FROM t4 WHERE a IN (3,null,8) ORDER BY +b;
--#
SELECT b FROM t4 WHERE a NOT IN (3,null,8);
--#
CREATE TABLE t5(id INTEGER PRIMARY KEY, name TEXT);
--#
CREATE TABLE t6(id INTEGER PRIMARY KEY, name TEXT, t5_id INT);
--#
INSERT INTO t5 VALUES(1,'Alice'),(2,'Emma');
--#
INSERT INTO t6 VALUES(1,'Bob',1),(2,'Cindy',1),(3,'Dave',2);
--#
SELECT a.*
    FROM t5 AS 'a' JOIN t5 AS 'b' ON b.id=a.id
   WHERE b.id IN (
          SELECT t6.t5_id
            FROM t6
           WHERE name='Bob'
             AND t6.t5_id IS NOT NULL
             AND t6.id IN (
                  SELECT id
                    FROM (SELECT t6.id, count(*) AS x
                            FROM t6
                           WHERE name='Bob'
                         ) AS 't'
                   WHERE x=1
                 )
             AND t6.id IN (1,id)
         );
--#
INSERT INTO x1(a) VALUES(1), (2), (3), (4), (5), (6);
--#
CREATE INDEX x1i ON x1(a, b);
--#
SELECT * FROM x1 
  WHERE a IN (SELECT a FROM x1 WHERE (a%2)==0) 
  ORDER BY a DESC, b;
--#
SELECT * FROM x1 
  WHERE a IN (SELECT a FROM x1 WHERE (a%7)==0) 
  ORDER BY a DESC, b;
--#
SELECT 1 IN ('1');
--#
SELECT 1 IN ('1' COLLATE nocase);
--#
SELECT 1 IN (CAST('1' AS text));
--#
SELECT 1 IN (CAST('1' AS text) COLLATE nocase);
--#
CREATE TABLE t0(c0 INT UNIQUE);
--#
INSERT INTO t0(c0) VALUES (1);
--#
SELECT * FROM t0 WHERE '1' IN (t0.c0);
--#
INSERT INTO t0(c0) VALUES(2.0625E00);
--#
SELECT 1 FROM t0 WHERE c0 IN ('2.0625');
--#
SELECT c0 IN ('2.0625') FROM t0;
--#
SELECT c0 = ('2.0625') FROM t0;
--#
SELECT c0 = ('0.20625e+01') FROM t0;
--#
SELECT c0 IN ('2.0625',2,3) FROM t0;
--#
CREATE TABLE t0(c0 TEXT, c1 REAL, c2, PRIMARY KEY(c2, c0, c1));
--#
CREATE INDEX i0 ON t0(c1 IN (c0));
--#
INSERT INTO t0(c0, c2) VALUES (0, NULL) ON CONFLICT(c2, c1, c0) DO NOTHING;
--#
SELECT (1 IN (2 IS TRUE));
--#
SELECT COUNT(*) FROM t0 ORDER BY (t0.c0 IN ());
--#
CREATE TABLE t1(x INT PRIMARY KEY, y INT);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<8)
    INSERT INTO t1(x,y) SELECT x, x*100 FROM c;
--#
CREATE TABLE t2(a INT);
--#
INSERT INTO t2 VALUES(2),(4),(6);
--#
SELECT * FROM t1 WHERE x IN (SELECT a FROM t2);
--#
SELECT * FROM t1 WHERE x IN ((SELECT a FROM t2));
--#
SELECT * FROM t1 WHERE x IN (((SELECT a FROM t2)));
--#
SELECT * FROM t1 WHERE x IN ((((((SELECT a FROM t2))))));
--#
CREATE TABLE t4(a TEXT, b INT);
--#
INSERT INTO t4(a,b) VALUES('abc',0),('ABC',1),('def',2);
--#
CREATE INDEX t4x ON t4(a, +a COLLATE NOCASE);
--#
SELECT a0.a, group_concat(a1.a) AS b
    FROM t4 AS a0 JOIN t4 AS a1
   GROUP BY a0.a
  HAVING (SELECT sum( (a1.a == +a0.a COLLATE NOCASE) IN (SELECT b FROM t4)));
--#
SELECT a0.a, group_concat(a1.a) AS b
    FROM t4 AS a0 JOIN t4 AS a1
   GROUP BY a0.a
  HAVING (SELECT sum( (a1.a GLOB +a0.a COLLATE NOCASE) IN (SELECT b FROM t4)));
--#
CREATE VIEW t5 AS
    SELECT 1 AS b
     WHERE (SELECT count(0=NOT+a COLLATE NOCASE IN (SELECT 0))
              FROM t4
             GROUP BY a);
--#
CREATE TABLE t1(a int, b int);
--#
SELECT a FROM t1 WHERE b BETWEEN 10 AND 50 ORDER BY a
--#
SELECT a FROM t1 WHERE b NOT BETWEEN 10 AND 50 ORDER BY a
--#
SELECT a FROM t1 WHERE b BETWEEN a AND a*5 ORDER BY a
--#
SELECT a FROM t1 WHERE b NOT BETWEEN a AND a*5 ORDER BY a
--#
SELECT a FROM t1 WHERE b BETWEEN a AND a*5 OR b=512 ORDER BY a
--#
SELECT a+ 100*(a BETWEEN 1 and 3) FROM t1 ORDER BY b
--#
SELECT a FROM t1 WHERE b IN (8,12,16,24,32) ORDER BY a
--#
SELECT a FROM t1 WHERE b NOT IN (8,12,16,24,32) ORDER BY a
--#
SELECT a FROM t1 WHERE b IN (8,12,16,24,32) OR b=512 ORDER BY a
--#
SELECT a FROM t1 WHERE b NOT IN (8,12,16,24,32) OR b=512 ORDER BY a
--#
SELECT a+100*(b IN (8,16,24)) FROM t1 ORDER BY b
--#
SELECT a FROM t1 WHERE b IN (b+8,64)
--#
SELECT a FROM t1 WHERE b IN (max(5,10,b),20)
--#
SELECT a FROM t1 WHERE b IN (8*2,64/2) ORDER BY b
--#
SELECT a FROM t1 WHERE b IN (max(5,10),20)
--#
SELECT a FROM t1 WHERE min(0,b IN (a,30))
--#
SELECT a FROM t1 WHERE c IN (10,20)
--#
SELECT a FROM t1
    WHERE b IN (SELECT b FROM t1 WHERE a<5)
    ORDER BY a
--#
SELECT a FROM t1
    WHERE b IN (SELECT b FROM t1 WHERE a<5) OR b==512
    ORDER BY a
--#
SELECT a + 100*(b IN (SELECT b FROM t1 WHERE a<5)) FROM t1 ORDER BY b
--#
UPDATE t1 SET b=b*2 
    WHERE b IN (SELECT b FROM t1 WHERE a>8)
--#
SELECT b FROM t1 ORDER BY b
--#
DELETE FROM t1 WHERE b IN (SELECT b FROM t1 WHERE a>8)
--#
SELECT a FROM t1 ORDER BY a
--#
DELETE FROM t1 WHERE b NOT IN (SELECT b FROM t1 WHERE a>4)
--#
SELECT * FROM t1
    WHERE a IN (
       'Do','an','IN','with','a','constant','RHS','but','where','the',
       'has','many','elements','We','need','to','test','that',
       'collisions','hash','table','are','resolved','properly',
       'This','in-set','contains','thirty','one','entries','hello');
--#
CREATE TABLE ta(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO ta VALUES(1,1);
--#
INSERT INTO ta VALUES(2,2);
--#
INSERT INTO ta VALUES(3,3);
--#
INSERT INTO ta VALUES(4,4);
--#
INSERT INTO ta VALUES(6,6);
--#
INSERT INTO ta VALUES(8,8);
--#
INSERT INTO ta VALUES(10,
       'This is a key that is long enough to require a malloc in the VDBE');
--#
SELECT * FROM ta WHERE a<10;
--#
CREATE TABLE tb(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO tb VALUES(1,1);
--#
INSERT INTO tb VALUES(2,2);
--#
INSERT INTO tb VALUES(3,3);
--#
INSERT INTO tb VALUES(5,5);
--#
INSERT INTO tb VALUES(7,7);
--#
INSERT INTO tb VALUES(9,9);
--#
INSERT INTO tb VALUES(11,
       'This is a key that is long enough to require a malloc in the VDBE');
--#
SELECT * FROM tb WHERE a<10;
--#
SELECT a FROM ta WHERE b IN (SELECT a FROM tb);
--#
SELECT a FROM ta WHERE b NOT IN (SELECT a FROM tb);
--#
SELECT a FROM ta WHERE b IN (SELECT b FROM tb);
--#
SELECT a FROM ta WHERE b NOT IN (SELECT b FROM tb);
--#
SELECT a FROM ta WHERE a IN (SELECT a FROM tb);
--#
SELECT a FROM ta WHERE a NOT IN (SELECT a FROM tb);
--#
SELECT a FROM ta WHERE a IN (SELECT b FROM tb);
--#
SELECT a FROM ta WHERE a NOT IN (SELECT b FROM tb);
--#
SELECT a FROM t1 WHERE a IN ();
--#
SELECT a FROM t1 WHERE a IN (5);
--#
SELECT a FROM t1 WHERE a NOT IN () ORDER BY a;
--#
SELECT a FROM t1 WHERE a IN (5) AND b IN ();
--#
SELECT a FROM t1 WHERE a IN (5) AND b NOT IN ();
--#
SELECT a FROM ta WHERE a IN ();
--#
SELECT a FROM ta WHERE a NOT IN ();
--#
SELECT * FROM ta LEFT JOIN tb ON (ta.b=tb.b) WHERE ta.a IN ();
--#
SELECT b FROM t1 WHERE a IN ('hello','there')
--#
SELECT b FROM t1 WHERE a IN ("hello",'there')
--#
CREATE TABLE t4 AS SELECT a FROM tb;
--#
SELECT b FROM t1 WHERE a IN t4;
--#
SELECT b FROM t1 WHERE a NOT IN t4;
--#
CREATE TABLE t5(
      a INTEGER,
      CHECK( a IN (111,222,333) )
    );
--#
INSERT INTO t5 VALUES(111);
--#
CREATE TABLE t6(a,b NUMERIC);
--#
INSERT INTO t6 VALUES(1,2);
--#
INSERT INTO t6 VALUES(2,3);
--#
SELECT * FROM t6 WHERE b IN (2);
--#
SELECT * FROM t6 WHERE b IN ('2');
--#
SELECT * FROM t6 WHERE +b IN ('2');
--#
SELECT * FROM t6 WHERE a IN ('2');
--#
SELECT * FROM t6 WHERE a IN (2);
--#
SELECT * FROM t6 WHERE +a IN ('2');
--#
SELECT 
    1 IN (NULL, 1, 2),     -- The value 1 is a member of the set, return true.
    3 IN (NULL, 1, 2),     -- Ambiguous, return NULL.
    1 NOT IN (NULL, 1, 2), -- The value 1 is a member of the set, return false.
    3 NOT IN (NULL, 1, 2)  -- Ambiguous, return NULL.
--#
CREATE TABLE t7(a, b, c NOT NULL);
--#
INSERT INTO t7 VALUES(1,    1, 1);
--#
INSERT INTO t7 VALUES(2,    2, 2);
--#
INSERT INTO t7 VALUES(3,    3, 3);
--#
INSERT INTO t7 VALUES(NULL, 4, 4);
--#
INSERT INTO t7 VALUES(NULL, 5, 5);
--#
SELECT 2 IN (SELECT a FROM t7)
--#
SELECT 6 IN (SELECT a FROM t7)
--#
SELECT 2 IN (SELECT b FROM t7)
--#
SELECT 6 IN (SELECT b FROM t7)
--#
SELECT 2 IN (SELECT c FROM t7)
--#
SELECT 6 IN (SELECT c FROM t7)
--#
SELECT
      2 NOT IN (SELECT a FROM t7),
      6 NOT IN (SELECT a FROM t7),
      2 NOT IN (SELECT b FROM t7),
      6 NOT IN (SELECT b FROM t7),
      2 NOT IN (SELECT c FROM t7),
      6 NOT IN (SELECT c FROM t7)
--#
SELECT b IN (
      SELECT inside.a 
      FROM t7 AS inside 
      WHERE inside.b BETWEEN outside.b+1 AND outside.b+2
    )
    FROM t7 AS outside ORDER BY b;
--#
SELECT b NOT IN (
      SELECT inside.a 
      FROM t7 AS inside 
      WHERE inside.b BETWEEN outside.b+1 AND outside.b+2
    )
    FROM t7 AS outside ORDER BY b;
--#
CREATE INDEX i1 ON t7(a);
--#
CREATE INDEX i2 ON t7(b);
--#
CREATE INDEX i3 ON t7(c);
--#
SELECT
      2 IN (SELECT a FROM t7),
      6 IN (SELECT a FROM t7),
      2 IN (SELECT b FROM t7),
      6 IN (SELECT b FROM t7),
      2 IN (SELECT c FROM t7),
      6 IN (SELECT c FROM t7)
--#
CREATE TABLE a(id INTEGER);
--#
INSERT INTO a VALUES(1);
--#
INSERT INTO a VALUES(2);
--#
INSERT INTO a VALUES(3);
--#
CREATE TABLE b(id INTEGER);
--#
INSERT INTO b VALUES(NULL);
--#
INSERT INTO b VALUES(3);
--#
INSERT INTO b VALUES(4);
--#
INSERT INTO b VALUES(5);
--#
SELECT * FROM a WHERE id NOT IN (SELECT id FROM b);
--#
CREATE INDEX i5 ON b(id);
--#
SELECT b FROM t1 WHERE a NOT IN tb;
--#
INSERT INTO t5 VALUES(4);
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 UNION ALL SELECT a, b FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 UNION SELECT a, b FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 EXCEPT SELECT a, b FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 INTERSECT SELECT a, b FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 UNION ALL SELECT a FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 UNION SELECT a FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 EXCEPT SELECT a FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a, b FROM t3 INTERSECT SELECT a FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a FROM t3 UNION ALL SELECT a, b FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a FROM t3 UNION SELECT a, b FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a FROM t3 EXCEPT SELECT a, b FROM t2
    );
--#
SELECT * FROM t2 WHERE a IN (
      SELECT a FROM t3 INTERSECT SELECT a, b FROM t2
    );
--#
SELECT 0 WHERE (SELECT 0,0) OR (0 IN (1,2));
--#
CREATE TABLE a(i INTEGER PRIMARY KEY, a);
--#
INSERT INTO a VALUES(4000, '')
--#
CREATE TABLE t1(w int, x int, y int);
--#
CREATE TABLE t2(p int, q int, r int, s int);
--#
select max(y) from t1
--#
SELECT rowid 
    FROM t1 
    WHERE rowid IN (SELECT rowid FROM t1 WHERE rowid IN (1, 2));
--#
select rowid from t1 where rowid IN (-1,2,4)
--#
SELECT rowid FROM t1 WHERE rowid IN 
       (select rowid from t1 where rowid IN (-1,2,4))
--#
CREATE TABLE t1(a BLOB, b NUMBER ,c TEXT);
--#
CREATE UNIQUE INDEX t1_i1 ON t1(a);        /* no affinity */
--#
CREATE UNIQUE INDEX t1_i2 ON t1(b);        /* numeric affinity */
--#
CREATE UNIQUE INDEX t1_i3 ON t1(c);        /* text affinity */
--#
CREATE TABLE t2(x BLOB, y NUMBER, z TEXT);
--#
CREATE UNIQUE INDEX t2_i1 ON t2(x);        /* no affinity */
--#
CREATE UNIQUE INDEX t2_i2 ON t2(y);        /* numeric affinity */
--#
CREATE UNIQUE INDEX t2_i3 ON t2(z);        /* text affinity */
--#
INSERT INTO t1 VALUES(1, 1, 1);
--#
INSERT INTO t2 VALUES('1', '1', '1');
--#
CREATE UNIQUE INDEX t3_i ON t3(b, a);
--#
INSERT INTO t3 VALUES(1, 'numeric', 2);
--#
INSERT INTO t3 VALUES(2, 'text', 2);
--#
INSERT INTO t3 VALUES(3, 'real', 2);
--#
INSERT INTO t3 VALUES(4, 'none', 2);
--#
CREATE UNIQUE INDEX t3_i2 ON t3(b)
--#
DROP INDEX t3_i2
--#
CREATE TABLE Folders(
      folderid INTEGER PRIMARY KEY, 
      parentid INTEGER, 
      rootid INTEGER, 
      path VARCHAR(255)
    );
--#
DELETE FROM Folders WHERE folderid IN
    (SELECT folderid FROM Folder WHERE path LIKE 'C:\MP3\Albums\' || '%');
--#
SELECT * FROM t3 WHERE x=10 AND y IN (10);
--#
SELECT * FROM t3 WHERE x IN (10) AND y=10;
--#
SELECT * FROM t3 WHERE x IN (10) AND y IN (10);
--#
SELECT * FROM t3 WHERE x=1 AND y NOT IN (10);
--#
SELECT * FROM t3 WHERE x  NOT IN (10) AND y=1;
--#
SELECT * FROM t3 WHERE x NOT IN (10) AND y NOT IN (10);
--#
DROP INDEX t3i1;
--#
CREATE UNIQUE INDEX t3xy ON t3(x,y);
--#
SELECT *, '|' FROM t3 A, t3 B
   WHERE A.x=10 AND A.y IN (10)
     AND B.x=1 AND B.y IN (1);
--#
EXPLAIN QUERY PLAN
  SELECT *, '|' FROM t3 A, t3 B
   WHERE A.x=10 AND A.y IN (10)
     AND B.x=1 AND B.y IN (1);
--#
SELECT *, '|' FROM t3 A, t3 B
   WHERE A.x IN (10) AND A.y=10
     AND B.x IN (1) AND B.y=1;
--#
EXPLAIN QUERY PLAN
  SELECT *, '|' FROM t3 A, t3 B
   WHERE A.x IN (10) AND A.y=10
     AND B.x IN (1) AND B.y=1;
--#
SELECT * FROM t3 WHERE x IN (10,11);
--#
EXPLAIN
  SELECT * FROM t3 WHERE x IN (10,11);
--#
SELECT * FROM t3 WHERE x IN (10);
--#
SELECT * FROM t3 WHERE x NOT IN (10,11,99999);
--#
EXPLAIN
  SELECT * FROM t3 WHERE x NOT IN (10,11,99999);
--#
SELECT * FROM t3 WHERE x NOT IN (10);
--#
EXPLAIN
  SELECT * FROM t3 WHERE x NOT IN (10);
--#
CREATE TABLE t4a(a TEXT, b TEXT COLLATE nocase, c);
--#
INSERT INTO t4a VALUES('ABC','abc',1);
--#
INSERT INTO t4a VALUES('def','xyz',2);
--#
INSERT INTO t4a VALUES('ghi','ghi',3);
--#
SELECT c FROM t4a WHERE a=b ORDER BY c;
--#
SELECT c FROM t4a WHERE b=a ORDER BY c;
--#
SELECT c FROM t4a WHERE (a||'')=b ORDER BY c;
--#
SELECT c FROM t4a WHERE (a||'')=(b||'') ORDER BY c;
--#
SELECT c FROM t4a WHERE a IN (b) ORDER BY c;
--#
SELECT c FROM t4a WHERE (a||'') IN (b) ORDER BY c;
--#
CREATE TABLE t4b(a TEXT, b NUMERIC, c);
--#
INSERT INTO t4b VALUES('1.0',1,4);
--#
SELECT c FROM t4b WHERE a=b;
--#
SELECT c FROM t4b WHERE b=a;
--#
SELECT c FROM t4b WHERE +a=b;
--#
SELECT c FROM t4b WHERE a=+b;
--#
SELECT c FROM t4b WHERE +b=a;
--#
SELECT c FROM t4b WHERE b=+a;
--#
SELECT c FROM t4b WHERE a IN (b);
--#
SELECT c FROM t4b WHERE b IN (a);
--#
SELECT c FROM t4b WHERE +b IN (a);
--#
CREATE TABLE t5(c INTEGER PRIMARY KEY, d TEXT COLLATE nocase);
--#
INSERT INTO t5 VALUES(17, 'fuzz');
--#
SELECT 1 FROM t5 WHERE 'fuzz' IN (d);  -- match
--#
SELECT 2 FROM t5 WHERE 'FUZZ' IN (d);  -- no match
--#
SELECT 3 FROM t5 WHERE d IN ('fuzz');  -- match
--#
SELECT 4 FROM t5 WHERE d IN ('FUZZ');  -- match
--#
CREATE TABLE t6a(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO t6a VALUES(1,2),(3,4),(5,6);
--#
CREATE TABLE t6b(c INTEGER PRIMARY KEY, d);
--#
INSERT INTO t6b VALUES(4,44),(5,55),(6,66);
--#
SELECT * FROM t6a, t6b WHERE a=3 AND b IN (c);
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t6a, t6b WHERE a=3 AND b IN (c);
--#
SELECT * FROM t6a, t6b WHERE a=3 AND c IN (b);
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t6a, t6b WHERE a=3 AND c IN (b);
--#
CREATE TABLE t2(d, e);
--#
CREATE INDEX t1bc ON t1(c, b);
--#
INSERT INTO t2(e) VALUES(1);
--#
INSERT INTO t1 VALUES(NULL, NULL, NULL);
--#
SELECT * FROM t2 LEFT JOIN t1 ON c = d AND b IN (10,10,10);
--#
CREATE VIRTUAL TABLE t1 USING rtree(a, b, c);
--#
CREATE TABLE t2(d INTEGER, e INT);
--#
SELECT * FROM t2 LEFT JOIN t1 ON c IN (d) AND b IN (10,10,10);
--#
CREATE UNIQUE INDEX t1y ON t1(y);
--#
INSERT INTO t1 VALUES(111, 'AAA'),(222, 'BBB'),(333, 'CCC');
--#
CREATE TABLE t2(z);
--#
INSERT INTO t2 VALUES('BBB'),('AAA');
--#
INSERT INTO sqlite_stat1 VALUES('t1', 't1y','100 1');
--#
SELECT t1.x FROM t2 CROSS JOIN t1 WHERE t2.z = t1.y;
--#
SELECT t1.x FROM t2 CROSS JOIN t1 WHERE t2.z = t1.y AND +t1.x IN (111, 222);
--#
SELECT t1.x FROM t2 CROSS JOIN t1 WHERE t2.z = t1.y AND t1.x IN (111, 222);
--#
CREATE TABLE node(node_id INTEGER PRIMARY KEY);
--#
CREATE TABLE edge(node_from INT, node_to INT);
--#
CREATE TABLE sub_nodes(node_id INTEGER PRIMARY KEY);
--#
CREATE INDEX edge_from_to ON edge(node_from,node_to);
--#
CREATE INDEX edge_to_from ON edge(node_to,node_from);
--#
INSERT INTO sqlite_stat1 VALUES
    ('sub_nodes',NULL,'1000000'),
    ('edge','edge_to_from','20000000 2 2'),
    ('edge','edge_from_to','20000000 2 2'),
    ('node',NULL,'10000000');
--#
CREATE TABLE t1(a,b,c,d,PRIMARY KEY(a,b,c)) WITHOUT ROWID;
--#
INSERT INTO t1(a,b,c,d) VALUES
    (0,-2,2,3),
    (0,2,3,4),
    (0,5,8,10),
    (1,7,11,13);
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1','10 3 2 1');
--#
PRAGMA reverse_unordered_selects(1);
--#
SELECT d FROM t1 WHERE 0=a AND b IN (-17,-4,-3,1,5,25,7798);
--#
CREATE TABLE t1(a TEXT, b INT, c INT, d INT);
--#
INSERT INTO t1 VALUES('abc',123,4,5);
--#
INSERT INTO t1 VALUES('xyz',1,'abcdefxyz',99);
--#
CREATE INDEX t1abc ON t1(b,b,c);
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1abc','10000 5 00 2003 10');
--#
SELECT * FROM t1
   WHERE b IN (345, (SELECT 1 FROM t1 
                      WHERE b IN (coalesce(1,random()))
                        AND c GLOB 'abc*xyz'))
     AND c BETWEEN 'abc' AND 'xyz';
--#
EXPLAIN SELECT * FROM t1
   WHERE b IN (345, (SELECT 1 FROM t1 
                      WHERE b IN (coalesce(1,random()))
                        AND c GLOB 'abc*xyz'))
     AND c BETWEEN 'abc' AND 'xyz';
--#
CREATE INDEX t1bca on t1(b,c,a);
--#
INSERT INTO t1 VALUES(56,1119,1115);
--#
INSERT INTO t1 VALUES(57,1147,1137);
--#
INSERT INTO t1 VALUES(100,1050,1023);
--#
INSERT INTO t1 VALUES(101,1050,1023);
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1abc','358677 2 2 1');
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1bca','358677 4 2 1');
--#
SELECT * FROM t1 NOT INDEXED
   WHERE (b = 1137 AND c IN (97, 98))
      OR (b = 1119 AND c IN (1115, 1023));
--#
SELECT * FROM t1
   WHERE (b = 1137 AND c IN (97, 98))
      OR (b = 1119 AND c IN (1115, 1023));
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY, a INT, b INT, c INT);
--#
INSERT INTO t1 VALUES(10,1,2,5);
--#
INSERT INTO t1 VALUES(20,1,3,5);
--#
INSERT INTO t1 VALUES(30,1,2,4);
--#
INSERT INTO t1 VALUES(40,1,3,4);
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1x','84000 3 2 1');
--#
CREATE INDEX t1x ON t1(a,b,c);
--#
SELECT * FROM t1
   WHERE a=1
     AND b IN (2,3)
     AND c BETWEEN 4 AND 5
   ORDER BY +id;
--#
SELECT * FROM t1 WHERE a IN ('aaa', 'bbb', 'ccc');
--#
INSERT INTO t1 VALUES('aaa', 1);
--#
INSERT INTO t1 VALUES('ddd', 2);
--#
INSERT INTO t1 VALUES('ccc', 3);
--#
INSERT INTO t1 VALUES('eee', 4);
--#
SELECT b FROM t1 WHERE a IN ('aaa', 'bbb', 'ccc');
--#
SELECT a FROM t1 WHERE rowid IN (1, 3);
--#
SELECT a FROM t1 WHERE rowid IN ();
--#
SELECT a FROM t1 WHERE a IN ('ddd');
--#
INSERT INTO t2 VALUES(-1, '-one');
--#
INSERT INTO t2 VALUES(2, 'two');
--#
INSERT INTO t2 VALUES(3, 'three');
--#
SELECT b FROM t2 WHERE a IN (0, 2)
--#
SELECT b FROM t2 WHERE a IN (2, 0)
--#
SELECT b FROM t2 WHERE a IN (2, -1)
--#
SELECT b FROM t2 WHERE a IN (NULL, 3)
--#
SELECT b FROM t2 WHERE a IN (1.0, 2.1)
--#
SELECT b FROM t2 WHERE a IN ('1', '2')
--#
SELECT b FROM t2 WHERE a IN ('', '0.0.0', '2')
--#
CREATE TABLE t1(x, id);
--#
CREATE TABLE t2(x, id);
--#
INSERT INTO t1 VALUES(0, NULL);
--#
INSERT INTO t1 VALUES(3, 5);
--#
INSERT INTO t1 VALUES(4, 6);
--#
INSERT INTO t2 VALUES(0, NULL);
--#
INSERT INTO t2 VALUES(4, 1);
--#
SELECT x FROM t1 WHERE id IN () AND x IN (SELECT x FROM t2 WHERE id=1)
--#
CREATE INDEX t3i1 ON t3(x, y);
--#
INSERT INTO t3 VALUES(10, 10, 10);
--#
SELECT * FROM t3 WHERE x IN ()
--#
SELECT * FROM t3 WHERE x = 10 AND y IN ()
--#
SELECT * FROM t3 WHERE x IN () AND y = 10
--#
SELECT * FROM t3 WHERE x IN () OR x = 10
--#
SELECT * FROM t3 WHERE y IN ()
--#
SELECT x IN() AS a FROM t3 WHERE a
--#
SELECT x IN() AS a FROM t3 WHERE NOT a
--#
SELECT * FROM t3 WHERE oid IN ()
--#
SELECT * FROM t3 WHERE x IN (1, 2) OR y IN ()
--#
SELECT * FROM t3 WHERE x IN (1, 2) AND y IN ()
--#
CREATE TABLE t1(a COLLATE nocase);
--#
INSERT INTO t1 VALUES('ONE');
--#
SELECT count(*) FROM t1 WHERE a COLLATE BINARY IN (SELECT DISTINCT a FROM t1)
--#
INSERT INTO t3 VALUES(2, 4);
--#
INSERT INTO t3 VALUES(2, 5);
--#
INSERT INTO t3 VALUES(2, 6);
--#
INSERT INTO t3 VALUES(3, 7);
--#
INSERT INTO t3 VALUES(3, 8);
--#
INSERT INTO t3 VALUES(3, 9);
--#
SELECT count(*) FROM t3 WHERE b IN (SELECT DISTINCT a FROM t3 LIMIT 5);
--#
SELECT count(*) FROM t3 WHERE b IN (SELECT          a FROM t3 LIMIT 5);
--#
CREATE TABLE x2(b);
--#
INSERT INTO x1 VALUES(1), (1), (2);
--#
INSERT INTO x2 VALUES(1), (2);
--#
SELECT count(*) FROM x2 WHERE b IN (SELECT DISTINCT a FROM x1 LIMIT 2);
--#
CREATE TABLE y2(c);
--#
INSERT INTO y1 VALUES(1,     'one');
--#
INSERT INTO y1 VALUES('two', 'two');
--#
INSERT INTO y1 VALUES(3,     'three');
--#
INSERT INTO y2 VALUES('one');
--#
INSERT INTO y2 VALUES('two');
--#
INSERT INTO y2 VALUES('three');
--#
SELECT a FROM y1 WHERE b NOT IN (SELECT a FROM y2);
--#
SELECT a FROM y1 WHERE b IN (SELECT a FROM y2);
--#
CREATE INDEX y2c ON y2(c);
--#
CREATE TABLE n1(a INTEGER PRIMARY KEY, b VARCHAR(500));
--#
CREATE UNIQUE INDEX n1a ON n1(a);
--#
SELECT count(*) FROM n1 WHERE a IN (1, 2, 3)
--#
SELECT count(*) FROM n1 WHERE a IN (SELECT +a FROM n1)
--#
INSERT INTO n1 VALUES(1, NULL), (2, NULL), (3, NULL);
--#
CREATE TABLE t9(a INTEGER PRIMARY KEY);
--#
INSERT INTO t9 VALUES (44), (45);
--#
SELECT * FROM t9 WHERE a IN (44, 45, 44, 45)
--#
CREATE VIEW v0(c0) AS SELECT LOWER(CAST('1e500' AS TEXT)) FROM t0;
--#
INSERT INTO t0(c0) VALUES (NULL);
--#
SELECT lower('1e500') FROM t0 WHERE rowid NOT IN (0, 0, lower('1e500'));
--#
SELECT lower('1e500') FROM t0 WHERE rowid != lower('1e500');
--#
CREATE TABLE t1(a, b TEXT COLLATE NOCASE);
--#
INSERT INTO t1 VALUES('ghi', 'jkl');
--#
SELECT rowid FROM t1 WHERE (a, b) IN ( VALUES('abc', 'def'), ('ghi', 'JKL') );
--#
CREATE INDEX i1 ON t1(a, b COLLATE BINARY);
--#
CREATE TABLE t1x(x INTEGER PRIMARY KEY);
--#
INSERT INTO t1x VALUES(1),(3),(5),(7),(9);
--#
CREATE TABLE t1y(y INTEGER UNIQUE);
--#
INSERT INTO t1y VALUES(2),(4),(6),(8);
--#
CREATE TABLE t1z(z TEXT UNIQUE);
--#
INSERT INTO t1z VALUES('a'),('c'),('e'),('g');
--#
CREATE TABLE t2(a INTEGER, b INTEGER, c TEXT, d TEXT);
--#
INSERT INTO t2 VALUES(1,2,'a','12a'),(1,2,'b','12b'),
                         (2,3,'g','23g'),(3,5,'c','35c'),
                         (4,6,'h','46h'),(5,6,'e','56e');
--#
CREATE TABLE t3x AS SELECT x FROM t1x;
--#
CREATE TABLE t3y AS SELECT y FROM t1y;
--#
CREATE TABLE t3z AS SELECT z FROM t1z;
--#
SELECT d FROM t2 WHERE a IN t1x AND b IN t1y AND c IN t1z ORDER BY c;
--#
SELECT d FROM t2 WHERE a IN t1y AND b IN t1x AND c IN t1z ORDER BY d;
--#
SELECT d FROM t2 WHERE a IN t3x AND b IN t3y AND c IN t3z ORDER BY d;
--#
CREATE INDEX t2abc ON t2(a,b,c);
--#
SELECT d FROM t2 WHERE a IN t1x AND b IN t1y AND c IN t1z ORDER BY d;
--#
DROP INDEX t2abc;
--#
CREATE INDEX t2ab ON t2(a,b);
--#
DROP INDEX t2ab;
--#
CREATE INDEX t2abcd ON t2(a,b,c,d);
--#
DROP INDEX t2abcd;
--#
CREATE INDEX t2cbad ON t2(c,b,a,d);
--#
EXPLAIN SELECT d FROM t2 WHERE a IN t1x AND b IN t1y AND c IN t1z
--#
EXPLAIN SELECT d FROM t2 WHERE a IN t3x AND b IN t1y AND c IN t1z
--#
EXPLAIN SELECT d FROM t2 WHERE a IN t1x AND b IN t3y AND c IN t1z
--#
EXPLAIN SELECT d FROM t2 WHERE a IN t1x AND b IN t1y AND c IN t3z
--#
SELECT d FROM t1
  WHERE a=100
    AND b IN (200,201,202,204)
    AND c IN (300,302,301,305)
  ORDER BY +d;
--#
CREATE TABLE t2(e INT UNIQUE, f TEXT);
--#
SELECT d, f FROM t1 LEFT JOIN t2 ON (e=d)
  WHERE a=100
    AND b IN (200,201,202,204)
    AND c IN (300,302,301,305)
  ORDER BY +d;
--#
INSERT INTO t1 VALUES(0);
--#
CREATE TABLE t2(b, c, d);
--#
INSERT INTO t2(b,c,d) VALUES(4,5,3),(4,5,4),(4,5,8);
--#
CREATE INDEX t2bcd ON t2(b, c, d);
--#
SELECT * FROM t1 LEFT JOIN t2 ON b=NULL AND c=5 AND d IN (2,3,4);
--#
CREATE TABLE v0(v1);
--#
CREATE TABLE v3(v5, v4);
--#
INSERT INTO v0 VALUES(0);
--#
CREATE INDEX v9 ON v3(v4, v4, v5);
--#
SELECT quote(v5) FROM v0 LEFT JOIN v3 ON v4 = NULL AND v5 IN(0);
--#
INSERT INTO t1 VALUES(null,10),(0,10),(10,10);
--#
SELECT quote(a), quote(b), '|' FROM t1 WHERE b in (SELECT a FROM t1) AND a=0;
--#
INSERT INTO t2(x) VALUES(NULL),(0),(10);
--#
SELECT quote(x), quote(a), quote(b), 'x'
    FROM t2 LEFT JOIN t1 ON a=x AND b in (null,0,10);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
      INSERT INTO t1(a,b,c,d)
        SELECT 100, 200+x/2, 300+x/5, x FROM c;
--#
UPDATE sqlite_stat1 SET stat='1000000 500000 500 50';
--#
SELECT d FROM t1
     WHERE a=99
       AND b IN (200,205,201,204)
       AND c IN (304,302,309,308);
--#
EXPLAIN
    SELECT d FROM t1
      WHERE a IN (98,99,100,101)
        AND b=200 AND c=300;
--#
CREATE TABLE t1(a, b, c PRIMARY KEY);
--#
CREATE TABLE t1(a TEXT PRIMARY KEY, b TEXT) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES('1', 'one');
--#
INSERT INTO t1 VALUES('2', NULL);
--#
INSERT INTO t1 VALUES('3', 'three');
--#
SELECT b FROM t1 WHERE a IN (1,2,3) ORDER BY b ASC NULLS LAST;
--#
INSERT INTO x1 VALUES(1), (2), (3);
--#
INSERT INTO x2 VALUES(4), (5), (6);
--#
CREATE TABLE t1(u);
--#
INSERT INTO t1 VALUES(1), (2), (3), (4), (5), (6);
--#
CREATE VIEW v1 AS SELECT u FROM t1 WHERE u IN (
    SELECT a FROM x1
  );
--#
CREATE VIEW v2 AS SELECT u FROM t1 WHERE u IN (
    SELECT b FROM x2
  );
--#
SELECT * FROM v2
  UNION ALL
  SELECT * FROM v1
--#
WITH w1 AS (
    SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3
  ),
  w2 AS (
    SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
  )
  SELECT * FROM v1 WHERE u IN w1
  UNION ALL
  SELECT * FROM v2 WHERE u IN w2
--#
CREATE TABLE t1 (a int UNIQUE);
--#
CREATE TABLE t2 (b int UNIQUE);
--#
INSERT INTO t1 VALUES (1);
--#
INSERT INTO t2 VALUES (1), (2);
--#
SELECT t1.a, t2.b FROM t1, t2 WHERE (t1.a, t2.b) = (1, 1);
--#
SELECT t1.a, t2.b FROM t1, t2 WHERE (t1.a, t2.b) IN ((1, 1));
--#
SELECT t1.a, t2.b FROM t1, t2 WHERE (t1.a, t2.b) = (1, 2);
--#
SELECT t1.a, t2.b FROM t1, t2 WHERE (t1.a, t2.b) IN ((1, 2));
--#
INSERT INTO t1 VALUES(1,x'1111');
--#
CREATE TABLE t3(d);
--#
CREATE TRIGGER t1tr UPDATE ON t1 BEGIN
    UPDATE t1 SET b=x'2222' FROM t2;
    UPDATE t1
       SET b = (SELECT a IN (SELECT a
                               FROM t1
                              WHERE (b,a) IN (SELECT rowid, d
                                                FROM t3
                                             )
                            )
                  FROM t1 NATURAL RIGHT JOIN t1
               );
  END;
--#
UPDATE t1 SET b=x'3333';
--#
SELECT quote(b) FROM t1;
--#
SELECT rootpage, tbl_name FROM sqlite_schema
--#
CREATE TABLE blobs(k PRIMARY KEY, v BLOB);
--#
INSERT INTO blobs VALUES('one', X'0102030405060708090A');
--#
INSERT INTO blobs VALUES('two', X'0A090807060504030201');
--#
SELECT v FROM blobs WHERE rowid = 1;
--#
SELECT i FROM blobs
--#
INSERT INTO blobs(k, v, i) VALUES(123, 567.765, NULL);
--#
INSERT INTO blobs(k, v, i) VALUES(X'010203040506070809', 'hello', 'world');
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY, b);
--#
CREATE VIEW blobs_view AS SELECT k, v, i FROM blobs
--#
CREATE VIRTUAL TABLE blobs_echo USING echo(blobs)
--#
INSERT INTO blobs(k, v, i) VALUES('a', 'different', 'connection');
--#
SELECT rowid FROM blobs ORDER BY rowid
--#
SELECT * FROM blobs WHERE rowid = 4;
--#
DROP TABLE blobs;
--#
CREATE TABLE t1 (a, b, c, d BLOB);
--#
INSERT INTO t1(a, b, c, d) VALUES(1, 2, 3, 4);
--#
UPDATE t1 SET d = zeroblob(10000);
--#
UPDATE t1 SET d = 15;
--#
SELECT d FROM t1;
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b);        -- root@page4
--#
SELECT rootpage FROM sqlite_master;
--#
DELETE FROM t1 WHERE a = 123;
--#
PRAGMA INCREMENTAL_VACUUM(0);
--#
INSERT INTO t1 VALUES(314159, 'sqlite')
--#
SELECT b FROM t1 WHERE a = 314159
--#
CREATE TABLE blobs(id INTEGER PRIMARY KEY, data BLOB);
--#
INSERT INTO blobs VALUES(NULL, zeroblob(5000));
--#
INSERT INTO blobs VALUES(5, zeroblob(10240));
--#
INSERT INTO t1 VALUES(1, 'abcde');
--#
PRAGMA read_uncommitted=1
--#
INSERT INTO t1 VALUES(1, zeroblob(100));
--#
CREATE TABLE t3(a INTEGER UNIQUE, b TEXT);
--#
INSERT INTO t3 VALUES(1, 'aaaaaaaaaaaaaaaaaaaa');
--#
INSERT INTO t3 VALUES(2, 'bbbbbbbbbbbbbbbbbbbb');
--#
INSERT INTO t3 VALUES(3, 'cccccccccccccccccccc');
--#
INSERT INTO t3 VALUES(4, 'dddddddddddddddddddd');
--#
INSERT INTO t3 VALUES(5, 'eeeeeeeeeeeeeeeeeeee');
--#
INSERT INTO t1 VALUES(2, 'fghij')
--#
INSERT INTO t1 VALUES(3, 'klmno')
--#
INSERT INTO t1 VALUES(4, 'pqrst')
--#
UPDATE t3 SET a = 6 WHERE a > 3
--#
UPDATE t3 SET a = 6 WHERE a = 3 OR a = 5
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY, data BLOB);
--#
UPDATE t1 SET data = data || '' WHERE id = 3
--#
DELETE FROM t1 WHERE id = 14
--#
UPDATE t1 SET id = 102 WHERE id = 15
--#
INSERT OR REPLACE INTO t1 VALUES(92, zeroblob(1000))
--#
UPDATE OR REPLACE t1 SET id = 65 WHERE id = 35
--#
INSERT INTO t1 SELECT NULL, data FROM t1
--#
DELETE FROM t1 WHERE id >=1 AND id <= 25
--#
CREATE TABLE t2(B BLOB);
--#
INSERT INTO t2 VALUES(zeroblob(10 * 1024 * 1024));
--#
SELECT rowid FROM t2
--#
CREATE TABLE blobs(k INTEGER PRIMARY KEY, v BLOB);
--#
INSERT INTO blobs VALUES(1, zeroblob(100));
--#
INSERT INTO blobs VALUES(2, zeroblob(100));
--#
INSERT INTO blobs VALUES(3, 42);
--#
INSERT INTO blobs VALUES(4, 54.4);
--#
INSERT INTO blobs VALUES(5, NULL);
--#
CREATE TABLE aux.t1(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO t1 VALUES(4, 'hello');
--#
INSERT INTO aux.t1 VALUES(4, 'world');
--#
UPDATE blobs SET v = '123456789012345678901234567890' WHERE k = 1
--#
INSERT INTO ft VALUES('rules to open a column to which');
--#
CREATE VIEW v1 AS SELECT * FROM blobs
--#
INSERT INTO t1 VALUES(zeroblob(100), zeroblob(100));
--#
CREATE TABLE c1(a, b REFERENCES p1);
--#
INSERT INTO p1 VALUES(zeroblob(100));
--#
INSERT INTO c1 VALUES(zeroblob(100), zeroblob(100));
--#
PRAGMA foreign_keys = 0
--#
CREATE TABLE t2(x)
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO t2 VALUES(456, '0123456789');
--#
CREATE TABLE t1(k INTEGER PRIMARY KEY, v);
--#
DELETE FROM t1 WHERE k=10
--#
DELETE FROM t1 WHERE k=9
--#
DELETE FROM t1 WHERE k=19
--#
CREATE TABLE blob(x INTEGER PRIMARY KEY, v BLOB);
--#
INSERT INTO blob VALUES(1, 'hello world');
--#
INSERT INTO blob VALUES(2, 'world hello');
--#
INSERT INTO blob SELECT NULL, v FROM blob;
--#
WITH data(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM data
  )
  INSERT INTO t1 SELECT i, randomblob(600) FROM data LIMIT 20;
--#
INSERT INTO t3 VALUES(1), (2), (3), (4);
--#
INSERT INTO t2 VALUES( randomblob(1000) );
--#
PRAGMA mmap_size = 1000000;
--#
PRAGMA incremental_vacuum = 1000;
--#
PRAGMA incremental_vacuum(10);
--#
pragma auto_vacuum;
--#
pragma auto_vacuum = 'full';
--#
pragma auto_vacuum = 'incremental';
--#
pragma auto_vacuum = 'invalid';
--#
pragma auto_vacuum = 1;
--#
pragma auto_vacuum = '2';
--#
pragma auto_vacuum = 5;
--#
pragma auto_vacuum = 'none';
--#
INSERT INTO tbl2 VALUES('hello world');
--#
DROP TABLE tbl1;
--#
PRAGMA incremental_vacuum;           -- Vacuum up the two pages.
--#
CREATE TABLE tbl2(b);                -- Use one free page as a table root.
--#
INSERT INTO tbl2 VALUES('a nice string');
--#
PRAGMA auto_vacuum = 'none'
--#
PRAGMA auto_vacuum = 'incremental'
--#
DROP TABLE IF EXISTS tbl1;
--#
DROP TABLE IF EXISTS tbl2;
--#
INSERT INTO tbl2 SELECT * FROM tbl1;
--#
PRAGMA incremental_vacuum(50);
--#
PRAGMA auto_vacuum = 'incremental';
--#
INSERT INTO t2 VALUES(randstr(500,500),randstr(500,500),randstr(500,500));
--#
INSERT INTO t1 SELECT a||a, b||b, c||c FROM t1;
--#
PRAGMA synchronous = 'OFF';
--#
UPDATE t1 SET a = a, b = b, c = c;
--#
PRAGMA incremental_vacuum(1);
--#
PRAGMA incremental_vacuum(5);
--#
PRAGMA incremental_vacuum('1');
--#
PRAGMA incremental_vacuum("+3");
--#
PRAGMA incremental_vacuum = 1;
--#
PRAGMA incremental_vacuum(2147483649);
--#
INSERT INTO t1 VALUES(hex(randomblob(1000)));
--#
PRAGMA incremental_vacuum=-1;
--#
PRAGMA auto_vacuum = 'full';
--#
BEGIN EXCLUSIVE;
--#
PRAGMA auto_vacuum = none;
--#
PRAGMA default_cache_size = 1024;
--#
INSERT INTO t2 SELECT * FROM t1
--#
pragma incremental_vacuum(10)
--#
SELECT a FROM tbl2
--#
PRAGMA incremental_vacuum
--#
INSERT INTO tbl1 VALUES('hello', 'world');
--#
SELECT a FROM t3
--#
INSERT INTO t1 VALUES(randomblob(400));
--#
DELETE FROM t1 WHERE oid>512;
--#
PRAGMA auto_vacuum=incremental;
--#
INSERT INTO t1 VALUES(zeroblob(30000));
--#
PRAGMA incremental_vacuum(1000);
--#
ATTACH DATABASE 'test2.db' AS aux;
--#
PRAGMA aux.auto_vacuum=incremental;
--#
INSERT INTO t2 VALUES(zeroblob(30000));
--#
PRAGMA aux.incremental_vacuum(1)
--#
PRAGMA aux.incremental_vacuum(5)
--#
PRAGMA main.incremental_vacuum(5)
--#
PRAGMA aux.incremental_vacuum
--#
PRAGMA incremental_vacuum(1)
--#
INSERT INTO abc VALUES(randstr(1500,1500));
--#
PRAGMA cache_size = 5;
--#
CREATE TABLE a(i integer, b blob);
--#
DELETE FROM a WHERE oid
--#
pragma freelist_count
--#
pragma incremental_vacuum(5)
--#
INSERT INTO abc VALUES(randstr(1500,1500))
--#
CREATE TABLE abc(a, UNIQUE(a));
--#
INSERT INTO a VALUES(1, randstr(1500,1500));
--#
INSERT INTO a VALUES(2, randstr(1500,1500));
--#
CREATE UNIQUE INDEX IF NOT EXISTS x1 ON t1(b==0);
--#
CREATE INDEX IF NOT EXISTS x2 ON t1(a || 0) WHERE b;
--#
INSERT INTO t1(a,b) VALUES('a',1),('a',0);
--#
SELECT a, b, '|' FROM t1;
--#
CREATE TABLE t1(a TEXT, b REAL);
--#
CREATE UNIQUE INDEX t1x1 ON t1(a GLOB b);
--#
INSERT INTO t1(a,b) VALUES('0.0','1'),('1.0','1');
--#
CREATE UNIQUE INDEX index_0 ON t1(TYPEOF(a));
--#
INSERT OR IGNORE INTO t1(a) VALUES (0.1),(FALSE);
--#
CREATE TABLE test1(f1 int, f2 int, f3 int)
--#
CREATE INDEX index1 ON test1(f1)
--#
SELECT name FROM sqlite_master WHERE type!='meta' ORDER BY name
--#
SELECT name, sql, tbl_name, type FROM sqlite_master 
           WHERE name='index1'
--#
CREATE INDEX index1 ON test1(f4)
--#
CREATE INDEX index1 ON test1(f1, f2, f4, f3)
--#
CREATE TABLE test1(f1 int, f2 int, f3 int, f4 int, f5 int)
--#
SELECT name FROM sqlite_master 
           WHERE type='index' AND tbl_name='test1'
           ORDER BY name
--#
CREATE TABLE test1(cnt int, power int)
--#
CREATE INDEX index9 ON test1(cnt)
--#
CREATE INDEX indext ON test1(power)
--#
SELECT cnt FROM test1 WHERE power=4
--#
SELECT cnt FROM test1 WHERE power=1024
--#
SELECT power FROM test1 WHERE cnt=6
--#
DROP INDEX indext
--#
CREATE INDEX indext ON test1(cnt)
--#
DROP INDEX index9
--#
CREATE INDEX index1 ON sqlite_master(name)
--#
SELECT name FROM sqlite_master WHERE type!='meta'
--#
CREATE TABLE test1(f1 int, f2 int)
--#
CREATE TABLE test2(g1 real, g2 real)
--#
CREATE INDEX index1 ON test2(g1)
--#
CREATE INDEX test1 ON test2(g1)
--#
DROP TABLE test2
--#
CREATE TABLE test1(a,b);
--#
CREATE INDEX index1 ON test1(a);
--#
CREATE INDEX index2 ON test1(b);
--#
CREATE INDEX index3 ON test1(a,b);
--#
DROP TABLE test1;
--#
SELECT name FROM sqlite_master WHERE type!='meta' ORDER BY name;
--#
CREATE TABLE test1(f1 int, f2 int primary key)
--#
SELECT count(*) FROM test1
--#
SELECT f1 FROM test1 WHERE f2=65536
--#
SELECT name FROM sqlite_master 
    WHERE type='index' AND tbl_name='test1'
--#
DROP table test1
--#
DROP INDEX index1
--#
CREATE TABLE tab1(a int)
--#
EXPLAIN CREATE INDEX idx1 ON tab1(a)
--#
SELECT name FROM sqlite_master WHERE tbl_name='tab1'
--#
CREATE INDEX idx1 ON tab1(a)
--#
SELECT name FROM sqlite_master WHERE tbl_name='tab1' ORDER BY name
--#
INSERT INTO t1 VALUES(2,4);
--#
INSERT INTO t1 VALUES(3,8);
--#
INSERT INTO t1 VALUES(1,12);
--#
SELECT b FROM t1 WHERE a=1 ORDER BY b;
--#
SELECT b FROM t1 WHERE a=2 ORDER BY b;
--#
DELETE FROM t1 WHERE b=12;
--#
INSERT INTO t1 VALUES (1,1);
--#
INSERT INTO t1 VALUES (1,2);
--#
INSERT INTO t1 VALUES (1,3);
--#
INSERT INTO t1 VALUES (1,4);
--#
INSERT INTO t1 VALUES (1,5);
--#
INSERT INTO t1 VALUES (1,6);
--#
INSERT INTO t1 VALUES (1,7);
--#
INSERT INTO t1 VALUES (1,8);
--#
INSERT INTO t1 VALUES (1,9);
--#
INSERT INTO t1 VALUES (2,0);
--#
DELETE FROM t1 WHERE b IN (2, 4, 6, 8);
--#
DELETE FROM t1 WHERE b = 2 OR b = 4 OR b = 6 OR b = 8;
--#
DELETE FROM t1 WHERE b>2;
--#
DELETE FROM t1 WHERE b=1;
--#
SELECT b FROM t1 ORDER BY b;
--#
CREATE TABLE t3(
      a text,
      b int,
      c float,
      PRIMARY KEY(b)
    );
--#
SELECT c FROM t3 WHERE b==10
--#
CREATE TABLE t4(a NUM,b);
--#
INSERT INTO t4 VALUES('0.0',1);
--#
INSERT INTO t4 VALUES('0.00',2);
--#
INSERT INTO t4 VALUES('abc',3);
--#
INSERT INTO t4 VALUES('-1.0',4);
--#
INSERT INTO t4 VALUES('+1.0',5);
--#
INSERT INTO t4 VALUES('0',6);
--#
INSERT INTO t4 VALUES('00000',7);
--#
SELECT a FROM t4 ORDER BY b;
--#
SELECT a FROM t4 WHERE a==0 ORDER BY b
--#
SELECT a FROM t4 WHERE a<0.5 ORDER BY b
--#
SELECT a FROM t4 WHERE a>-0.5 ORDER BY b
--#
CREATE TABLE t5(
      a int UNIQUE,
      b float PRIMARY KEY,
      c varchar(10),
      UNIQUE(a,c)
   );
--#
INSERT INTO t5 VALUES(1,2,3);
--#
SELECT name FROM sqlite_master WHERE type='index' AND tbl_name='t5';
--#
INSERT INTO t5 VALUES('a','b','c');
--#
CREATE TABLE t6(a,b,c);
--#
CREATE INDEX t6i1 ON t6(a,b);
--#
INSERT INTO t6 VALUES('','',1);
--#
INSERT INTO t6 VALUES('',NULL,2);
--#
INSERT INTO t6 VALUES(NULL,'',3);
--#
INSERT INTO t6 VALUES('abc',123,4);
--#
INSERT INTO t6 VALUES(123,'abc',5);
--#
SELECT c FROM t6 ORDER BY a,b;
--#
SELECT c FROM t6 WHERE a='';
--#
SELECT c FROM t6 WHERE b='';
--#
SELECT c FROM t6 WHERE a>'';
--#
SELECT c FROM t6 WHERE a>='';
--#
SELECT c FROM t6 WHERE a>123;
--#
SELECT c FROM t6 WHERE a>=123;
--#
SELECT c FROM t6 WHERE a<'abc';
--#
SELECT c FROM t6 WHERE a<='abc';
--#
SELECT c FROM t6 WHERE a<='';
--#
SELECT c FROM t6 WHERE a<'';
--#
INSERT INTO t1 VALUES('1.234e5',1);
--#
INSERT INTO t1 VALUES('12.33e04',2);
--#
INSERT INTO t1 VALUES('12.35E4',3);
--#
INSERT INTO t1 VALUES('12.34e',4);
--#
INSERT INTO t1 VALUES('12.32e+4',5);
--#
INSERT INTO t1 VALUES('12.36E+04',6);
--#
INSERT INTO t1 VALUES('12.36E+',7);
--#
INSERT INTO t1 VALUES('+123.10000E+0003',8);
--#
INSERT INTO t1 VALUES('+',9);
--#
INSERT INTO t1 VALUES('+12347.E+02',10);
--#
INSERT INTO t1 VALUES('+12347E+02',11);
--#
INSERT INTO t1 VALUES('+.125E+04',12);
--#
INSERT INTO t1 VALUES('-.125E+04',13);
--#
INSERT INTO t1 VALUES('.125E+0',14);
--#
INSERT INTO t1 VALUES('.125',15);
--#
SELECT b FROM t1 ORDER BY a, b;
--#
SELECT b FROM t1 WHERE typeof(a) IN ('integer','real') ORDER BY b;
--#
CREATE TABLE t7(c UNIQUE PRIMARY KEY);
--#
SELECT count(*) FROM sqlite_master WHERE tbl_name = 't7' AND type = 'index';
--#
CREATE TABLE t7(c PRIMARY KEY, UNIQUE(c) );
--#
CREATE TABLE t7(c, d , UNIQUE(c, d), PRIMARY KEY(c, d) );
--#
CREATE TABLE t7(c, d , UNIQUE(c), PRIMARY KEY(c, d) );
--#
CREATE TABLE t7(c, d UNIQUE, UNIQUE(c), PRIMARY KEY(c, d) );
--#
SELECT name FROM sqlite_master WHERE tbl_name = 't7' AND type = 'index';
--#
CREATE TABLE t7(a UNIQUE PRIMARY KEY);
--#
CREATE TABLE t8(a UNIQUE PRIMARY KEY ON CONFLICT ROLLBACK);
--#
INSERT INTO t7 VALUES(1);
--#
INSERT INTO t8 VALUES(1);
--#
CREATE INDEX "t6i2" ON t6(c);
--#
DROP INDEX "t6i2";
--#
DROP INDEX "t6i1";
--#
CREATE INDEX [index1] ON test2(g1)
--#
CREATE INDEX IF NOT EXISTS index1 ON test1(f1)
--#
DROP INDEX sqlite_autoindex_t7_1;
--#
DROP INDEX IF EXISTS sqlite_autoindex_t7_1;
--#
DROP INDEX IF EXISTS no_such_index;
--#
CREATE TABLE sqlite_t1(a, b, c);
--#
CREATE INDEX sqlite_i1 ON t7(c);
--#
CREATE VIEW sqlite_v1 AS SELECT * FROM t7;
--#
CREATE TRIGGER sqlite_tr1 BEFORE INSERT ON t7 BEGIN SELECT 1; END;
--#
CREATE TABLE t7(
         a PRIMARY KEY ON CONFLICT FAIL, 
         UNIQUE(a) ON CONFLICT IGNORE
      );
--#
CREATE INDEX temp.i21 ON t6(c);
--#
CREATE TEMP TABLE t6(x);
--#
INSERT INTO temp.t6 values(1),(5),(9);
--#
CREATE INDEX temp.i21 ON t6(x);
--#
SELECT x FROM t6 ORDER BY x DESC;
--#
SELECT c123 FROM t1
--#
SELECT round(sum(c1000)) FROM t1
--#
EXPLAIN SELECT c9 FROM t1 ORDER BY c1, c2, c3, c4, c5
--#
SELECT c9 FROM t1 ORDER BY c1, c2, c3, c4, c5, c6 LIMIT 5
--#
CREATE TABLE t1(a, b, c, d, e, 
                  PRIMARY KEY('a'), UNIQUE('b' COLLATE nocase DESC));
--#
CREATE INDEX t1c ON t1('c');
--#
CREATE INDEX t1d ON t1('d' COLLATE binary ASC);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION SELECT x+1 FROM c WHERE x<30)
    INSERT INTO t1(a,b,c,d,e) 
      SELECT x, printf('ab%03xxy',x), x, x, x FROM c;
--#
SELECT a FROM t1 WHERE b='ab005xy' COLLATE nocase;
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t1 WHERE b='ab005xy' COLLATE nocase;
--#
SELECT name FROM sqlite_master WHERE tbl_name='t1' ORDER BY name
--#
CREATE TABLE t2a(a integer, b, PRIMARY KEY(a));
--#
CREATE TABLE t2b("a" integer, b, PRIMARY KEY("a"));
--#
CREATE TABLE t2c([a] integer, b, PRIMARY KEY([a]));
--#
CREATE TABLE t2d('a' integer, b, PRIMARY KEY('a'));
--#
SELECT name FROM sqlite_master WHERE tbl_name LIKE 't2_' ORDER BY name
--#
UPDATE sqlite_master SET sql='nonsense' WHERE name='t1d'
--#
DROP INDEX t1c
--#
INSERT INTO t1 VALUES(randomblob(102));
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --     2
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --     4
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --     8
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --    16
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --    32
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --    64
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --   128
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --   256
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --   512
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --  1024
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --  2048
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --  4096
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     --  8192
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     -- 16384
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     -- 32768
--#
INSERT INTO t1 SELECT randomblob(102) FROM t1;     -- 65536
--#
CREATE INDEX i2 ON t1(x);
--#
INSERT INTO t1 VALUES('a');
--#
INSERT INTO t1 VALUES('c');
--#
INSERT INTO t1 VALUES('d');
--#
INSERT INTO t1 VALUES('e');
--#
INSERT INTO t1 VALUES('f');
--#
INSERT INTO t1 VALUES('g');
--#
INSERT INTO t1 SELECT randomblob(1202) FROM t1;     --    16
--#
INSERT INTO t1 SELECT randomblob(2202) FROM t1;     --    32
--#
INSERT INTO t1 SELECT randomblob(3202) FROM t1;     --    64
--#
INSERT INTO t1 SELECT randomblob(4202) FROM t1;     --   128
--#
INSERT INTO t1 SELECT randomblob(5202) FROM t1;     --   256
--#
INSERT INTO t2 VALUES(14);
--#
INSERT INTO t2 VALUES(35);
--#
INSERT INTO t2 VALUES(15);
--#
INSERT INTO t2 VALUES(16);
--#
CREATE UNIQUE INDEX i3 ON t2(x);
--#
INSERT INTO t1 VALUES(randstr(100,100))
--#
DROP INDEX I1;
--#
PRAGMA main.page_size;
--#
CREATE INDEX i1 ON t1(x)
--#
DROP INDEX IF EXISTS bad1;
--#
DROP INDEX t2a1;
--#
UPDATE t2 SET a=b, b=b+10000;
--#
SELECT b FROM t2 WHERE a=15;
--#
CREATE INDEX t2a2 ON t2(a) WHERE a<100 OR a>200;
--#
EXPLAIN QUERY PLAN
  SELECT b FROM t2 WHERE a=15;
--#
SELECT b FROM t2 WHERE a=15 AND a<100;
--#
EXPLAIN QUERY PLAN
  SELECT b FROM t2 WHERE a=15 AND a<100;
--#
SELECT b FROM t2 WHERE a=515 AND a>200;
--#
EXPLAIN QUERY PLAN
  SELECT b FROM t2 WHERE a=515 AND a>200;
--#
INSERT INTO t3 SELECT value, value FROM nums WHERE value<200;
--#
UPDATE t3 SET a=999 WHERE b%5!=0;
--#
CREATE UNIQUE INDEX t3a ON t3(a) WHERE a<>999;
--#
SELECT count(*) FROM t3 WHERE a=999;
--#
CREATE INDEX t3b ON t3(b) WHERE xyzzy.t3.b BETWEEN 5 AND 10;
--#
/* ^^^^^-- ignored */
  ANALYZE;
--#
SELECT count(*) FROM t3 WHERE t3.b BETWEEN 5 AND 10;
--#
SELECT stat+0 FROM sqlite_stat1 WHERE idx='t3b';
--#
CREATE TABLE t6(a,b);
--#
CREATE UNIQUE INDEX t6ab ON t1(a,b);
--#
CREATE INDEX t6b ON t6(b) WHERE b=1;
--#
INSERT INTO t6(a,b) VALUES(123,456);
--#
SELECT * FROM t6;
--#
UPDATE OR REPLACE t6 SET b=789;
--#
CREATE TABLE t7a(x);
--#
CREATE TABLE t7b(y);
--#
INSERT INTO t7a(x) VALUES(1);
--#
CREATE INDEX t7ax ON t7a(x) WHERE x=99;
--#
SELECT * FROM t7a LEFT JOIN t7b ON (x=99) ORDER BY x;
--#
INSERT INTO t7b(y) VALUES(2);
--#
SELECT * FROM t7a JOIN t7b ON (x=99) ORDER BY x;
--#
INSERT INTO t7a(x) VALUES(99);
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t7a JOIN t7b ON (x=99) ORDER BY x;
--#
CREATE TABLE t8a(a,b);
--#
CREATE TABLE t8b(x,y);
--#
CREATE INDEX i8c ON t8b(y) WHERE x = 'value';
--#
INSERT INTO t8a VALUES(1, 'one');
--#
INSERT INTO t8a VALUES(2, 'two');
--#
INSERT INTO t8a VALUES(3, 'three');
--#
INSERT INTO t8b VALUES('value', 1);
--#
INSERT INTO t8b VALUES('dummy', 2);
--#
INSERT INTO t8b VALUES('value', 3);
--#
INSERT INTO t8b VALUES('dummy', 4);
--#
SELECT * FROM t8a LEFT JOIN t8b ON (x = 'value' AND y = a)
--#
CREATE TABLE t9(a int, b int, c int);
--#
CREATE INDEX t9ca ON t9(c,a) WHERE a in (10,12,20);
--#
INSERT INTO t9 VALUES(1,1,9),(10,2,35),(11,15,82),(20,19,5),(NULL,7,3);
--#
UPDATE t9 SET b=c WHERE a in (10,12,20);
--#
SELECT a,b,c,'|' FROM t9 ORDER BY a;
--#
CREATE TABLE t9(a int, b int, c int, PRIMARY KEY(a)) WITHOUT ROWID;
--#
INSERT INTO t9 VALUES(1,1,9),(10,2,35),(11,15,82),(20,19,5);
--#
CREATE TABLE t10(a,b,c,d,e INTEGER PRIMARY KEY);
--#
INSERT INTO t10 VALUES
    (1,2,3,4,5),
    (2,3,4,5,6),
    (3,4,5,6,7),
    (1,2,3,8,9);
--#
CREATE INDEX t10x ON t10(d) WHERE a=1 AND b=2 AND c=3;
--#
SELECT e FROM t10 WHERE a=1 AND b=2 AND c=3 ORDER BY d;
--#
EXPLAIN QUERY PLAN
  SELECT e FROM t10 WHERE a=1 AND b=2 AND c=3 ORDER BY d;
--#
SELECT e FROM t10 WHERE c=3 AND 2=b AND a=1 ORDER BY d DESC;
--#
EXPLAIN QUERY PLAN
  SELECT e FROM t10 WHERE c=3 AND 2=b AND a=1 ORDER BY d DESC;
--#
SELECT e FROM t10 WHERE a=1 AND b=2 ORDER BY d DESC;
--#
EXPLAIN QUERY PLAN
  SELECT e FROM t10 WHERE a=1 AND b=2 ORDER BY d DESC;
--#
CREATE TABLE t11(a,b,c);
--#
CREATE INDEX t11x ON t11(a) WHERE b<>99;
--#
EXPLAIN QUERY PLAN SELECT a FROM t11 WHERE b<>99;
--#
EXPLAIN QUERY PLAN SELECT a FROM t11 WHERE b<>99 AND c<>98;
--#
SELECT 'one', * FROM t2 WHERE x NOT IN (SELECT a FROM t1);
--#
CREATE INDEX t1a ON t1(a) WHERE b=1;
--#
SELECT 'two', * FROM t2 WHERE x NOT IN (SELECT a FROM t1);
--#
SELECT x FROM t2 WHERE x IN (SELECT a FROM t1) ORDER BY +x;
--#
CREATE INDEX index_0 ON t0(c0) WHERE c0 NOT NULL;
--#
SELECT * FROM t0 WHERE c0 OR 1;
--#
CREATE TABLE IF NOT EXISTS t0 (c0, c1);
--#
CREATE INDEX IF NOT EXISTS i0 ON t0(c0, c1) WHERE c0 NOT NULL;
--#
INSERT INTO t0(c0, c1) VALUES(NULL, 'row');
--#
SELECT * FROM t0 WHERE t0.c0 IS NOT 1;
--#
SELECT * FROM t0 WHERE CASE c0 WHEN 0 THEN 0 ELSE 1 END;
--#
CREATE INDEX i0 ON t0(1) WHERE c0 NOT NULL;
--#
SELECT 1 FROM t0 WHERE (t0.c0 IS FALSE) IS FALSE;
--#
SELECT 1 FROM t0 WHERE (t0.c0 IS FALSE) BETWEEN FALSE AND TRUE;
--#
SELECT 1 FROM t0 WHERE TRUE BETWEEN (t0.c0 IS FALSE) AND TRUE;
--#
SELECT 1 FROM t0 WHERE FALSE BETWEEN FALSE AND (t0.c0 IS FALSE);
--#
SELECT 1 FROM t0 WHERE (c0 IS FALSE) IN (FALSE);
--#
CREATE TABLE t0(c0 COLLATE NOCASE, c1);
--#
CREATE INDEX i0 ON t0(0) WHERE c0 >= c1;
--#
INSERT INTO t0 VALUES('a', 'B');
--#
SELECT c1 <= c0, c0 >= c1 FROM t0;
--#
SELECT 2 FROM t0 WHERE c0 >= c1;
--#
SELECT 3 FROM t0 WHERE c1 <= c0;
--#
CREATE INDEX i0 ON t0(0) WHERE c0 GLOB c0;
--#
INSERT INTO t0 VALUES (0);
--#
CREATE UNIQUE INDEX i1 ON t0(0);
--#
CREATE UNIQUE INDEX i2 ON t0(0);
--#
REPLACE INTO t0 VALUES(0);
--#
SELECT COUNT(*) FROM t0 WHERE t0.c0 GLOB t0.c0;
--#
INSERT INTO t1 VALUES(10,10);
--#
CREATE UNIQUE INDEX t1b ON t1(b) WHERE a>NULL;
--#
SELECT * FROM t1 WHERE a IS NOT NULL;
--#
INSERT INTO t1(a) VALUES(2);
--#
CREATE TABLE t2(c INT);
--#
CREATE INDEX i0 ON t2(c) WHERE c=3;
--#
CREATE TABLE t3(d INT);
--#
SELECT * FROM t2 RIGHT JOIN t3 ON d<>0 LEFT JOIN t1 ON c=3 WHERE t1.a<>0;
--#
CREATE INDEX t1a ON t1(a) WHERE a IS NOT NULL;
--#
CREATE INDEX t1b ON t1(b) WHERE b>10;
--#
INSERT INTO t1(a,b,c)
       SELECT CASE WHEN value%3!=0 THEN value END, value, value
         FROM nums WHERE value<=20;
--#
SELECT count(a), count(b) FROM t1;
--#
UPDATE t1 SET a=b;
--#
UPDATE t1 SET a=NULL WHERE b%3!=0;
--#
UPDATE t1 SET b=b+100;
--#
UPDATE t1 SET a=CASE WHEN b%3!=0 THEN b END;
--#
UPDATE t1 SET b=b-100;
--#
DELETE FROM t1 WHERE b BETWEEN 8 AND 12;
--#
INSERT INTO t2(a,b) SELECT value, value FROM nums WHERE value<1000;
--#
UPDATE t2 SET a=NULL WHERE b%2==0;
--#
CREATE INDEX t2a1 ON t2(a) WHERE a IS NOT NULL;
--#
SELECT count(*) FROM t2 WHERE a IS NOT NULL;
--#
EXPLAIN QUERY PLAN
    SELECT * FROM t2 WHERE a=5;
--#
EXPLAIN QUERY PLAN
      SELECT * FROM t2 WHERE a IS NOT NULL;
--#
EXPLAIN QUERY PLAN
      SELECT * FROM t2 WHERE a IS NOT NULL AND a>0;
--#
EXPLAIN QUERY PLAN
    SELECT * FROM t2 WHERE a IS NULL;
--#
CREATE INDEX bad1 ON t1(a,b) WHERE x IS NOT NULL;
--#
CREATE INDEX bad1 ON t1(a,b) WHERE EXISTS(SELECT * FROM t1);
--#
CREATE INDEX bad1 ON t1(a,b) WHERE a!=?1;
--#
CREATE INDEX bad1 ON t1(a,b) WHERE a!=random();
--#
CREATE INDEX bad1 ON t1(a,b) WHERE a NOT LIKE 'abc%';
--#
INSERT INTO t3(a,b) VALUES(150, 'test1');
--#
INSERT INTO t3(a,b) VALUES(999, 'test1'), (999, 'test2');
--#
INSERT INTO t1(a,b,c)
     VALUES('abcde',1,101),('abdef',2,102),('xyz',3,103),('abcz',4,104);
--#
SELECT c FROM t1 WHERE a NOT LIKE 'abc%' AND a=7 ORDER BY +b;
--#
EXPLAIN QUERY PLAN
  SELECT b FROM t1 WHERE a NOT LIKE 'abc%' AND a=7 ORDER BY +b;
--#
DELETE FROM t1 WHERE c>=101;
--#
CREATE TABLE t3(a,b PRIMARY KEY) without rowid;
--#
CREATE TABLE t4(c, d);
--#
INSERT INTO t5 VALUES(1, 'xyz');
--#
INSERT INTO t4 VALUES('abc', 'not xyz');
--#
SELECT * FROM (SELECT * FROM t5 WHERE a=1 AND b='xyz'), t4 WHERE c='abc';
--#
CREATE INDEX i4 ON t4(c) WHERE d='xyz';
--#
CREATE VIEW v4 AS SELECT * FROM t4;
--#
INSERT INTO t4 VALUES('def', 'xyz');
--#
SELECT * FROM v4 WHERE d='xyz' AND c='def'
--#
INSERT INTO t6 VALUES(1, 1);
--#
INSERT INTO t6 VALUES(0, 0);
--#
SELECT * FROM t6 WHERE y IS TRUE ORDER BY x;
--#
CREATE INDEX i6 ON t6(x) WHERE y IS NOT TRUE;
--#
CREATE INDEX t1y ON t1(y) WHERE y IS NOT NULL;
--#
INSERT INTO t1(x) VALUES(1),(2);
--#
EXPLAIN QUERY PLAN SELECT 1 FROM t1 WHERE y=5;
--#
CREATE INDEX t5a ON t5(a) WHERE a=#1;
--#
CREATE TABLE t1(a,b,c PRIMARY KEY) WITHOUT rowid;
--#
CREATE TABLE t2(a,b PRIMARY KEY) without rowid;
--#
UPDATE t2 SET a=NULL WHERE b%5==0;
--#
SELECT "name", "partial", '|' FROM out ORDER BY "name"
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1 FROM c WHERE x<100)
  INSERT INTO t1(a,b,c,d)
     SELECT x/10, x%10, x%19, x FROM c;
--#
SELECT * FROM t1 WHERE c=4 ORDER BY a, b LIMIT 2;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE c=4 ORDER BY a, b LIMIT 2;
--#
DROP INDEX t1abc;
--#
CREATE INDEX t1abd ON t1(a,b,d);
--#
CREATE INDEX t1x ON t1(x) WHERE y=45;
--#
CREATE INDEX t1x2 ON t1(x) WHERE y=-20111000111
--#
CREATE INDEX t1x3 ON t1(x) WHERE y=9223372036854775807
--#
CREATE INDEX t1x4 ON t1(x) WHERE y=-9223372036854775808
--#
CREATE TABLE t1(a TEXT, b, c);
--#
CREATE INDEX i1 ON t1(b, c) WHERE a='abc';
--#
INSERT INTO t1 VALUES('abc', 1, 2);
--#
SELECT * FROM t1 WHERE a='abc'
--#
CREATE INDEX i2 ON t1(b, c) WHERE a=5;
--#
INSERT INTO t1 VALUES(5, 4, 3);
--#
SELECT a, typeof(a), b, c FROM t1 WHERE a=5;
--#
INSERT INTO t2 VALUES('v');
--#
SELECT x, a, b, c FROM t2 LEFT JOIN t1 ON (a=5 AND b=x)
--#
SELECT x, a, b, c FROM t2 RIGHT JOIN t1 ON (t1.a=5 AND t1.b=t2.x)
--#
CREATE TABLE x1(a TEXT, b, c);
--#
INSERT INTO x1 VALUES('2', 'two', 'ii');
--#
INSERT INTO x1 VALUES('2.0', 'twopointoh', 'ii.0');
--#
CREATE TABLE x2(a NUMERIC, b, c);
--#
INSERT INTO x2 VALUES('2', 'two', 'ii');
--#
INSERT INTO x2 VALUES('2.0', 'twopointoh', 'ii.0');
--#
CREATE TABLE x3(a REAL, b, c);
--#
INSERT INTO x3 VALUES('2', 'two', 'ii');
--#
INSERT INTO x3 VALUES('2.0', 'twopointoh', 'ii.0');
--#
SELECT *, typeof(a) FROM x1 WHERE a=2
--#
SELECT *, typeof(a) FROM x1 WHERE a=2.0
--#
SELECT *, typeof(a) FROM x1 WHERE a='2'
--#
SELECT *, typeof(a) FROM x1 WHERE a='2.0'
--#
SELECT *, typeof(a) FROM x2 WHERE a=2
--#
SELECT *, typeof(a) FROM x2 WHERE a=2.0
--#
SELECT *, typeof(a) FROM x2 WHERE a='2'
--#
SELECT *, typeof(a) FROM x2 WHERE a='2.0'
--#
SELECT *, typeof(a) FROM x3 WHERE a=2
--#
SELECT *, typeof(a) FROM x3 WHERE a=2.0
--#
SELECT *, typeof(a) FROM x3 WHERE a='2'
--#
SELECT *, typeof(a) FROM x3 WHERE a='2.0'
--#
CREATE TABLE x1(a TEXT, d PRIMARY KEY, b, c) WITHOUT ROWID;
--#
INSERT INTO x1 VALUES('2', 1, 'two', 'ii');
--#
INSERT INTO x1 VALUES('2.0', 2, 'twopointoh', 'ii.0');
--#
CREATE TABLE x2(a NUMERIC, b, c, d PRIMARY KEY) WITHOUT ROWID;
--#
INSERT INTO x2 VALUES('2', 'two', 'ii', 1);
--#
INSERT INTO x2 VALUES('2.0', 'twopointoh', 'ii.0', 2);
--#
CREATE TABLE x3(d PRIMARY KEY, a REAL, b, c) WITHOUT ROWID;
--#
INSERT INTO x3 VALUES(34, '2', 'two', 'ii');
--#
INSERT INTO x3 VALUES(35, '2.0', 'twopointoh', 'ii.0');
--#
SELECT a, b, c, typeof(a) FROM x1 WHERE a=2
--#
SELECT a, b, c, typeof(a) FROM x1 WHERE a=2.0
--#
SELECT a, b, c, typeof(a) FROM x1 WHERE a='2'
--#
SELECT a, b, c, typeof(a) FROM x1 WHERE a='2.0'
--#
SELECT a, b, c, typeof(a) FROM x2 WHERE a=2
--#
SELECT a, b, c, typeof(a) FROM x2 WHERE a=2.0
--#
SELECT a, b, c, typeof(a) FROM x2 WHERE a='2'
--#
SELECT a, b, c, typeof(a) FROM x2 WHERE a='2.0'
--#
SELECT a, b, c, typeof(a) FROM x3 WHERE a=2
--#
SELECT a, b, c, typeof(a) FROM x3 WHERE a=2.0
--#
SELECT a, b, c, typeof(a) FROM x3 WHERE a='2'
--#
SELECT a, b, c, typeof(a) FROM x3 WHERE a='2.0'
--#
CREATE TABLE t2(a INTEGER, b TEXT);
--#
INSERT INTO t2 VALUES(1, 'two');
--#
INSERT INTO t2 VALUES(3, 'two');
--#
INSERT INTO t2 VALUES(1, 'three');
--#
INSERT INTO t2 VALUES(2, 'three');
--#
CREATE INDEX t2a_two ON t2(a) WHERE b='two';
--#
SELECT sum(a), b FROM t2 WHERE b='two'
--#
CREATE TABLE t1(a INTEGER PRIMQRY KEY, b, c);
--#
CREATE INDEX ex1 ON t1(c) WHERE b IS 'abc' COLLATE xyz;
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY, y INTEGER, z INTEGER);
--#
INSERT INTO t1 VALUES(2, 1, 2);
--#
INSERT INTO t2 VALUES(1, 5, 1);
--#
INSERT INTO t2 VALUES(2, 5, 2);
--#
CREATE INDEX t2z ON t2(z) WHERE y=5;
--#
UPDATE sqlite_stat1 SET stat = '50 1' WHERE idx='t2z';
--#
UPDATE sqlite_stat1 SET stat = '50' WHERE tbl='t2' AND idx IS NULL;
--#
UPDATE sqlite_stat1 SET stat = '5000' WHERE tbl='t1' AND idx IS NULL;
--#
SELECT * FROM t1, t2 WHERE b=1 AND z=c AND y=5;
--#
SELECT * FROM t1 LEFT JOIN t2 ON (y=5) WHERE b=1 AND z IS c;
--#
CREATE INDEX t2yz ON t2(y, z) WHERE y=5;
--#
CREATE TABLE t1(i INTEGER PRIMARY KEY, b TEXT, c TEXT);
--#
CREATE INDEX i1 ON t1(c) WHERE b='abc' AND i=5;
--#
INSERT INTO t1 VALUES(5, 'abc', 'xyz');
--#
SELECT * FROM t1 INDEXED BY i1 WHERE b='abc' AND i=5 ORDER BY c;
--#
CREATE INDEX ex2 ON t1(a, 4);
--#
CREATE INDEX ex1 ON t1(a) WHERE 4=b;
--#
INSERT INTO t1 VALUES(1, 4, 1);
--#
INSERT INTO t1 VALUES(1, 5, 1);
--#
INSERT INTO t1 VALUES(2, 4, 2);
--#
SELECT * FROM t1 WHERE b=4;
--#
CREATE INDEX ex1 ON t1(c) WHERE b IS 'abc' COLLATE g;
--#
DROP INDEX IF EXISTS i2
--#
DROP INDEX IF EXISTS i3
--#
CREATE VIEW v2 AS SELECT * FROM t1 INDEXED BY i1 WHERE a > 5;
--#
EXPLAIN QUERY PLAN SELECT * FROM v2
--#
EXPLAIN QUERY PLAN SELECT * FROM v2 WHERE b = 10
--#
CREATE TABLE x1(a, b TEXT);
--#
INSERT INTO x1 VALUES(1, 1);
--#
SELECT a,b,rowid FROM x1 INDEXED BY x1i WHERE a=1 AND b=1 AND rowid=3;
--#
SELECT a,b,rowid FROM x1 INDEXED BY x1i WHERE a=1 AND b=1 AND rowid='3';
--#
SELECT a,b,rowid FROM x1 INDEXED BY x1i WHERE a=1 AND b=1 AND rowid='3.0';
--#
CREATE TABLE x2(c INTEGER PRIMARY KEY, a, b TEXT);
--#
CREATE INDEX x2i ON x2(a, b);
--#
INSERT INTO x2 VALUES(1, 1, 1);
--#
INSERT INTO x2 VALUES(2, 1, 1);
--#
INSERT INTO x2 VALUES(3, 1, 1);
--#
INSERT INTO x2 VALUES(4, 1, 1);
--#
SELECT a,b,c FROM x2 INDEXED BY x2i WHERE a=1 AND b=1 AND c=3;
--#
SELECT a,b,c FROM x2 INDEXED BY x2i WHERE a=1 AND b=1 AND c='3';
--#
SELECT a,b,c FROM x2 INDEXED BY x2i WHERE a=1 AND b=1 AND c='3.0';
--#
CREATE TABLE o1(x INTEGER PRIMARY KEY, y, z);
--#
CREATE INDEX p1 ON o1(z);
--#
CREATE INDEX p2 ON o1(y) WHERE z=1;
--#
DROP INDEX p1;
--#
DROP INDEX p2;
--#
SELECT * FROM o1 INDEXED BY p2 ORDER BY 1;
--#
CREATE INDEX i3 ON t2(c);
--#
CREATE INDEX i4 ON t2(d);
--#
CREATE TABLE t3(e PRIMARY KEY, f);
--#
SELECT * FROM t1 NOT INDEXED WHERE a = 'one' AND b = 'two'
--#
SELECT * FROM main.t1 NOT INDEXED WHERE a = 'one' AND b = 'two'
--#
SELECT * FROM t1 INDEXED BY i1 WHERE a = 'one' AND b = 'two'
--#
SELECT * FROM main.t1 INDEXED BY i1 WHERE a = 'one' AND b = 'two'
--#
SELECT * FROM t1 INDEXED BY i2 WHERE a = 'one' AND b = 'two'
--#
DROP INDEX i1 ; CREATE INDEX i1 ON t1(a)
--#
CREATE TABLE maintable( id integer);
--#
CREATE TABLE joinme(id_int integer, id_text text);
--#
CREATE INDEX joinme_id_text_idx on joinme(id_text);
--#
CREATE INDEX joinme_id_int_idx on joinme(id_int);
--#
CREATE TABLE indexed(x,y);
--#
INSERT INTO indexed VALUES(1,2);
--#
SELECT * FROM indexed;
--#
CREATE INDEX i10 ON indexed(x);
--#
SELECT * FROM indexed indexed by i10 where x>0;
--#
DROP TABLE indexed;
--#
CREATE TABLE t10(indexed INTEGER);
--#
INSERT INTO t10 VALUES(1);
--#
CREATE INDEX indexed ON t10(indexed);
--#
SELECT * FROM t10 indexed by indexed WHERE indexed>0
--#
SELECT * FROM t1 INDEXED BY i3 WHERE a = 'one' AND b = 'two'
--#
SELECT b FROM t1 INDEXED BY i1 WHERE b = 'two'
--#
SELECT * FROM t1 INDEXED BY i5 WHERE a = 'one' AND b = 'two'
--#
SELECT * FROM t1 INDEXED BY WHERE a = 'one' AND b = 'two'
--#
SELECT * FROM v1 INDEXED BY i1 WHERE a = 'one'
--#
SELECT * FROM t1 INDEXED BY i2 WHERE a = 'one'
--#
SELECT * FROM t1 INDEXED BY i2 ORDER BY a
--#
SELECT * FROM t1 INDEXED BY i1 WHERE a = 'one'
--#
SELECT * FROM t1 INDEXED BY i1 ORDER BY a
--#
SELECT * FROM t3 INDEXED BY sqlite_autoindex_t3_1 WHERE f = 10
--#
SELECT * FROM t3 INDEXED BY sqlite_autoindex_t3_2 WHERE f = 10
--#
SELECT * FROM t1 INDEXED BY i1, t2 INDEXED BY i3 WHERE a=c
--#
SELECT * FROM t2 INDEXED BY i3, t1 INDEXED BY i1 WHERE a=c
--#
DELETE FROM t1 INDEXED BY i2 WHERE a = 5
--#
UPDATE t1 INDEXED BY i2 SET rowid=rowid+1 WHERE a = 5
--#
select * from maintable as m inner join
    joinme as j indexed by joinme_id_text_idx
    on ( m.id  = j.id_int)
--#
select * from maintable, joinme INDEXED by joinme_id_text_idx
--#
INSERT INTO t1(a,b,c)
      /*  123456789 123456789 123456789 123456789 123456789 123456789 */ 
  VALUES('In_the_beginning_was_the_Word',1,1),
        ('and_the_Word_was_with_God',1,2),
        ('and_the_Word_was_God',1,3),
        ('The_same_was_in_the_beginning_with_God',2,1),
        ('All_things_were_made_by_him',3,1),
        ('and_without_him_was_not_any_thing_made_that_was_made',3,2);
--#
CREATE INDEX t1a1 ON t1(substr(a,1,12));
--#
SELECT b, c, '|' FROM t1 WHERE substr(a,1,12)=='and_the_Word' ORDER BY b, c;
--#
EXPLAIN QUERY PLAN
  SELECT b, c, '|' FROM t1 WHERE substr(a,1,12)=='and_the_Word' ORDER BY b, c;
--#
SELECT b, c, '|' FROM t1 WHERE 'and_the_Word'==substr(a,1,12) ORDER BY b, c;
--#
EXPLAIN QUERY PLAN
  SELECT b, c, '|' FROM t1 WHERE 'and_the_Word'==substr(a,1,12) ORDER BY b, c;
--#
CREATE INDEX t1ba ON t1(b,substr(a,2,3),c);
--#
SELECT c FROM t1 WHERE b=1 AND substr(a,2,3)='nd_' ORDER BY c;
--#
EXPLAIN QUERY PLAN
  SELECT c FROM t1 WHERE b=1 AND substr(a,2,3)='nd_' ORDER BY c;
--#
SELECT rowid, substr(a,b,3), '|' FROM t1 ORDER BY 2;
--#
CREATE INDEX t1abx ON t1(substr(a,b,3));
--#
SELECT rowid FROM t1 WHERE substr(a,b,3)<='and' ORDER BY +rowid;
--#
EXPLAIN QUERY PLAN
  SELECT rowid FROM t1 WHERE substr(a,b,3)<='and' ORDER BY +rowid;
--#
SELECT rowid FROM t1 WHERE +substr(a,b,3)<='and' ORDER BY +rowid;
--#
SELECT rowid FROM t1 WHERE substr(a,b,3) IN ('and','l_t','xyz')
   ORDER BY +rowid;
--#
EXPLAIN QUERY PLAN
  SELECT rowid FROM t1 WHERE substr(a,b,3) IN ('and','l_t','xyz')
   ORDER BY +rowid;
--#
UPDATE t1 SET d=length(a);
--#
CREATE INDEX t1a2 ON t1(SUBSTR(a, 27, 3)) WHERE d>=29;
--#
SELECT rowid, b, c FROM t1
      WHERE substr(a,27,3)=='ord' AND d>=29;
--#
EXPLAIN QUERY PLAN
      SELECT rowid, b, c FROM t1
      WHERE substr(a,27,3)=='ord' AND d>=29;
--#
CREATE INDEX t1alen ON t1(length(a));
--#
SELECT length(a) FROM t1 ORDER BY length(a);
--#
EXPLAIN QUERY PLAN
  SELECT length(a) FROM t1 ORDER BY length(a);
--#
SELECT length(a) FROM t1 ORDER BY length(a) DESC;
--#
EXPLAIN QUERY PLAN
  SELECT length(a) FROM t1 ORDER BY length(a) DESC;
--#
CREATE TABLE t1(id ANY PRIMARY KEY, a,b,c) WITHOUT ROWID;
--#
INSERT INTO t1(id,a,b,c)
  VALUES(1,'In_the_beginning_was_the_Word',1,1),
        (2,'and_the_Word_was_with_God',1,2),
        (3,'and_the_Word_was_God',1,3),
        (4,'The_same_was_in_the_beginning_with_God',2,1),
        (5,'All_things_were_made_by_him',3,1),
        (6,'and_without_him_was_not_any_thing_made_that_was_made',3,2);
--#
SELECT id, substr(a,b,3), '|' FROM t1 ORDER BY 2;
--#
SELECT id FROM t1 WHERE substr(a,b,3)<='and' ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t1 WHERE substr(a,b,3)<='and' ORDER BY +id;
--#
SELECT id FROM t1 WHERE +substr(a,b,3)<='and' ORDER BY +id;
--#
SELECT id FROM t1 WHERE substr(a,b,3) IN ('and','l_t','xyz')
   ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t1 WHERE substr(a,b,3) IN ('and','l_t','xyz')
   ORDER BY +id;
--#
SELECT id, b, c FROM t1
      WHERE substr(a,27,3)=='ord' AND d>=29;
--#
EXPLAIN QUERY PLAN
      SELECT id, b, c FROM t1
      WHERE substr(a,27,3)=='ord' AND d>=29;
--#
CREATE TABLE t3(a,b,c);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION SELECT x+1 FROM c WHERE x<30)
  INSERT INTO t3(a,b,c)
    SELECT x, printf('ab%04xyz',x), random() FROM c;
--#
CREATE UNIQUE INDEX t3abc ON t3(CAST(a AS text), b, substr(c,1,3));
--#
SELECT a FROM t3 WHERE CAST(a AS text)<='10' ORDER BY +a;
--#
CREATE TABLE cnt(x);
--#
WITH RECURSIVE
    c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<5)
  INSERT INTO cnt(x) SELECT x FROM c;
--#
INSERT INTO t5(a) SELECT printf('abc%03dxyz',x) FROM cnt;
--#
CREATE INDEX t5ax ON t5( substr(a,4,3) );
--#
EXPLAIN QUERY PLAN
  SELECT substr(a,4,3) AS k FROM cnt, t5 WHERE k=printf('%03d',x);
--#
CREATE TABLE t4(a,b,c,d,e,f,g,h,i);
--#
CREATE INDEX t4all ON t4(a,b,c<d,e,f,i,h);
--#
INSERT INTO t4 VALUES(1,2,3,4,5,6,7,8,9);
--#
INSERT INTO sqlite_stat1
    VALUES('t4','t4all','600000 160000 40000 10000 2000 600 100 40 10');
--#
SELECT i FROM t4 WHERE e=5;
--#
CREATE TABLE t7(a,b,c);
--#
INSERT INTO t7(a,b,c) VALUES(1,2,2),('abc','def','def'),(4,5,6);
--#
CREATE INDEX t7b ON t7(+b);
--#
CREATE INDEX t7c ON t7(+c);
--#
SELECT *, '|' FROM t7 WHERE +b=+c ORDER BY +a;
--#
CREATE TABLE t71(a,b,c);
--#
CREATE INDEX t71bc ON t71(b+c);
--#
CREATE TABLE t72(x,y,z);
--#
CREATE INDEX t72yz ON t72(y+z);
--#
INSERT INTO t71(a,b,c) VALUES(1,11,2),(2,7,15),(3,5,4);
--#
INSERT INTO t72(x,y,z) VALUES(1,10,3),(2,8,14),(3,9,9);
--#
SELECT a, x, '|' FROM t71, t72
   WHERE b+c=y+z
  ORDER BY +a, +x;
--#
DROP TABLE IF EXISTS t8;
--#
CREATE TABLE t8(a INTEGER PRIMARY KEY, b TEXT);
--#
CREATE UNIQUE INDEX t8bx ON t8(substr(b,2,4) COLLATE nocase);
--#
INSERT INTO t8(a,b) VALUES(1,'Alice'),(2,'Bartholemew'),(3,'Cynthia');
--#
SELECT * FROM t8 WHERE substr(b,2,4)='ARTH' COLLATE nocase;
--#
CREATE TABLE t9(a,b,c,d);
--#
CREATE UNIQUE INDEX t9x1 ON t9(c,abs(d),b);
--#
INSERT INTO t9(rowid,a,b,c,d) VALUES(1,2,3,4,5);
--#
INSERT INTO t9(rowid,a,b,c,d) VALUES(2,NULL,NULL,NULL,NULL);
--#
INSERT INTO t9(rowid,a,b,c,d) VALUES(3,NULL,NULL,NULL,NULL);
--#
INSERT INTO t9(rowid,a,b,c,d) VALUES(4,5,6,7,8);
--#
CREATE TABLE t0(a,b,t);
--#
CREATE INDEX i ON t0(a in(0,1));
--#
INSERT INTO t0 VALUES(0,1,2),(2,3,4),(5,6,7);
--#
UPDATE t0 SET b=99 WHERE (a in(0,1))=0;
--#
SELECT *, '|' FROM t0 ORDER BY +a;
--#
UPDATE t0 SET b=88 WHERE (a in(0,1))=1;
--#
INSERT INTO t1 VALUES(NULL),(1);
--#
SELECT '1:', typeof(a), a FROM t1 WHERE a<10;
--#
SELECT '2:', typeof(a), a FROM t1 WHERE a+0<10;
--#
CREATE INDEX t1x1 ON t1(a);
--#
CREATE INDEX t1x2 ON t1(a+0);
--#
SELECT '3:', typeof(a), a FROM t1 WHERE a<10;
--#
SELECT '4:', typeof(a), a FROM t1 WHERE a+0<10;
--#
CREATE TABLE t10(a int, b int, c int, d int);
--#
INSERT INTO t10(a, b, c, d) VALUES(0, 0, 2, 2);
--#
INSERT INTO t10(a, b, c, d) VALUES(0, 0, 0, 0);
--#
INSERT INTO t10(a, b, c, d) VALUES(0, 0, 1, 1);
--#
INSERT INTO t10(a, b, c, d) VALUES(1, 1, 1, 1);
--#
INSERT INTO t10(a, b, c, d) VALUES(1, 1, 0, 0);
--#
INSERT INTO t10(a, b, c, d) VALUES(2, 2, 0, 0);
--#
SELECT a+b, c+d FROM t10 ORDER BY a+b, c+d;
--#
CREATE INDEX t10_ab ON t10(a+b);
--#
CREATE INDEX t10_abcd ON t10(a+b,c+d);
--#
CREATE TABLE t1300(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO t1300 VALUES(1,'coffee'),(2,'COFFEE'),(3,'stress'),(4,'STRESS');
--#
CREATE INDEX t1300bexpr ON t1300( substr(b,4) );
--#
SELECT a FROM t1300 WHERE substr(b,4)='ess' COLLATE nocase ORDER BY +a;
--#
CREATE TABLE t1400(x TEXT);
--#
CREATE INDEX t1400x ON t1400(1);  -- Index on a constant
--#
SELECT 1 IN (SELECT 2) FROM t1400;
--#
INSERT INTO t1400 VALUES('a'),('b');
--#
SELECT 1 IN (SELECT 2 UNION ALL SELECT 1) FROM t1400;
--#
DROP INDEX t1400x;
--#
CREATE INDEX t1400x ON t1400(abs(15+3));
--#
SELECT abs(15+3) IN (SELECT 17 UNION ALL SELECT 18) FROM t1;
--#
CREATE TABLE t1500(a INT PRIMARY KEY, b INT UNIQUE);
--#
CREATE INDEX t1500ab ON t1500(a*b);
--#
INSERT INTO t1500(a,b) VALUES(1,2);
--#
REPLACE INTO t1500(a,b) VALUES(1,3);  -- formerly caused assertion fault
--#
SELECT * FROM t1500;
--#
CREATE TABLE t1(a PRIMARY KEY,b UNIQUE);
--#
REPLACE INTO t1 VALUES(2, 1);
--#
REPLACE INTO t1 SELECT 6,1;
--#
CREATE INDEX t1aa ON t1(a-a);
--#
REPLACE INTO t1 SELECT a, randomblob(a) FROM t1
--#
CREATE TABLE t1 (a INTEGER, b);
--#
CREATE INDEX idx1 ON t1 (lower(a));
--#
INSERT INTO t1 VALUES('0001234',3);
--#
INSERT INTO t1 VALUES('1234',0),('001234',2),('01234',1);
--#
SELECT b FROM t1 WHERE lower(a)='1234' ORDER BY +b;
--#
SELECT b FROM t1 WHERE lower(a)='01234' ORDER BY +b;
--#
CREATE INDEX i0 ON t0(NULL > c0) WHERE (NULL NOT NULL);
--#
SELECT * FROM t0 WHERE ((NULL IS FALSE) IS FALSE);
--#
CREATE TABLE t0(c0 REAL, c1 TEXT);
--#
CREATE INDEX i0 ON t0(+c0, c0);
--#
INSERT INTO t0(c0) VALUES(0);
--#
SELECT CAST(+ t0.c0 AS BLOB) LIKE 0 FROM t0;
--#
SELECT CAST(+ t0.c0 AS BLOB) LIKE '0.0' FROM t0;
--#
CREATE TABLE t1(x REAL);
--#
CREATE INDEX t1x ON t1(x, +x);
--#
SELECT +x FROM t1 WHERE x=2;
--#
CREATE TABLE t1(x TEXT PRIMARY KEY, y TEXT, z INT);
--#
INSERT INTO t1(x,y,z) VALUES('alpha','ALPHA',1),('bravo','charlie',1);
--#
CREATE INDEX i1 ON t1(+y COLLATE NOCASE);
--#
DELETE FROM t1 INDEXED BY i1 
   WHERE x IS +y COLLATE NOCASE IN (SELECT z FROM t1)
  RETURNING *;
--#
CREATE TABLE t1(a INT, b TEXT);
--#
INSERT INTO t1(a,b) VALUES
    (10, '{"one":5,"two":6}'),
    (10, '{"one":50,"two":60}'),
    (10, '{"three":99}'),
    (11, '{"one":100,"two":200}');
--#
CREATE INDEX t1_one ON t1(a, b->>'one');
--#
CREATE INDEX t1_two ON t1(a, b->>'two');
--#
EXPLAIN QUERY PLAN
  SELECT sum(b->>'one') FROM t1 WHERE a=10; /* Query AA */
--#
SELECT sum(b->>'one') FROM t1 WHERE a=10; /* Query AA */
--#
EXPLAIN QUERY PLAN
  SELECT sum(b->>'two') FROM t1 WHERE a=10; /* Query BB */
--#
SELECT sum(b->>'two') FROM t1 WHERE a=10; /* Query BB */
--#
CREATE TABLE t1(a INT, b TEXT, c INT, d INT);
--#
INSERT INTO t1(a,b,c,d) VALUES
    (1, '{"x":1}', 12,  3),
    (1, '{"x":2}',  4,  5),
    (1, '{"x":1}',  6, 11),
    (2, '{"x":1}', 22,  3),
    (2, '{"x":2}',  4,  5),
    (3, '{"x":1}',  6,  7);
--#
CREATE INDEX t1x ON t1(d, a, b->>'x', c);
--#
SELECT a,
       SUM(1)                              AS t1,
       SUM(CASE WHEN b->>'x'=1 THEN 1 END) AS t2,
       SUM(c)                              AS t3,
       SUM(CASE WHEN b->>'x'=1 THEN c END) AS t4
    FROM t1;
--#
explain query plan
  SELECT a,
       SUM(1)                              AS t1,
       SUM(CASE WHEN b->>'x'=1 THEN 1 END) AS t2,
       SUM(c)                              AS t3,
       SUM(CASE WHEN b->>'x'=1 THEN c END) AS t4
    FROM t1;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b INT);
--#
INSERT INTO t1(a,b) VALUES(1,0);
--#
CREATE INDEX x1 ON t1( "y" );
--#
CREATE INDEX x2 ON t1( +"y" );
--#
CREATE INDEX x3 ON t1( +'y' );
--#
CREATE INDEX x4 ON t1( "y*" );
--#
UPDATE t1 SET b=100 WHERE (SELECT 'y') GLOB "y";
--#
UPDATE t1 SET b=200 WHERE (SELECT 'y') GLOB +"y";
--#
UPDATE t1 SET b=300 WHERE (SELECT 'y') GLOB +'y';
--#
UPDATE t1 SET b=400 WHERE (SELECT 'y') GLOB "y*";
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY, tag INT);
--#
INSERT INTO t1 VALUES (0, 7), (1, 8);
--#
CREATE TABLE t2(type INT, t1_id  INT, value  INT);
--#
INSERT INTO t2 VALUES (0, 0, 100), (0, 1, 101);
--#
CREATE INDEX t1x ON t1(-tag);
--#
SELECT u.tag, v.max_value
    FROM (SELECT tag FROM t1 GROUP BY -tag) u
    JOIN (SELECT t1.tag AS "tag", t2.type AS "type",
                 MAX(t2.value) AS "max_value"
            FROM t1
                 JOIN t2 ON t2.t1_id = t1.id
           GROUP BY t2.type, t1.tag
         ) v ON v.type = 0 AND v.tag = u.tag;
--#
CREATE TABLE t1(x INT, y TEXT);
--#
INSERT INTO t1(x,y) VALUES(1,'{b:5}');
--#
SELECT json_insert('{}', '$.a', coalesce(null,json(y)))->>'$.a.b' FROM t1;
--#
CREATE INDEX t1j ON t1(coalesce(null,json(y)));
--#
DROP INDEX t1j;
--#
SELECT json_insert('{}', '$.a', iif(1,json(y),123))->>'$.a.b' FROM t1;
--#
CREATE INDEX t1j ON t1(iif(1,json(y),123));
--#
SELECT json_insert('{}', '$.a', ifnull(NULL,json(y)))->>'$.a.b' FROM t1;
--#
CREATE INDEX t1j ON t1(ifnull(NULL,json(y)));
--#
SELECT json_insert('{}', '$.a', nullif(json(y),8))->>'$.a.b' FROM t1;
--#
CREATE INDEX t1j ON t1(nullif(json(y),8));
--#
SELECT json_insert('{}', '$.a', min('~',json(y)))->>'$.a.b' FROM t1;
--#
CREATE INDEX t1j ON t1(min('~',json(y)));
--#
SELECT json_insert('{}', '$.a', max('...',json(y)))->>'$.a.b' FROM t1;
--#
CREATE INDEX t1j ON t1(max('...',json(y)));
--#
CREATE INDEX t1j ON t1(json(y));
--#
SELECT json_insert('{}', '$.a', json(y)) FROM t1;
--#
CREATE TABLE t2(a,b,c); INSERT INTO t2 VALUES(1,2,3);
--#
CREATE INDEX t2x1 ON t2(a,b+random());
--#
CREATE INDEX t2x1 ON t2(julianday('now',a));
--#
CREATE INDEX t2x2 ON t2(a,b+(SELECT 15));
--#
CREATE TABLE e1(x,y,UNIQUE(y,substr(x,1,5)));
--#
CREATE TABLE e1(x,y,PRIMARY KEY(y,substr(x,1,5)));
--#
CREATE TABLE e1(x,y,PRIMARY KEY(y,substr(x,1,5))) WITHOUT ROWID;
--#
CREATE TABLE e1(x,y,FOREIGN KEY(substr(y,1,5)) REFERENCES t1);
--#
INSERT INTO t3 SELECT * FROM t3 WHERE rowid=10;
--#
INSERT INTO t8(a,b) VALUES(4,'BARTHMERE');
--#
DROP INDEX t8bx;
--#
CREATE UNIQUE INDEX t8bx ON t8(substr(b,2,4) COLLATE rtrim);
--#
INSERT INTO t9(a,b,c,d) VALUES(5,6,7,-8);
--#
CREATE INDEX i1 ON t1(b || 'x');
--#
SELECT 'TWOX' == (b || 'x') FROM t1 WHERE (b || 'x')>'onex'
--#
SELECT 'TWOX' == (b || 'x') COLLATE nocase  FROM t1 WHERE (b || 'x')>'onex'
--#
CREATE INDEX i2 ON t1(a+1);
--#
SELECT a+1, quote(a+1) FROM t1 ORDER BY 1;
--#
INSERT INTO t2 VALUES('.ABC');
--#
INSERT INTO t2 VALUES('.abcd');
--#
INSERT INTO t2 VALUES('.defg');
--#
INSERT INTO t2 VALUES('.DEF');
--#
SELECT x FROM t2 ORDER BY substr(x, 2) COLLATE nocase;
--#
CREATE INDEX i2 ON t2( substr(x, 2) );
--#
CREATE INDEX i3 ON t3(json_extract(x, '$.a'), json_extract(x, '$.b'));
--#
INSERT INTO t4 VALUES('.ABC', 1);
--#
INSERT INTO t4 VALUES('.abc', 2);
--#
INSERT INTO t4 VALUES('.ABC', 3);
--#
INSERT INTO t4 VALUES('.abc', 4);
--#
SELECT * FROM t4 
  WHERE substr(a, 2) = 'abc' COLLATE NOCASE
  ORDER BY substr(a, 2), b;
--#
CREATE INDEX i4 ON t4( substr(a, 2) COLLATE NOCASE, b );
--#
DROP INDEX i4;
--#
UPDATE t4 SET a = printf('%s%d',a,b);
--#
SELECT * FROM t4 ORDER BY Substr(a,-2) COLLATE nocase;
--#
SELECT * FROM t4 ORDER BY Substr(a,-2) COLLATE binary;
--#
CREATE INDEX i4 ON t4( Substr(a,-2) COLLATE nocase );
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t4 ORDER BY Substr(a,-2) COLLATE nocase;
--#
INSERT INTO t2 VALUES(2,3,4,5,6,7);
--#
CREATE INDEX t2abc ON t2(a+b+c);
--#
CREATE INDEX t2cd ON t2(c*d);
--#
CREATE INDEX t2def ON t2(d,e+25*f);
--#
SELECT sqlite_master.name 
      FROM sqlite_master, explain('UPDATE t2 SET b=b+1')
     WHERE explain.opcode LIKE 'Open%'
       AND sqlite_master.rootpage=explain.p2
     ORDER BY 1;
--#
SELECT sqlite_master.name 
      FROM sqlite_master, explain('UPDATE t2 SET c=c+1')
     WHERE explain.opcode LIKE 'Open%'
       AND sqlite_master.rootpage=explain.p2
     ORDER BY 1;
--#
SELECT sqlite_master.name 
      FROM sqlite_master, explain('UPDATE t2 SET c=c+1, f=NULL')
     WHERE explain.opcode LIKE 'Open%'
       AND sqlite_master.rootpage=explain.p2
     ORDER BY 1;
--#
CREATE TABLE t5(a INTEGER, b INTEGER);
--#
INSERT INTO t5 VALUES(2, 4), (3, 9);
--#
SELECT * FROM t5 WHERE abs(a)=2 or abs(b)=9;
--#
CREATE INDEX t5a ON t5( abs(a) );
--#
CREATE INDEX t5b ON t5( abs(b) );
--#
CREATE TABLE x1(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO x1 VALUES
      (1, 123), (2, '123'), (3, '123abc'), (4, 123.0), (5, 1234);
--#
SELECT a, b FROM x1 WHERE CAST(b AS INTEGER) = 123;
--#
CREATE INDEX x1i ON x1( CAST(b AS INTEGER) );
--#
SELECT a, b FROM x1 WHERE CAST(b AS TEXT) = 123;
--#
CREATE INDEX x1i2 ON x1( CAST(b AS TEXT) );
--#
CREATE TABLE IF NOT EXISTS t0(c0);
--#
INSERT INTO t0(c0) VALUES (-9223372036854775808);
--#
SELECT sql FROM sqlite_master WHERE tbl_name = 't0';
--#
CREATE INDEX i0 ON t0(c0);
--#
CREATE INDEX i0 ON t0(c0) WHERE c0 NOT NULL;
--#
SELECT * FROM t0 WHERE ~('' BETWEEN t0.c0 AND TRUE);
--#
SELECT ~('' BETWEEN t0.c0 AND TRUE) FROM t0;
--#
INSERT INTO t1 VALUES(1, 2), (3, 4);
--#
CREATE INDEX t1x ON t1(a, abs(b));
--#
INSERT INTO t1(a,b) VALUES(4,4),(5,-5),(5,20),(6,6);
--#
INSERT INTO t2(c,d) VALUES(100,1),(200,1),(300,2);
--#
SELECT *,
    (SELECT max(c+abs(b)) FROM t2 GROUP BY d ORDER BY d LIMIT 1) AS subq
   FROM t1 WHERE a=5;
--#
CREATE INDEX t1x ON t1 (b, +b COLLATE NOCASE);
--#
INSERT INTO t1(a,b) VALUES(1,'abcde');
--#
SELECT * FROM t1 AS a0
   WHERE (SELECT count(a0.b=+a0.b COLLATE NOCASE IN (b)) FROM t1 GROUP BY 2.5)
   ORDER BY a0.b;
--#
CREATE TABLE t2(a TEXT);
--#
INSERT INTO t2 VALUES('alice'),('bob'),('cindy'),('david');
--#
CREATE INDEX t2x ON t2 (+a COLLATE NOCASE);
--#
SELECT count(+a COLLATE NOCASE IN (SELECT 1)) AS x
    FROM t2
   GROUP BY SUBSTR(0,0);
--#
CREATE TABLE t3 (a INT, b AS (-a));
--#
CREATE INDEX t3x ON t3(b, a);
--#
INSERT INTO t3(a) VALUES(44);
--#
SELECT * FROM t3 AS a0
   WHERE (SELECT sum(-a0.a=b) FROM t3 GROUP BY b)
   GROUP BY b;
--#
CREATE INDEX i0 ON t0(ABS(c0));
--#
CREATE INDEX t1abc ON t1(refcnt(a+b+c));
--#
UPDATE t1 SET d=d+1;
--#
CREATE TABLE t1(a, j);
--#
INSERT INTO t1 VALUES(1, '{x:"one"}');
--#
INSERT INTO t1 VALUES(2, '{x:"two"}');
--#
INSERT INTO t1 VALUES(3, '{x:"three"}');
--#
CREATE INDEX i1 ON t1( json_extract(j, '$.x') );
--#
CREATE INDEX i2 ON t1( a, json_extract(j, '$.x') );
--#
CREATE TABLE t1(a, b, j);
--#
CREATE INDEX i1 ON t1( a, json_extract(j, '$.x') );
--#
INSERT INTO t1 VALUES(randomblob(202));
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --     2
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --     4
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --     8
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --    16
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --    32
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --    64
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --   128
--#
INSERT INTO t1 SELECT randomblob(202) FROM t1;     --   256
--#
CREATE TABLE t1(t,u,v,w,x,y,z);
--#
INSERT INTO t1 VALUES(
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30)
    );
--#
INSERT INTO t1 SELECT 
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30) FROM t1;         -- 2
--#
INSERT INTO t1 SELECT 
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30) FROM t1;         -- 4
--#
INSERT INTO t1 SELECT 
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30) FROM t1;         -- 8
--#
INSERT INTO t1 SELECT 
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30) FROM t1;         -- 16
--#
INSERT INTO t1 SELECT 
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30) FROM t1;         -- 32
--#
INSERT INTO t1 SELECT 
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30) FROM t1;         -- 64
--#
INSERT INTO t1 SELECT 
      randomblob(30), randomblob(30), randomblob(30), randomblob(30),
      randomblob(30), randomblob(30), randomblob(30) FROM t1;         -- 128
--#
INSERT INTO t1 VALUES(randomblob(11000));
--#
INSERT INTO t1 SELECT randomblob(11001) FROM t1;     --     2
--#
INSERT INTO t1 SELECT randomblob(11002) FROM t1;     --     4
--#
INSERT INTO t1 SELECT randomblob(11003) FROM t1;     --     8
--#
INSERT INTO t1 SELECT randomblob(11004) FROM t1;     --    16
--#
INSERT INTO t1 SELECT randomblob(11005) FROM t1;     --    32
--#
INSERT INTO t1 SELECT randomblob(11006) FROM t1;     --    64
--#
INSERT INTO t1 SELECT randomblob(11007) FROM t1;     --   128
--#
INSERT INTO t1 SELECT randomblob(11008) FROM t1;     --   256
--#
INSERT INTO t1 SELECT randomblob(11009) FROM t1;     --   512
--#
INSERT INTO t1 SELECT randomblob(11005) FROM t1;     --    64
--#
CREATE INDEX i1 ON t1(t,u,v,w,x,y,z)
--#
CREATE TABLE reallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallyreallylongname(a PRIMARY KEY) WITHOUT ROWID;
--#
SELECT sqlite_compileoption_used('THREADSAFE=0')
--#
CREATE TABLE t11a AS SELECT '123456789' AS x;
--#
CREATE TABLE t11b (a INTEGER PRIMARY KEY, b, c);
--#
INSERT INTO t11b SELECT x, x, x FROM t11a;
--#
SELECT quote(a), quote(b), quote(c) FROM t11b;
--#
CREATE TABLE t12a(a,b,c,d,e,f,g);
--#
INSERT INTO t12a VALUES(101,102,103,104,105,106,107);
--#
CREATE TABLE t12b(x);
--#
INSERT INTO t12b(x,rowid,x,x,x,x,x) SELECT * FROM t12a;
--#
SELECT rowid, x FROM t12b;
--#
CREATE TABLE tab1( value INTEGER);
--#
INSERT INTO tab1 (value, _rowid_) values( 11, 1);
--#
INSERT INTO tab1 (value, _rowid_) SELECT 22,999;
--#
SELECT * FROM tab1;
--#
CREATE TABLE t12c(a, b DEFAULT 'xyzzy', c);
--#
INSERT INTO t12c(a, rowid, c) SELECT 'one', 999, 'two';
--#
SELECT * FROM t12c;
--#
DROP TABLE IF EXISTS t13;
--#
CREATE TABLE t13(a INTEGER PRIMARY KEY,b UNIQUE);
--#
CREATE INDEX t13x1 ON t13(-b=b);
--#
INSERT INTO t13 VALUES(1,5),(6,2);
--#
REPLACE INTO t13 SELECT b,0 FROM t13;
--#
SELECT * FROM t13 ORDER BY +b;
--#
DROP TABLE IF EXISTS t14;
--#
CREATE TABLE t14(x INTEGER PRIMARY KEY);
--#
INSERT INTO t14 VALUES(CASE WHEN 1 THEN null END);
--#
SELECT x FROM t14;
--#
INSERT INTO t2 VALUES(4, randomblob(31000));
--#
INSERT INTO t2 VALUES(4, randomblob(32000));
--#
INSERT INTO t2 VALUES(4, randomblob(33000));
--#
REPLACE INTO t1 SELECT a, b FROM t2;
--#
SELECT a, length(b) FROM t1;
--#
CREATE UNIQUE INDEX t2b ON t2(b);
--#
INSERT INTO t2(a,b) VALUES(1,1),(2,2),(3,3),(4,4);
--#
CREATE TABLE fire(x);
--#
CREATE TRIGGER t2r1 AFTER DELETE ON t2 BEGIN
    INSERT INTO fire VALUES(old.a);
  END;
--#
UPDATE OR REPLACE t2 SET a=4, b=3 WHERE a=1;
--#
SELECT *, 'x' FROM t2 ORDER BY a;
--#
SELECT x FROM fire ORDER BY x;
--#
DELETE FROM fire;
--#
UPDATE OR REPLACE t2 SET a=1, b=3 WHERE a=1;
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY, b INT, c INT, d INT);
--#
CREATE UNIQUE INDEX t3bpi ON t3(b) WHERE c<=d;
--#
CREATE UNIQUE INDEX t3d ON t3(d);
--#
INSERT INTO t3(a,b,c,d) VALUES(1,1,1,1),(2,1,3,2),(3,4,5,6);
--#
CREATE TRIGGER t3r1 AFTER DELETE ON t3 BEGIN
    SELECT 'hi';
  END;
--#
REPLACE INTO t3(a,b,c,d) VALUES(4,4,8,9);
--#
SELECT *, 'x' FROM t3 ORDER BY a;
--#
REPLACE INTO t3(a,b,c,d) VALUES(5,1,11,2);
--#
DROP TRIGGER t3r1;
--#
CREATE TRIGGER t3r1 AFTER DELETE ON t3 BEGIN
    INSERT INTO t3(b,c,d) VALUES(old.b,old.c,old.d);
  END;
--#
CREATE TABLE t0(c0,c1);
--#
CREATE UNIQUE INDEX i0 ON t0(c0);
--#
INSERT INTO t0(c0,c1) VALUES(123,1);
--#
CREATE TRIGGER tr0 AFTER DELETE ON t0
  BEGIN
    INSERT INTO t0 VALUES(123,2);
  END;
--#
REPLACE INTO t0(c0,c1) VALUES(123,3);
--#
CREATE TRIGGER tr3 AFTER DELETE ON t1 BEGIN
    INSERT INTO t1 VALUES(1, 'three');
  END;
--#
REPLACE INTO t1 VALUES(1, 'two');
--#
CREATE TABLE c1(c, d REFERENCES p1(b) ON DELETE CASCADE);
--#
CREATE TRIGGER tr6 AFTER DELETE ON c1 BEGIN
    INSERT INTO p1 VALUES(4, 1);
  END;
--#
INSERT INTO c1 VALUES(2, 1);
--#
REPLACE INTO p1 VALUES(3, 1);2
--#
PRAGMA temp.recursive_triggers = true;
--#
CREATE TABLE t0(aa, bb);
--#
CREATE UNIQUE INDEX t0bb ON t0(bb);
--#
CREATE TRIGGER "r17.1" BEFORE DELETE ON t0
    BEGIN INSERT INTO t0(aa,bb) VALUES(99,1);
  END;
--#
INSERT INTO t0(aa,bb) VALUES(10,20);
--#
REPLACE INTO t0(aa,bb) VALUES(30,20);
--#
CREATE TABLE t1(a, b UNIQUE, c UNIQUE);
--#
INSERT INTO t1(a,b,c) VALUES(1,1,1),(2,2,2),(3,3,3),(4,4,4);
--#
CREATE TRIGGER "r17.3" AFTER DELETE ON t1 WHEN OLD.c<>3 BEGIN
    INSERT INTO t1(rowid,a,b,c) VALUES(100,100,100,3);
  END;
--#
REPLACE INTO t1(rowid,a,b,c) VALUES(200,1,2,3);
--#
INSERT INTO test1 VALUES(1,2,3)
--#
INSERT INTO sqlite_master VALUES(1,2,3,4)
--#
CREATE TABLE test1(one int, two int, three int)
--#
INSERT INTO test1 VALUES(1,2)
--#
INSERT INTO test1 VALUES(1,2,3,4)
--#
INSERT INTO test1(one,two) VALUES(1,2,3,4)
--#
INSERT INTO test1(one,two) VALUES(1)
--#
INSERT INTO test1(one,four) VALUES(1,2)
--#
SELECT * FROM test1
--#
INSERT INTO test1 VALUES(4,5,6)
--#
SELECT * FROM test1 ORDER BY one
--#
INSERT INTO test1 VALUES(7,8,9)
--#
INSERT INTO test1(one,two) VALUES(1,2)
--#
INSERT INTO test1(two,three) VALUES(5,6)
--#
INSERT INTO test1(three,one) VALUES(7,8)
--#
CREATE TABLE test2(
      f1 int default -111, 
      f2 real default +4.32,
      f3 int default +222,
      f4 int default 7.89
    )
--#
SELECT * from test2
--#
INSERT INTO test2(f1,f3) VALUES(+10,-10)
--#
SELECT * FROM test2
--#
INSERT INTO test2(f2,f4) VALUES(1.23,-3.45)
--#
SELECT * FROM test2 WHERE f1==-111
--#
INSERT INTO test2(f1,f2,f4) VALUES(77,+1.23,3.45)
--#
SELECT * FROM test2 WHERE f1==77
--#
DROP TABLE test2;
--#
CREATE TABLE test2(
      f1 int default 111, 
      f2 real default -4.32,
      f3 text default hi,
      f4 text default 'abc-123',
      f5 varchar(10)
    )
--#
INSERT INTO test2(f2,f4) VALUES(-2.22,'hi!')
--#
INSERT INTO test2(f1,f5) VALUES(1,'xyzzy')
--#
SELECT * FROM test2 ORDER BY f1
--#
DELETE FROM test2;
--#
CREATE INDEX index9 ON test2(f1,f2);
--#
CREATE INDEX indext ON test2(f4,f5);
--#
SELECT * from test2;
--#
INSERT INTO test2(f2,f4) VALUES(-3.33,'hum')
--#
SELECT * FROM test2 WHERE f1='111' AND f2=-3.33
--#
INSERT INTO test2(f1,f2,f5) VALUES(22,-4.44,'wham')
--#
SELECT * FROM test2 WHERE f1=22 AND f2=-4.44
--#
INSERT INTO t3 VALUES(1+2+3,4,5);
--#
INSERT INTO t3 VALUES((SELECT max(a) FROM t3)+1,5,6);
--#
SELECT max(a) FROM t3
--#
SELECT * FROM t3 ORDER BY a;
--#
INSERT INTO t3 VALUES((SELECT b FROM t3 WHERE a=0),6,7);
--#
SELECT b FROM t3 WHERE a = 0
--#
SELECT b,c FROM t3 WHERE a IS NULL;
--#
INSERT INTO t3 VALUES(min(1,2,3),max(1,2,3),99);
--#
SELECT * FROM t3 WHERE c=99;
--#
CREATE TEMP TABLE t4(x);
--#
INSERT INTO t4 VALUES(1);
--#
INSERT INTO t4 SELECT x+1 FROM t4;
--#
EXPLAIN INSERT INTO t4 SELECT x+2 FROM t4;
--#
SELECT rootpage FROM sqlite_master WHERE name='test1';
--#
SELECT rootpage FROM sqlite_temp_master WHERE name='t4';
--#
INSERT INTO t4 SELECT one FROM test1 WHERE three=7;
--#
EXPLAIN INSERT INTO t4 SELECT one FROM test1;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b UNIQUE);
--#
INSERT INTO t1 VALUES(2,3);
--#
SELECT b FROM t1 WHERE b=2;
--#
REPLACE INTO t1 VALUES(1,4);
--#
UPDATE OR REPLACE t1 SET a=2 WHERE b=4;
--#
SELECT * FROM t1 WHERE b=3;
--#
INSERT INTO t1 SELECT max(a) FROM t1;
--#
INSERT INTO t3 SELECT * FROM (SELECT * FROM t3 UNION ALL SELECT 1,2,3)
--#
INSERT INTO t5 VALUES(2);
--#
INSERT INTO t5 VALUES(3);
--#
INSERT INTO t5(rowid, x) SELECT nullif(x*2+10,14), x+100 FROM t5;
--#
CREATE TABLE t6(x INTEGER PRIMARY KEY, y);
--#
INSERT INTO t6 VALUES(1,1);
--#
INSERT INTO t6 VALUES(2,2);
--#
INSERT INTO t6 VALUES(3,3);
--#
INSERT INTO t6 SELECT nullif(y*2+10,14), y+100 FROM t6;
--#
SELECT x, y FROM t6;
--#
CREATE TABLE t10(a,b,c);
--#
INSERT INTO t10 VALUES(1,2,3), (4,5,6), (7,8,9);
--#
INSERT INTO t3 VALUES((SELECT max(a) FROM t3)+1,t3.a,6);
--#
INSERT INTO t3 VALUES(notafunc(2,3),2,3);
--#
INSERT INTO t10 VALUES(11,12,13), (14,15), (16,17,28);
--#
CREATE TABLE t5(a, b, c DEFAULT 'c', d);
--#
INSERT INTO t5(a) SELECT 456 UNION ALL SELECT 123 ORDER BY 1;
--#
SELECT * FROM t5 ORDER BY rowid;
--#
CREATE VIRTUAL TABLE t0 USING fts4(a);
--#
INSERT INTO t0 SELECT 0 UNION SELECT 0 AS 'x' ORDER BY x;
--#
CREATE TABLE d1(n int, log int);
--#
SELECT * FROM d1 ORDER BY n
--#
CREATE TABLE t1(log int, cnt int);
--#
EXPLAIN INSERT INTO t1 SELECT log, count(*) FROM d1 GROUP BY log;
--#
INSERT INTO t1 SELECT log, count(*) FROM d1 GROUP BY log;
--#
SELECT * FROM t1 ORDER BY log
--#
INSERT INTO t1 
       SELECT log, count(*) FROM d1 GROUP BY log
       EXCEPT SELECT n-1,log FROM d1;
--#
SELECT * FROM t1 ORDER BY log;
--#
PRAGMA count_changes=off;
--#
INSERT INTO t1 
       SELECT log, count(*) FROM d1 GROUP BY log
       INTERSECT SELECT n-1,log FROM d1;
--#
CREATE INDEX i1 ON t1(log);
--#
CREATE INDEX i2 ON t1(cnt);
--#
INSERT INTO t1 SELECT log, count() FROM d1 GROUP BY log;
--#
SELECT cnt FROM t1 WHERE log=3
--#
SELECT log FROM t1 WHERE cnt=4 ORDER BY log
--#
INSERT INTO t3(a,c) SELECT * FROM t4;
--#
INSERT INTO t3(c,b) SELECT * FROM t4;
--#
INSERT INTO t3(c,a,b) SELECT x, 'hi', y FROM t4;
--#
SELECT * from t4;
--#
INSERT INTO t4 VALUES(2,4);
--#
INSERT INTO t4 VALUES(3,6);
--#
INSERT INTO t4 VALUES(4,8);
--#
INSERT INTO t4 VALUES(5,10);
--#
INSERT INTO t4 VALUES(6,12);
--#
INSERT INTO t4 VALUES(7,14);
--#
INSERT INTO t4 VALUES(8,16);
--#
INSERT INTO t4 VALUES(9,18);
--#
INSERT INTO t4 VALUES(10,20);
--#
INSERT INTO t4 SELECT x+(SELECT max(x) FROM t4),y FROM t4;
--#
SELECT max(x) FROM t4
--#
INSERT INTO t4 SELECT x+max_x_t4() ,y FROM t4;
--#
UPDATE t4 SET y='lots of data for the row where x=' || x
                     || ' and y=' || y || ' - even more data to fill space';
--#
INSERT INTO t4 SELECT x+(SELECT max(x)+1 FROM t4),y FROM t4;
--#
SELECT count(*) from t4;
--#
INSERT INTO t4 SELECT x+max_x_t4()+1,y FROM t4;
--#
DELETE FROM t4 WHERE x!=123;
--#
CREATE TABLE Dependencies(depId integer primary key,
        class integer, name str, flag str);
--#
CREATE TEMPORARY TABLE DepCheck(troveId INT, depNum INT,
        flagCount INT, isProvides BOOL, class INTEGER, name STRING,
        flag STRING);
--#
INSERT INTO DepCheck 
         VALUES(-1, 0, 1, 0, 2, 'libc.so.6', 'GLIBC_2.0');
--#
INSERT INTO Dependencies 
         SELECT DISTINCT 
             NULL, 
             DepCheck.class, 
             DepCheck.name, 
             DepCheck.flag 
         FROM DepCheck LEFT OUTER JOIN Dependencies ON 
             DepCheck.class == Dependencies.class AND 
             DepCheck.name == Dependencies.name AND 
             DepCheck.flag == Dependencies.flag 
         WHERE 
             Dependencies.depId is NULL;
--#
INSERT INTO t2 SELECT a, 3 FROM t2 WHERE a = 1;
--#
INSERT INTO t2 SELECT (SELECT a FROM t2), 4;
--#
CREATE TABLE log(x UNIQUE, y);
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
      UPDATE log SET y=y+1 WHERE x=new.a;
      INSERT OR IGNORE INTO log VALUES(new.a, 1);
    END;
--#
INSERT INTO t1 VALUES('hello','world');
--#
INSERT INTO t1 VALUES(5,10);
--#
SELECT * FROM log ORDER BY x;
--#
INSERT INTO t1 SELECT a, b+10 FROM t1;
--#
CREATE TABLE log2(x PRIMARY KEY,y);
--#
CREATE TRIGGER r2 BEFORE INSERT ON t1 BEGIN
      UPDATE log2 SET y=y+1 WHERE x=new.b;
      INSERT OR IGNORE INTO log2 VALUES(new.b,1);
    END;
--#
INSERT INTO t1 VALUES(453,'hi');
--#
SELECT * FROM log2 ORDER BY x;
--#
SELECT 'a:', x, y FROM log UNION ALL 
          SELECT 'b:', x, y FROM log2 ORDER BY x;
--#
SELECT 'a:', x, y FROM log UNION ALL 
          SELECT 'b:', x, y FROM log2 ORDER BY x, y;
--#
CREATE TABLE t2(
      a INTEGER PRIMARY KEY,
      b DEFAULT 'b',
      c DEFAULT 'c'
    );
--#
CREATE TABLE t2dup(a,b,c);
--#
CREATE TRIGGER t2r1 BEFORE INSERT ON t2 BEGIN
      INSERT INTO t2dup(a,b,c) VALUES(new.a,new.b,new.c);
    END;
--#
INSERT INTO t2(a) VALUES(123);
--#
INSERT INTO t2(b) VALUES(234);
--#
INSERT INTO t2(c) VALUES(345);
--#
SELECT * FROM t2dup;
--#
DELETE FROM t2dup;
--#
INSERT INTO t2(a) SELECT 1 FROM t1 LIMIT 1;
--#
INSERT INTO t2(b) SELECT 987 FROM t1 LIMIT 1;
--#
INSERT INTO t2(c) SELECT 876 FROM t1 LIMIT 1;
--#
CREATE TRIGGER t3r1 BEFORE INSERT on t3 WHEN nosuchcol BEGIN
      SELECT 'illegal WHEN clause';
    END;
--#
CREATE TRIGGER t4r1 AFTER INSERT on t4 WHEN nosuchcol BEGIN
      SELECT 'illegal WHEN clause';
    END;
--#
CREATE TABLE t5(
      a INTEGER PRIMARY KEY,
      b DEFAULT 'xyz'
    );
--#
CREATE TABLE t6(x,y DEFAULT 4.3, z DEFAULT x'6869');
--#
INSERT INTO t1 VALUES(randstr(10,400),randstr(10,400),randstr(10,400));
--#
UPDATE t1 SET a = randstr(10,10) WHERE (rowid%4)==0;
--#
INSERT INTO t1 SELECT randstr(10,400), randstr(10,400), c FROM t1;
--#
INSERT INTO t3 VALUES(1,2,3)
--#
INSERT INTO t4 VALUES(1,2,3)
--#
SELECT name FROM sqlite_master WHERE type = 'table'
--#
CREATE TABLE t8(
    rid INTEGER,
    pid INTEGER,
    mid INTEGER,
    px INTEGER DEFAULT(0) CHECK(px IN(0, 1))
  );
--#
CREATE TEMP TABLE x(
    rid INTEGER,
    pid INTEGER,
    mid INTEGER,
    px INTEGER DEFAULT(0) CHECK(px IN(0, 1))
  );
--#
CREATE INDEX t9a ON t9(a);
--#
CREATE INDEX t9b ON t9(b) WHERE c=0;
--#
INSERT INTO t9 VALUES(1, 1, 1);
--#
INSERT INTO t9 VALUES(2, 2, 2);
--#
INSERT INTO t9 VALUES(3, 3, 3);
--#
CREATE INDEX t10a ON t10(a);
--#
CREATE INDEX t10b ON t10(b) WHERE c=0;
--#
INSERT INTO t10 SELECT * FROM t9;
--#
INSERT INTO t1(x) VALUES(5 COLLATE xyzzy) UNION SELECT 0;
--#
CREATE TABLE t1(a int, b int, check(b>a));
--#
CREATE TABLE t2(x int, y int);
--#
CREATE VIEW v2 AS SELECT y, x FROM t2;
--#
CREATE TABLE t3(a int, b int);
--#
INSERT INTO t2 VALUES(9,1);
--#
INSERT INTO t1 SELECT 4, 8;
--#
INSERT INTO t2 SELECT y, x FROM t2;
--#
INSERT INTO t3 SELECT * FROM t2 LIMIT 1;
--#
INSERT INTO t3 SELECT DISTINCT * FROM t2;
--#
INSERT INTO dest SELECT * FROM src;
--#
SELECT * FROM dest;
--#
DROP TABLE dest;
--#
DROP TABLE src;
--#
CREATE TABLE t4(a, b, UNIQUE(a,b))
--#
INSERT INTO t4 VALUES(NULL,0);
--#
CREATE INDEX t2_i2 ON t2(x, y COLLATE nocase);
--#
CREATE INDEX t2_i1 ON t2(x ASC, y DESC);
--#
CREATE INDEX t3_i1 ON t3(a, b);
--#
DROP INDEX t2_i2;
--#
DROP INDEX t2_i1;
--#
CREATE INDEX t2_i1 ON t2(x ASC, y ASC);
--#
CREATE INDEX t2_i1 ON t2(x ASC, y COLLATE RTRIM);
--#
CREATE TABLE t6a(x CHECK( x<>'abc' ));
--#
INSERT INTO t6a VALUES('ABC');
--#
SELECT * FROM t6a;
--#
CREATE TABLE t6b(x CHECK( x<>'abc' COLLATE nocase ));
--#
DROP TABLE t6b;
--#
CREATE TABLE t6b(x CHECK( x COLLATE nocase <>'abc' ));
--#
CREATE TABLE t7a(x INTEGER PRIMARY KEY); INSERT INTO t7a VALUES(123);
--#
CREATE TABLE t7b(y INTEGER REFERENCES t7a);
--#
CREATE TABLE t7c(z INT);  INSERT INTO t7c VALUES(234);
--#
INSERT INTO t7b SELECT * FROM t7c;
--#
SELECT * FROM t7b;
--#
DELETE FROM t7b;
--#
SELECT * FROM t7b
--#
DELETE FROM t7b; DELETE FROM t7c;
--#
INSERT INTO t7c VALUES(123);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY ON CONFLICT REPLACE, b);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY ON CONFLICT REPLACE, y);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY ON CONFLICT IGNORE, b);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY ON CONFLICT IGNORE, y);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY ON CONFLICT FAIL, b);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY ON CONFLICT FAIL, y);
--#
INSERT INTO t2 VALUES(-99,100);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY ON CONFLICT ABORT, b);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY ON CONFLICT ABORT, y);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY ON CONFLICT ROLLBACK, b);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY ON CONFLICT ROLLBACK, y);
--#
INSERT INTO x SELECT * FROM t8
--#
INSERT INTO x     SELECT * FROM t8  RETURNING *
--#
INSERT INTO t1 SELECT * FROM v2;
--#
INSERT INTO t1 SELECT * FROM t2 LIMIT 1;
--#
INSERT INTO t1 SELECT DISTINCT * FROM t2;
--#
INSERT INTO t2 SELECT a, b FROM nosuchtable
--#
INSERT INTO t4 SELECT * FROM t5;
--#
INSERT INTO t6b SELECT * FROM t6a;
--#
CREATE TABLE MAIN(Id INTEGER, Id1 INTEGER);
--#
CREATE TABLE B(Id INTEGER, Id1 INTEGER);
--#
CREATE VIEW v1 AS SELECT * FROM B;
--#
CREATE VIEW v2 AS SELECT * FROM MAIN;
--#
INSERT INTO MAIN(Id,Id1) VALUES(2,3);
--#
INSERT INTO B(Id,Id1) VALUES(2,3);
--#
INSERT INTO B 
        SELECT * FROM B UNION ALL 
        SELECT * FROM MAIN WHERE exists (select * FROM B WHERE B.Id = MAIN.Id);
--#
SELECT * FROM B;
--#
INSERT INTO B SELECT * FROM B;
--#
INSERT INTO B
        SELECT * FROM MAIN WHERE exists (select * FROM B WHERE B.Id = MAIN.Id);
--#
INSERT INTO b 
    SELECT * FROM main 
    WHERE id > 10 AND (SELECT count(*) FROM v2 GROUP BY main.id)
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, d DEFAULT true);
--#
INSERT INTO t1 DEFAULT VALUES;
--#
SELECT coalesce(instr(NULL,'abc'), 999);
--#
SELECT coalesce(instr('abc',NULL), 999);
--#
SELECT coalesce(instr(NULL,NULL), 999);
--#
SELECT instr(X'', 'abc')
--#
INSERT INTO x1 VALUES(X'', 'abc');
--#
SELECT instr(a, b) FROM x1;
--#
CREATE TABLE t0(c0 PRIMARY KEY, c1);
--#
INSERT INTO t0(c0) VALUES (x'bb'), (0);
--#
SELECT COUNT(*) FROM t0 WHERE INSTR(x'aabb', t0.c0) ORDER BY t0.c0, t0.c1;
--#
SELECT quote(c0) FROM t0 WHERE INSTR(x'aabb', t0.c0) ORDER BY t0.c0, t0.c1;
--#
INSERT INTO t1(x) VALUES('text'),(x'bb');
--#
SELECT quote(x) FROM t1 WHERE instr(x'aabb',x);
--#
SELECT quote(x) FROM t1 WHERE x>'zzz' AND instr(x'aabb',x);
--#
SELECT instr('abcdefg','a');
--#
SELECT instr('abcdefg','b');
--#
SELECT instr('abcdefg','c');
--#
SELECT instr('abcdefg','d');
--#
SELECT instr('abcdefg','e');
--#
SELECT instr('abcdefg','f');
--#
SELECT instr('abcdefg','g');
--#
SELECT instr('abcdefg','h');
--#
SELECT instr('abcdefg','abcdefg');
--#
SELECT instr('abcdefg','abcdefgh');
--#
SELECT instr('abcdefg','bcdefg');
--#
SELECT instr('abcdefg','bcdefgh');
--#
SELECT instr('abcdefg','cdefg');
--#
SELECT instr('abcdefg','cdefgh');
--#
SELECT instr('abcdefg','defg');
--#
SELECT instr('abcdefg','defgh');
--#
SELECT instr('abcdefg','efg');
--#
SELECT instr('abcdefg','efgh');
--#
SELECT instr('abcdefg','fg');
--#
SELECT instr('abcdefg','fgh');
--#
SELECT coalesce(instr('abcdefg',NULL),'nil');
--#
SELECT coalesce(instr(NULL,'x'),'nil');
--#
SELECT instr(12345,34);
--#
SELECT instr(123456.78,34);
--#
SELECT instr(123456.78,x'3334');
--#
SELECT instr('äbcdefg','efg');
--#
SELECT instr('€xyzzy','xyz');
--#
SELECT instr('abc€xyzzy','xyz');
--#
SELECT instr('abc€xyzzy','€xyz');
--#
SELECT instr('abc€xyzzy','c€xyz');
--#
SELECT instr(x'0102030405',x'01');
--#
SELECT instr(x'0102030405',x'02');
--#
SELECT instr(x'0102030405',x'03');
--#
SELECT instr(x'0102030405',x'04');
--#
SELECT instr(x'0102030405',x'05');
--#
SELECT instr(x'0102030405',x'06');
--#
SELECT instr(x'0102030405',x'0102030405');
--#
SELECT instr(x'0102030405',x'02030405');
--#
SELECT instr(x'0102030405',x'030405');
--#
SELECT instr(x'0102030405',x'0405');
--#
SELECT instr(x'0102030405',x'0506');
--#
SELECT instr(x'0102030405',x'');
--#
SELECT instr(x'',x'');
--#
SELECT instr('','');
--#
SELECT instr('abcdefg','');
--#
SELECT instr(x'78c3a4e282ac79','x');
--#
SELECT instr(x'78c3a4e282ac79','y');
--#
SELECT instr(x'78c3a4e282ac79',x'79');
--#
SELECT instr(x'78c3a4e282ac79',x'7a');
--#
SELECT instr(x'78c3a4e282ac79',x'78');
--#
SELECT instr(x'78c3a4e282ac79',x'a4');
--#
SELECT instr('xä€y',x'79');
--#
SELECT instr('xä€y',x'a4');
--#
INSERT INTO h1 VALUES('abcdefg%200hijkl', randomblob(200));
--#
INSERT INTO h1 SELECT b, a FROM h1;
--#
SELECT instr(h, n) FROM t1
--#
SELECT rowid FROM h1 WHERE instr(a,b)
--#
SELECT b FROM t1 WHERE a IN (12,34,56,78) ORDER BY a
--#
SELECT type, name FROM temp.sqlite_master
     ORDER BY name
--#
DROP TABLE ia1
--#
SELECT b FROM t1 WHERE a IN ia3 ORDER BY a
--#
SELECT count(b) FROM t1 WHERE a NOT IN ia3 ORDER BY a
--#
REPLACE INTO t1 SELECT * FROM t2;
--#
DELETE FROM t1 WHERE a NOT IN ia1;
--#
DELETE FROM t1 WHERE a IN ia1;
--#
CREATE TEMP TABLE t3(p,q);
--#
SELECT count(*) FROM t3 WHERE p IN ia1;
--#
INSERT INTO t1 VALUES(1,randstr(300,400));
--#
INSERT INTO t1 SELECT a+1, randstr(300,400) FROM t1;
--#
INSERT INTO t1 SELECT a+2, a || '-' || b FROM t1;
--#
INSERT INTO t1 SELECT a+4, a || '-' || b FROM t1;
--#
INSERT INTO t1 SELECT a+8, a || '-' || b FROM t1;
--#
INSERT INTO t1 SELECT a+16, a || '-' || b FROM t1;
--#
INSERT INTO t1 SELECT a+32, a || '-' || b FROM t1;
--#
UPDATE t1 SET b=substr(b,-5,5);
--#
SELECT count(*) from t1;
--#
SELECT md5sum(a || b) FROM t1;
--#
CREATE TEMP TABLE t2(x,y);
--#
SELECT name FROM sqlite_temp_master;
--#
INSERT INTO t2 SELECT round(a/10), randstr(50,80), randstr(50,60) FROM t1;
--#
CREATE INDEX fake ON fake1(a COLLATE fake_collation, b, c DESC);
--#
SELECT md5sum(a || b) FROM t1
--#
WITH ii(i) AS ( VALUES(1) UNION ALL SELECT i+1 FROM ii WHERE i<1000 )
  INSERT INTO t1 SELECT i, i FROM ii;
--#
CREATE TEMP TABLE z1(a, b);
--#
INSERT INTO z1 SELECT * FROM t1;
--#
SELECT count(*) FROM t1
  UNION ALL
  SELECT count(*) FROM z1
--#
PRAGMA wal_autocheckpoint = 10
--#
CREATE TABLE t2(x, y)
--#
CREATE TABLE t3(x, y)
--#
CREATE TABLE t4(x, y)
--#
SELECT * FROM z1
--#
CREATE TABLE t16a(id "INTEGER" PRIMARY KEY AUTOINCREMENT, b [TEXT], c `INT`);
--#
PRAGMA table_info=t16a;
--#
CREATE TABLE t17(x INTEGER PRIMARY KEY, y TEXT);
--#
INSERT INTO t17(x,y) VALUES(123,'elephant'),(248,'giraffe');
--#
CREATE INDEX t17x ON t17(x);
--#
DELETE FROM t17 WHERE x=99 OR x<130;
--#
SELECT * FROM t17;
--#
DROP INDEX t17x;
--#
DELETE FROM t17;
--#
CREATE UNIQUE INDEX t17x ON t17(abs(x));
--#
DELETE FROM t17 WHERE abs(x) IS NULL OR abs(x)<130;
--#
UPDATE t17 SET y='ostrich' WHERE abs(x)=248;
--#
SELECT * FROM t17 ORDER BY +x;
--#
CREATE TABLE t1(a TEXT PRIMARY KEY, b, c);
--#
SELECT name FROM sqlite_master
    WHERE type='index' AND tbl_name='t1';
--#
INSERT INTO t1 VALUES(5,'hello','world');
--#
SELECT rowid, * FROM t1;
--#
INSERT INTO t1 VALUES(5,'second','entry');
--#
INSERT INTO t1 VALUES(6,'second','entry');
--#
INSERT INTO t1(b,c) VALUES('one','two');
--#
UPDATE t1 SET a=4 WHERE b='one';
--#
SELECT * FROM t1 WHERE a==4;
--#
EXPLAIN QUERY PLAN
    SELECT * FROM t1 WHERE a==4;
--#
INSERT INTO t1 VALUES('x','y','z');
--#
INSERT INTO t1 VALUES('','y','z');
--#
INSERT INTO t1 VALUES(3.4,'y','z');
--#
INSERT INTO t1 VALUES(-3,'y','z');
--#
SELECT * FROM t1 WHERE b=='y'
--#
SELECT * FROM t1 WHERE b=='y' AND rowid<0
--#
SELECT * FROM t1 WHERE b=='y' AND rowid<0 AND rowid>=-20
--#
SELECT * FROM t1 WHERE b>='y'
--#
SELECT * FROM t1 WHERE b>='y' AND rowid<10
--#
UPDATE t1 SET a=8 WHERE b=='y';
--#
SELECT * FROM t1 WHERE b=='y';
--#
SELECT rowid, * FROM t1 WHERE b<'second'
--#
SELECT rowid, * FROM t1 WHERE 'second'>b
--#
SELECT rowid, * FROM t1 WHERE 8>rowid AND 'second'>b
--#
SELECT rowid, * FROM t1 WHERE 8>rowid AND 'second'>b AND 0<rowid
--#
SELECT rowid, * FROM t1 WHERE b>'a'
--#
DELETE FROM t1 WHERE rowid=4;
--#
SELECT * FROM t1 WHERE b>'a';
--#
UPDATE t1 SET a=-4 WHERE rowid=8;
--#
CREATE INDEX i2 ON t1(a);
--#
CREATE INDEX i3 ON t1(c,a);
--#
INSERT INTO t1 VALUES(11,'hello','world')
--#
INSERT INTO t1 VALUES(0,'zero','entry');
--#
SELECT rowid, a FROM t1 ORDER BY rowid
--#
INSERT INTO t1 VALUES(20,'b-20','c-20');
--#
INSERT INTO t1 VALUES(21,'b-21','c-21');
--#
INSERT INTO t1 VALUES(22,'b-22','c-22');
--#
SELECT * FROM t1 WHERE a>=20;
--#
SELECT * FROM t1 WHERE b=='hello'
--#
DELETE FROM t1 WHERE b='b-21';
--#
SELECT * FROM t1 WHERE b=='b-21';
--#
SELECT * FROM t1 WHERE a>=20
--#
INSERT INTO t1(c,b,a) VALUES('row','new',30);
--#
SELECT * FROM t1 WHERE rowid>=30;
--#
SELECT * FROM t1 WHERE rowid>20;
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY, y, z);
--#
SELECT rowid FROM t2;
--#
UPDATE t1 SET c='www' WHERE c='world';
--#
SELECT rowid, a, c FROM t1 WHERE c=='www';
--#
INSERT INTO t2 VALUES(NULL, 1, 2);
--#
SELECT * from t2;
--#
INSERT INTO t2 VALUES(NULL, 2, 3);
--#
SELECT * from t2 WHERE x=2;
--#
INSERT INTO t2 SELECT NULL, z, y FROM t2;
--#
SELECT b FROM t1 WHERE a=2.0+3.0;
--#
SELECT b FROM t1 WHERE a=2.0+3.5;
--#
SELECT * FROM t1 WHERE a=1;
--#
INSERT INTO t1 VALUES('1.0',2,3);
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY, b INTEGER, c TEXT);
--#
INSERT INTO t3 VALUES(1, 1, 'one');
--#
INSERT INTO t3 VALUES(2, 2, '2');
--#
SELECT * FROM t3 WHERE a>2;
--#
SELECT * FROM t3 WHERE a>'2';
--#
SELECT * FROM t3 WHERE a<'2';
--#
SELECT * FROM t3 WHERE a<c;
--#
SELECT * FROM t3 WHERE a=c;
--#
INSERT INTO t1 VALUES(2147483647, 'big-1', 123);
--#
SELECT * FROM t1 WHERE a>2147483648;
--#
INSERT INTO t1 VALUES(NULL, 'big-2', 234);
--#
SELECT b FROM t1 WHERE a>=2147483648;
--#
SELECT b FROM t1 WHERE a>2147483648;
--#
SELECT b FROM t1 WHERE a>=2147483647;
--#
SELECT b FROM t1 WHERE a<2147483648;
--#
SELECT b FROM t1 WHERE a<12345678901;
--#
SELECT b FROM t1 WHERE a>12345678901;
--#
INSERT INTO t1 VALUES('1.5',3,4);
--#
INSERT INTO t1 VALUES(x'123456',3,4);
--#
INSERT INTO t1 VALUES('+1234567890',3,4);
--#
SELECT intreal(5);
--#
SELECT intreal(5)=5, 6=intreal(6);
--#
SELECT intreal(7)=7.0, 8.0=intreal(8);
--#
SELECT typeof(intreal(9));
--#
SELECT 'a'||intreal(11)||'z';
--#
SELECT max(1.0,intreal(2),3.0), max(1,intreal(2),3);
--#
SELECT max(1.0,intreal(4),3.0), max(1,intreal(4),3);
--#
SELECT max(1.0,intreal(2),intreal(3),4.0),
         max(1,intreal(2),intreal(3),4);
--#
SELECT max(1.0,intreal(5),intreal(3),4.0),
         max(1,intreal(5),intreal(3),4);
--#
CREATE TABLE t2(a REAL);
--#
INSERT INTO t2 VALUES( 836627109860825358 );
--#
SELECT substr(a,1,4) FROM t2 WHERE a = CAST(836627109860825358 AS REAL);
--#
CREATE TABLE t0 (c0);
--#
CREATE TABLE t1 (c1 REAL);
--#
INSERT INTO t1(c1) VALUES (8366271098608253588);
--#
INSERT INTO t0(c0) VALUES ('a');
--#
SELECT * FROM t1 WHERE (t1.c1 = CAST(8366271098608253588 AS REAL));
--#
SELECT * FROM t0, t1 WHERE (t1.c1 = CAST(8366271098608253588 AS REAL));
--#
SELECT * FROM t0, t1 
  WHERE (
        t1.c1 >= CAST(8366271098608253588 AS REAL) 
    AND t1.c1 <= CAST(8366271098608253588 AS REAL)
  );
--#
CREATE TABLE t0 (c0 REAL, c1);
--#
CREATE UNIQUE INDEX i0 ON t0(c1, 0 | c0);
--#
INSERT INTO t0(c0) VALUES (4750228396194493326), (0);
--#
UPDATE OR REPLACE t0 SET c0 = 'a', c1 = '';
--#
SELECT * FROM t0 ORDER BY t0.c1;
--#
CREATE TABLE t1(a REAL, b AS ('expr') );
--#
INSERT INTO t1 VALUES( REPLACE(0, '', 'expr') );
--#
INSERT INTO t1 SELECT REPLACE(4, '', 'expr');
--#
SELECT typeof(a), a FROM t1;
--#
PRAGMA auto_vacuum = OFF;
--#
CREATE TABLE abc(a,b);
--#
INSERT INTO abc VALUES(1,randstr(230,230));
--#
INSERT INTO abc VALUES(2,randstr(230,230));
--#
INSERT INTO abc VALUES(3,randstr(230,230));
--#
INSERT INTO abc VALUES(4,randstr(230,230));
--#
INSERT INTO abc VALUES(5,randstr(230,230));
--#
INSERT INTO abc VALUES(6,randstr(230,230));
--#
INSERT INTO abc VALUES(7,randstr(230,230));
--#
INSERT INTO abc VALUES(8,randstr(230,230));
--#
INSERT INTO abc VALUES(9,randstr(230,230));
--#
DELETE FROM abc; VACUUM;
--#
INSERT INTO abc VALUES(1, 2)
--#
INSERT INTO abc VALUES(3, 4)
--#
CREATE TABLE def(d, e)
--#
INSERT INTO abc VALUES(7, 8);
--#
INSERT INTO def VALUES('a', 'b');
--#
-- INSERT INTO abc VALUES(9, randstr(1000,1000));
--#
CREATE TABLE aux.abc2(a, b);
--#
INSERT INTO abc VALUES(9, 10);
--#
INSERT INTO abc2 SELECT * FROM abc
--#
SELECT * FROM abc UNION ALL SELECT * FROM abc2
--#
INSERT INTO abc VALUES(11, 12);
--#
PRAGMA locking_mode;
--#
INSERT INTO abc VALUES(13, 14);
--#
CREATE TABLE abc(a, b)
--#
PRAGMA temp_store = memory;
--#
INSERT INTO abc VALUES('hello', 'world');
--#
DELETE FROM abc
--#
INSERT INTO abc VALUES('a', 'b')
--#
INSERT INTO abc VALUES('c', 'd')
--#
PRAGMA synchronous = full;
--#
PRAGMA synchronous;
--#
UPDATE abc SET a = 'x';
--#
PRAGMA mmap_size = 0;
--#
PRAGMA cache_size = 2000;
--#
INSERT INTO t3 VALUES(randomblob(100));
--#
INSERT INTO t3 SELECT randomblob(100) FROM t3;
--#
SELECT x FROM t3 ORDER BY rowid;
--#
SELECT x FROM t3 ORDER BY x;
--#
INSERT INTO abc VALUES(9, randstr(1000,1000));
--#
INSERT INTO abc VALUES(randstr(1500,1500)); -- Page 4 is overflow
--#
INSERT INTO abc (a1) VALUES(NULL)
--#
CREATE TABLE tx(a, b);
--#
CREATE TABLE aux.ty(a, b);
--#
INSERT INTO t1 VALUES(randstr(200,200), randstr(1000,1000), 2);
--#
INSERT INTO t1 VALUES(:i, 'hello world');
--#
INSERT INTO t1 VALUES('abc', 123);
--#
INSERT INTO t1 VALUES('def', 123);
--#
INSERT INTO t1 VALUES('ghi', 123);
--#
INSERT INTO t1 SELECT (a+500)%900, 'good string' FROM t1;
--#
INSERT INTO t1 VALUES(randomblob(1100));
--#
INSERT INTO t1 VALUES(randomblob(2000));
--#
DELETE FROM t1 WHERE oid > 85;
--#
PRAGMA synchronous = 0;
--#
SELECT md5sum(a, b) FROM t1
--#
PRAGMA temp_store_directory = '/tmp/'
--#
SELECT * FROM t1 WHERE rowid IN (1, 5, 10, 15, 20)
--#
INSERT INTO t1(id, name) VALUES (1,
'A1234567890B1234567890C1234567890D1234567890E1234567890F1234567890G1234567890H1234567890I1234567890J1234567890K1234567890L1234567890M1234567890N1234567890O1234567890P1234567890Q1234567890R1234567890'
      );
--#
PRAGMA auto_vacuum=INCREMENTAL;
--#
CREATE TABLE a(i INTEGER, b BLOB);
--#
INSERT INTO a VALUES(1, zeroblob(2000));
--#
INSERT INTO a VALUES(2, zeroblob(2000));
--#
INSERT INTO a SELECT i+2, zeroblob(2000) FROM a;
--#
INSERT INTO a SELECT i+4, zeroblob(2000) FROM a;
--#
INSERT INTO a SELECT i+8, zeroblob(2000) FROM a;
--#
INSERT INTO a SELECT i+16, zeroblob(2000) FROM a;
--#
SELECT count(*) FROM a;
--#
DELETE FROM a;
--#
PRAGMA auto_vacuum=INCREMENTAL
--#
PRAGMA incremental_vacuum(5)
--#
pragma page_size=512;
--#
pragma auto_vacuum=2;
--#
pragma cache_size=16;
--#
CREATE TABLE A(Id INTEGER, Name TEXT)
--#
pragma locking_mode=exclusive
--#
INSERT INTO a VALUES(1, 'ABCDEFGHIJKLMNOP');
--#
SELECT count(*) FROM a
--#
CREATE INDEX i1 ON a(id, name);
--#
INSERT INTO t1 VALUES(3, 6);
--#
INSERT INTO t1 VALUES(4, 8);
--#
INSERT INTO t1 VALUES(5, 10)
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, y BOOLEAN);
--#
INSERT INTO t1 VALUES(1, true),(2, false),(3, null);
--#
SELECT x FROM t1 WHERE y IS TRUE;
--#
SELECT x FROM t1 WHERE y IS FALSE;
--#
SELECT x FROM t1 WHERE y IS NULL;
--#
SELECT x FROM t1 WHERE y IS NOT TRUE;
--#
SELECT x FROM t1 WHERE y IS NOT FALSE;
--#
SELECT x FROM t1 WHERE y IS NOT NULL;
--#
SELECT x,
         y IS TRUE, y IS FALSE, y is NULL,
         y IS NOT TRUE, y IS NOT FALSE, y IS NOT NULL, '|'
    FROM t1 ORDER BY x;
--#
SELECT x FROM t1 WHERE true;
--#
SELECT x FROM t1 WHERE false;
--#
CREATE TABLE t2(
     a INTEGER PRIMARY KEY,
     b BOOLEAN DEFAULT true,
     c BOOLEAN DEFAULT(true),
     d BOOLEAN DEFAULT false,
     e BOOLEAN DEFAULT(false)
  );
--#
INSERT INTO t2 DEFAULT VALUES;
--#
CREATE TABLE t2(
     a INTEGER PRIMARY KEY,
     b BOOLEAN DEFAULT(not true),
     c BOOLEAN DEFAULT(not false)
  );
--#
INSERT INTO t2(a) VALUES(99);
--#
CREATE TABLE t2(
     a INTEGER PRIMARY KEY,
     b BOOLEAN CHECK(b IS TRUE),
     c BOOLEAN CHECK(c IS FALSE),
     d BOOLEAN CHECK(d IS NOT TRUE),
     e BOOLEAN CHECK(e IS NOT FALSE)
  );
--#
INSERT INTO t2 VALUES(1,true,false,null,null);
--#
SELECT x IS TRUE FROM t1;
--#
SELECT x IS FALSE FROM t1;
--#
CREATE TABLE t7(
      a INTEGER PRIMARY KEY,
      b BOOLEAN DEFAULT false,
      c BOOLEAN DEFAULT true
    );
--#
INSERT INTO t7(a) VALUES(1);
--#
INSERT INTO t7(a,b,c) VALUES(2,true,false);
--#
ALTER TABLE t7 ADD COLUMN d BOOLEAN DEFAULT false;
--#
ALTER TABLE t7 ADD COLUMN e BOOLEAN DEFAULT true;
--#
INSERT INTO t7(a,b,c) VALUES(3,true,false);
--#
INSERT INTO t7 VALUES(4,false,true,true,false);
--#
SELECT *,'x' FROM t7 ORDER BY a;
--#
SELECT 0.5 IS TRUE COLLATE NOCASE;
--#
SELECT 0.5 IS TRUE COLLATE RTRIM;
--#
SELECT 0.5 IS TRUE COLLATE BINARY;
--#
SELECT 0.5 IS TRUE;
--#
SELECT 0.5 COLLATE NOCASE IS TRUE;
--#
SELECT 0.0 IS FALSE;
--#
SELECT 0.0 IS FALSE COLLATE NOCASE;
--#
SELECT 0.0 IS FALSE COLLATE RTRIM;
--#
SELECT 0.0 IS FALSE COLLATE BINARY;
--#
CREATE TABLE t8(a INT, true INT, false INT, d INT);
--#
INSERT INTO t8(a,true,false,d) VALUES(5,6,7,8),(4,3,2,1),('a','b','c','d');
--#
SELECT * FROM t8 ORDER BY false;
--#
CREATE TABLE false(true INT, false INT, x INT CHECK (5 IN (false.false)));
--#
INSERT INTO False VALUES(4,5,6);
--#
SELECT 9 IN (false.false) FROM false;
--#
SELECT 5 IN (false.false) FROM false;
--#
INSERT INTO t2 VALUES(2,false,false,null,null);
--#
INSERT INTO t2 VALUES(2,true,true,null,null);
--#
INSERT INTO t2 VALUES(2,true,false,true,null);
--#
INSERT INTO t2 VALUES(2,true,false,null,false);
--#
SELECT 9 IN (false.false);
--#
SELECT 9 IN (false.false) FROM t8;
--#
INSERT INTO False VALUES(5,6,7);
--#
SELECT t1.rowid, t2.rowid, '|' FROM t1, t2 ON t1.a=t2.b;
--#
CREATE TABLE t14(x);
--#
INSERT INTO t14 VALUES('abcdefghij');
--#
CREATE TABLE aa(a);
--#
CREATE TABLE bb(b);
--#
CREATE TABLE cc(c);
--#
INSERT INTO aa VALUES(45);
--#
INSERT INTO cc VALUES(45);
--#
SELECT * FROM aa LEFT JOIN bb, cc WHERE cc.c=aa.a;
--#
CREATE INDEX ccc ON cc(c);
--#
SELECT *
    FROM (SELECT 1 a) AS x 
         LEFT JOIN (SELECT 1, * FROM (SELECT * FROM (SELECT 1)));
--#
SELECT *
  FROM (SELECT 1 a) AS x
    LEFT JOIN (SELECT 1, * FROM (SELECT * FROM (SELECT * FROM (SELECT 1)))) AS y
    JOIN (SELECT * FROM (SELECT 9)) AS z;
--#
SELECT *
  FROM (SELECT 111)
  LEFT JOIN (SELECT cc+222, * FROM (SELECT * FROM (SELECT 333 cc)));
--#
CREATE TABLE t1(c PRIMARY KEY, a TEXT(10000), b TEXT(10000));
--#
SELECT * FROM (SELECT 111) LEFT JOIN (SELECT c+222 FROM t1) GROUP BY 1;
--#
SELECT * FROM (SELECT 111) LEFT JOIN (SELECT c+222 FROM t1);
--#
SELECT * FROM (SELECT 111 AS x UNION ALL SELECT 222)
                LEFT JOIN (SELECT c+333 AS y FROM t1) ON x=y GROUP BY 1;
--#
SELECT count(*)
    FROM (SELECT 111 AS x UNION ALL SELECT 222)
         LEFT JOIN (SELECT c+333 AS y FROM t1) ON x=y;
--#
SELECT count(*)
    FROM (SELECT c+333 AS y FROM t1)
         RIGHT JOIN (SELECT 111 AS x UNION ALL SELECT 222) ON x=y;
--#
SELECT * FROM (SELECT 111 AS x UNION ALL SELECT 111)
                LEFT JOIN (SELECT c+333 AS y FROM t1) ON x=y GROUP BY 1;
--#
SELECT * FROM (SELECT 111 AS x UNION ALL SELECT 111 UNION ALL SELECT 222)
                LEFT JOIN (SELECT c+333 AS y FROM t1) ON x=y GROUP BY 1;
--#
INSERT INTO t1(c) VALUES(-111);
--#
CREATE TABLE t1(c PRIMARY KEY) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(1),(2),(3);
--#
CREATE VIEW v2 AS SELECT a, 1 AS b FROM t1;
--#
INSERT INTO t3 VALUES(2),(4);
--#
SELECT *, '|' FROM t3 LEFT JOIN v2 ON a=x WHERE b=1;
--#
SELECT *, '|' FROM t3 LEFT JOIN v2 ON a=x WHERE b+1=x;
--#
SELECT *, '|' FROM t3 LEFT JOIN v2 ON a=x ORDER BY b;
--#
CREATE TABLE t2(id INTEGER PRIMARY KEY, c2 INTEGER);
--#
CREATE TABLE t3(id INTEGER PRIMARY KEY, c3 INTEGER);
--#
INSERT INTO t1(id) VALUES(456);
--#
INSERT INTO t3(id) VALUES(1),(2);
--#
SELECT t1.id, x2.id, x3.id
  FROM t1
  LEFT JOIN (SELECT * FROM t2) AS x2 ON t1.id=x2.c2
  LEFT JOIN t3 AS x3 ON x2.id=x3.c3;
--#
INSERT INTO t1 VALUES(1,2),(3,4);
--#
SELECT *, 'x'
    FROM t1 LEFT JOIN t2
   WHERE CASE WHEN FALSE THEN a=x ELSE 1 END;
--#
SELECT *, 'x'
    FROM t1 LEFT JOIN t2
   WHERE a IN (1,3,x,y);
--#
SELECT *, 'x' 
    FROM t1 LEFT JOIN t2 
   WHERE NOT ( 'x'='y' AND t2.y=1 );
--#
SELECT *, 'x' 
    FROM t1 LEFT JOIN t2 
   WHERE ~ ( 'x'='y' AND t2.y=1 );
--#
SELECT *, 'x' 
    FROM t1 LEFT JOIN t2 
   WHERE t2.y IS NOT 'abc'
--#
INSERT INTO t1(a,b) VALUES(1,0),(11,1),(12,1),(13,1),(121,12);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY);
--#
INSERT INTO t2(x) VALUES(0),(1);
--#
SELECT  a1, a2, a3, a4, a5
   FROM (SELECT a AS a1 FROM t1 WHERE b=0)
        JOIN (SELECT x AS x1 FROM t2)
        LEFT JOIN (SELECT a AS a2, b AS b2 FROM t1)
          ON x1 IS TRUE AND b2=a1
        JOIN (SELECT x AS x2 FROM t2)
          ON x2<=CASE WHEN x1 THEN CASE WHEN a2 THEN 1 ELSE -1 END ELSE 0 END
        LEFT JOIN (SELECT a AS a3, b AS b3 FROM t1)
          ON x2 IS TRUE AND b3=a2
        JOIN (SELECT x AS x3 FROM t2)
          ON x3<=CASE WHEN x2 THEN CASE WHEN a3 THEN 1 ELSE -1 END ELSE 0 END
        LEFT JOIN (SELECT a AS a4, b AS b4 FROM t1)
          ON x3 IS TRUE AND b4=a3
        JOIN (SELECT x AS x4 FROM t2)
          ON x4<=CASE WHEN x3 THEN CASE WHEN a4 THEN 1 ELSE -1 END ELSE 0 END
        LEFT JOIN (SELECT a AS a5, b AS b5 FROM t1)
          ON x4 IS TRUE AND b5=a4
   ORDER BY a1, a2, a3, a4, a5;
--#
CREATE TABLE t1(a INT);
--#
CREATE TABLE t2(b INT);
--#
SELECT a, b
    FROM t1 LEFT JOIN t2 ON 0
   WHERE (b IS NOT NULL)=0;
--#
INSERT INTO t1(x) VALUES(0),(1);
--#
SELECT * FROM t1 LEFT JOIN (SELECT abs(1) AS y FROM t1) ON x WHERE NOT(y='a');
--#
SELECT * FROM t1 LEFT JOIN (SELECT abs(1)+2 AS y FROM t1) ON x
   WHERE NOT(y='a');
--#
CREATE TABLE t0(a);
--#
CREATE VIEW v0 AS SELECT a FROM t1 LEFT JOIN t0;
--#
SELECT * FROM v0 WHERE NOT(v0.a IS FALSE);
--#
SELECT * FROM t1 LEFT JOIN t0 WHERE NOT(a IS FALSE);
--#
SELECT NOT(v0.a IS FALSE) FROM v0
--#
INSERT INTO t1(a) VALUES(0);
--#
CREATE VIEW v0(c) AS SELECT t2.b FROM t1 LEFT JOIN t2;
--#
SELECT * FROM v0 WHERE v0.c NOTNULL NOTNULL;
--#
SELECT * FROM t1 LEFT JOIN t2
--#
SELECT * FROM t1 LEFT JOIN t2 WHERE (b IS NOT NULL) IS NOT NULL;
--#
SELECT (b IS NOT NULL) IS NOT NULL FROM t1 LEFT JOIN t2
--#
SELECT * FROM t1 LEFT JOIN t2 WHERE 
    (b IS NOT NULL AND b IS NOT NULL) IS NOT NULL;
--#
CREATE TABLE t1(c1);
--#
SELECT * FROM t0 LEFT JOIN t1 WHERE NULL IN (c1);
--#
CREATE INDEX t1x ON t1(0) WHERE NULL IN (c1);
--#
CREATE TABLE t1(x INT);      INSERT INTO t1(x) VALUES(1);
--#
CREATE TABLE t2(y BOOLEAN);  INSERT INTO t2(y) VALUES(false);
--#
CREATE TABLE t3(z INT);      INSERT INTO t3(z) VALUES(3);
--#
CREATE INDEX t2y ON t2(y) WHERE y;
--#
SELECT quote(z) FROM t1 RIGHT JOIN t2 ON y LEFT JOIN t3 ON y;
--#
CREATE TABLE t0(aa);
--#
CREATE TABLE t1(bb);
--#
INSERT INTO t0(aa) VALUES (1);
--#
INSERT INTO t1(bb) VALUES (1);
--#
SELECT 11, * FROM t1 LEFT JOIN t0 WHERE aa ISNULL;
--#
SELECT 12, * FROM t1 LEFT JOIN t0 WHERE +aa ISNULL;
--#
SELECT 13, * FROM t1 LEFT JOIN t0 ON aa ISNULL;
--#
SELECT 14, * FROM t1 LEFT JOIN t0 ON +aa ISNULL;
--#
CREATE INDEX i0 ON t0(aa) WHERE aa ISNULL;
--#
SELECT 21, * FROM t1 LEFT JOIN t0 WHERE aa ISNULL;
--#
SELECT 22, * FROM t1 LEFT JOIN t0 WHERE +aa ISNULL;
--#
SELECT 23, * FROM t1 LEFT JOIN t0 ON aa ISNULL;
--#
SELECT 24, * FROM t1 LEFT JOIN t0 ON +aa ISNULL;
--#
CREATE TABLE t0(a, b);
--#
CREATE INDEX t0a ON t0(a);
--#
INSERT INTO t0 VALUES(10,10),(10,11),(10,12);
--#
SELECT DISTINCT c FROM t0 LEFT JOIN (SELECT a+1 AS c FROM t0) ORDER BY c ;
--#
INSERT INTO t0(c0) VALUES(123);
--#
CREATE VIEW v0(c0) AS SELECT 0 GROUP BY 1;
--#
SELECT t0.c0, v0.c0, vt0.name
     FROM v0, t0 LEFT JOIN pragma_table_info('t0') AS vt0
       ON vt0.name LIKE 'c0'
     WHERE v0.c0 == 0;
--#
CREATE TABLE a(value TEXT);
--#
INSERT INTO a(value) SELECT value FROM json_each('["a", "b", null]');
--#
CREATE TABLE b(value TEXT);
--#
INSERT INTO b(value) SELECT value FROM json_each('["a", "c", null]');
--#
SELECT a.value, b.value FROM a RIGHT JOIN b ON a.value = b.value;
--#
SELECT a.value, b.value FROM b LEFT JOIN a ON a.value = b.value;
--#
SELECT a.value, b.value 
      FROM json_each('["a", "c", null]') AS b
           LEFT JOIN
           json_each('["a", "b", null]') AS a ON a.value = b.value;
--#
SELECT a.value, b.value 
      FROM json_each('["a", "b", null]') AS a
           RIGHT JOIN
           json_each('["a", "c", null]') AS b ON a.value = b.value;
--#
SELECT a.value, b.value 
      FROM json_each('["a", "b", null]') AS a
           RIGHT JOIN
           b ON a.value = b.value;
--#
SELECT a.value, b.value 
      FROM a
           RIGHT JOIN
           json_each('["a", "c", null]') AS b ON a.value = b.value;
--#
CREATE TABLE t1(a PRIMARY KEY, x);
--#
CREATE INDEX t1aa ON t1(a, a);
--#
SELECT * FROM t2 JOIN t1 WHERE a='abc' AND x='def';
--#
SELECT * FROM t2 JOIN t1 WHERE a='abc' AND x='abc';
--#
SELECT * FROM t2 LEFT JOIN t1 ON a=0 WHERE (x='x' OR x IS NULL);
--#
CREATE VIEW v0 AS SELECT (NULL AND 5) as c0 FROM t0;
--#
SELECT count(*)  FROM v0 LEFT JOIN t0 ON v0.c0;
--#
CREATE TABLE t1(a INT,b INT,c INT);  INSERT INTO t1 VALUES(NULL,NULL,NULL);
--#
CREATE TABLE t2(d INT,e INT);        INSERT INTO t2 VALUES(NULL,NULL);
--#
CREATE INDEX x2 ON t1(c,b);
--#
CREATE TABLE t3(x INT);              INSERT INTO t3 VALUES(NULL);
--#
WITH t99(b) AS MATERIALIZED (
    SELECT b FROM t2 LEFT JOIN t1 ON c IN (SELECT x FROM t3)
  )
  SELECT 5 FROM t2 JOIN t99 ON b IN (1,2,3);
--#
WITH t99(b) AS NOT MATERIALIZED (
    SELECT b FROM t2 LEFT JOIN t1 ON c IN (SELECT x FROM t3)
  )
  SELECT 5 FROM t2 JOIN t99 ON b IN (1,2,3);
--#
WITH t99(b) AS (SELECT b FROM t2 LEFT JOIN t1 ON c IN (SELECT x FROM t3))
  SELECT 5 FROM t2 JOIN t99 ON b IN (1,2,3);
--#
SELECT 5
    FROM t2 JOIN (
       SELECT b FROM t2 LEFT JOIN t1 ON c IN (SELECT x FROM t3)
    ) AS t99 ON b IN (1,2,3);
--#
INSERT INTO t1 VALUES(3,4,NULL);
--#
WITH t99(b) AS (
    SELECT coalesce(b,3) FROM t2 AS x LEFT JOIN t1 ON c IN (SELECT x FROM t3)
  )
  SELECT d, e, b FROM t2 JOIN t99 ON b IN (1,2,3) ORDER BY +d;
--#
SELECT d, e, b2
    FROM t2 
         JOIN (SELECT coalesce(b,3) AS b2 FROM t2 AS x LEFT JOIN t1
                ON c IN (SELECT x FROM t3)) AS t99
            ON b2 IN (1,2,3) ORDER BY +d;
--#
DELETE FROM t2 WHERE d IS NOT NULL;
--#
SELECT * FROM t2 JOIN (SELECT b FROM t2 LEFT JOIN t1
                       ON c IN (SELECT x FROM t3)) AS t99 ON b IN (1,2,3);
--#
INSERT INTO t1 VALUES(4,3,5);
--#
INSERT INTO t3 VALUES(5);
--#
SELECT * FROM t2 JOIN (SELECT b FROM t2 LEFT JOIN t1
                       ON c IN (SELECT x FROM t3)) AS t99 ON b IS NULL;
--#
WITH t99(b) AS (
    SELECT b FROM t2 AS x LEFT JOIN t1 ON c IN (SELECT x FROM t3)
  )
  SELECT d, e, b FROM t2 JOIN t99 ON b IS NULL;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b INT, c INT);
--#
CREATE TABLE t2(d INTEGER PRIMARY KEY, e INT);
--#
CREATE VIEW t3(a,b,c,d,e) AS SELECT * FROM t1 LEFT JOIN t2 ON d=c;
--#
CREATE TABLE t4(x INT, y INT);
--#
INSERT INTO t2 VALUES(1,5);
--#
INSERT INTO t4 VALUES(1,4);
--#
SELECT a, b, y FROM t4 JOIN t3 ON a=x;
--#
CREATE TABLE t0(a INT); INSERT INTO t0(a) VALUES (1);
--#
CREATE TABLE t1(b INT); INSERT INTO t1(b) VALUES (2);
--#
CREATE VIEW v2(c) AS SELECT 3 FROM t1;
--#
SELECT * FROM t1 JOIN v2 ON 0     FULL OUTER JOIN t0 ON true;
--#
SELECT * FROM t1 JOIN v2 ON 1=0   FULL OUTER JOIN t0 ON true;
--#
SELECT * FROM t1 JOIN v2 ON false FULL OUTER JOIN t0 ON true;
--#
CREATE TABLE t0(z INT);         INSERT INTO t0 VALUES(1),(2);
--#
CREATE TABLE t1(a INT);         INSERT INTO t1 VALUES(1);
--#
CREATE TABLE t2(b INT);         INSERT INTO t2 VALUES(2);
--#
CREATE TABLE t3(c INT, d INT);  INSERT INTO t3 VALUES(3,4);
--#
CREATE TABLE t4(e INT);         INSERT INTO t4 VALUES(5);
--#
CREATE VIEW v5(x,y) AS SELECT c, d FROM t3 LEFT JOIN t4 ON false;
--#
SELECT DISTINCT a, b
    FROM t1 RIGHT JOIN t2 ON a=b LEFT JOIN v5 ON false
   WHERE x <= y;
--#
SELECT DISTINCT a, b
    FROM t0 JOIN t1 ON z=a RIGHT JOIN t2 ON a=b LEFT JOIN v5 ON false
   WHERE x <= y;
--#
CREATE TABLE t1(c0 INT , c1 INT); INSERT INTO t1(c0, c1) VALUES(NULL,11);
--#
CREATE TABLE t2(c0 INT NOT NULL);
--#
CREATE TABLE t2n(c0 INT);
--#
CREATE TABLE t3(x INT);           INSERT INTO t3(x) VALUES(3);
--#
CREATE TABLE t4(y INT);           INSERT INTO t4(y) VALUES(4);
--#
CREATE TABLE t5(c0 INT, x INT);   INSERT INTO t5 VALUES(NULL, 5);
--#
SELECT * FROM t2 RIGHT JOIN t3 ON true LEFT JOIN t1 USING(c0);
--#
SELECT * FROM t2 RIGHT JOIN t3 ON true NATURAL LEFT JOIN t1;
--#
SELECT * FROM t2n RIGHT JOIN t3 ON true LEFT JOIN t1 USING(c0);
--#
SELECT * FROM t5 LEFT JOIN t1 USING(c0);
--#
SELECT * FROM t3 LEFT JOIN t2 ON true LEFT JOIN t1 USING(c0);
--#
SELECT * FROM t3 LEFT JOIN t2 ON true NATURAL LEFT JOIN t1;
--#
SELECT * FROM t3 LEFT JOIN t2 ON true JOIN t4 ON true NATURAL LEFT JOIN t1;
--#
CREATE TABLE t0(w INT);
--#
CREATE TABLE t2(y INT UNIQUE);
--#
CREATE VIEW v0(z) AS SELECT CAST(x AS INT) FROM t1 LEFT JOIN t2 ON true;
--#
INSERT INTO t1(x) VALUES(123);
--#
INSERT INTO t2(y) VALUES(NULL);
--#
SELECT *
  FROM t0 JOIN v0 ON w=z
          RIGHT JOIN t1 ON true
          INNER JOIN t2 ON y IS z;
--#
SELECT *
  FROM t0 JOIN v0 ON w=z
          RIGHT JOIN t1 ON true
          INNER JOIN t2 ON +y IS z;
--#
CREATE TABLE t5(a,c);
--#
CREATE TABLE t6(a,d);
--#
SELECT * FROM t5 JOIN ((t4 JOIN (t5 JOIN t6)) t7);
--#
INSERT INTO t1 VALUES(3,4,5);
--#
CREATE TABLE t2(b,c,d);
--#
INSERT INTO t2 VALUES(2,3,4);
--#
INSERT INTO t2 VALUES(3,4,5);
--#
SELECT b FROM t1 NATURAL JOIN t2;
--#
SELECT b FROM t1 JOIN t2 USING(b);
--#
SELECT * FROM t1 NATURAL CROSS JOIN t2;
--#
SELECT * FROM t1 CROSS JOIN t2 USING(b,c);
--#
SELECT * FROM t1 NATURAL INNER JOIN t2;
--#
SELECT * FROM t1 INNER JOIN t2 USING(b,c);
--#
SELECT * FROM t1 natural inner join t2;
--#
CREATE TABLE t3(c,d,e);
--#
INSERT INTO t3 VALUES(2,3,4);
--#
INSERT INTO t3 VALUES(3,4,5);
--#
INSERT INTO t3 VALUES(4,5,6);
--#
SELECT * FROM t1 natural join t2 natural join t3;
--#
CREATE TABLE t4(d,e,f);
--#
INSERT INTO t4 VALUES(2,3,4);
--#
INSERT INTO t4 VALUES(3,4,5);
--#
INSERT INTO t4 VALUES(4,5,6);
--#
SELECT * FROM t1 natural join t2 natural join t4;
--#
SELECT * FROM t1 natural join t2 natural join t3 WHERE t1.a=1
--#
SELECT * FROM t1 NATURAL LEFT JOIN t2;
--#
SELECT * FROM t1 OUTER LEFT NATURAL JOIN t2;
--#
SELECT * FROM t1 NATURAL LEFT OUTER JOIN t2;
--#
SELECT * FROM t2 NATURAL LEFT OUTER JOIN t1;
--#
SELECT * FROM t1 LEFT JOIN t2 ON t1.a=t2.d
--#
SELECT * FROM t1 LEFT JOIN t2 ON t1.a=t2.d WHERE t1.a>1
--#
SELECT * FROM t1 LEFT JOIN t2 ON t1.a=t2.d WHERE t2.b IS NULL OR t2.b>1
--#
CREATE TABLE t5(a INTEGER PRIMARY KEY);
--#
CREATE TABLE t6(a INTEGER);
--#
INSERT INTO t6 VALUES(NULL);
--#
INSERT INTO t6 SELECT * FROM t6;
--#
SELECT * FROM t6 NATURAL JOIN t5;
--#
SELECT * FROM t6, t5 WHERE t6.a<t5.a;
--#
SELECT * FROM t6, t5 WHERE t6.a>t5.a;
--#
UPDATE t6 SET a='xyz';
--#
UPDATE t6 SET a=1;
--#
create table centros (id integer primary key, centro);
--#
INSERT INTO centros VALUES(1,'xxx');
--#
create table usuarios (id integer primary key, nombre, apellidos,
    idcentro integer);
--#
INSERT INTO usuarios VALUES(1,'a','aa',1);
--#
INSERT INTO usuarios VALUES(2,'b','bb',1);
--#
INSERT INTO usuarios VALUES(3,'c','cc',NULL);
--#
create index idcentro on usuarios (idcentro);
--#
select usuarios.id, usuarios.nombre, centros.centro from
    usuarios left outer join centros on usuarios.idcentro = centros.id;
--#
CREATE TABLE t7 (x, y);
--#
INSERT INTO t7 VALUES ("pa1", 1);
--#
INSERT INTO t7 VALUES ("pa2", NULL);
--#
INSERT INTO t7 VALUES ("pa3", NULL);
--#
INSERT INTO t7 VALUES ("pa4", 2);
--#
INSERT INTO t7 VALUES ("pa30", 131);
--#
INSERT INTO t7 VALUES ("pa31", 130);
--#
INSERT INTO t7 VALUES ("pa28", NULL);
--#
CREATE TABLE t8 (a integer primary key, b);
--#
INSERT INTO t8 VALUES (1, "pa1");
--#
INSERT INTO t8 VALUES (2, "pa4");
--#
INSERT INTO t8 VALUES (3, NULL);
--#
INSERT INTO t8 VALUES (4, NULL);
--#
INSERT INTO t8 VALUES (130, "pa31");
--#
INSERT INTO t8 VALUES (131, "pa30");
--#
SELECT coalesce(t8.a,999) from t7 LEFT JOIN t8 on y=a;
--#
CREATE TABLE t9(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO t9 VALUES(1,11);
--#
INSERT INTO t9 VALUES(2,22);
--#
CREATE TABLE t10(x INTEGER PRIMARY KEY, y);
--#
INSERT INTO t10 VALUES(1,2);
--#
INSERT INTO t10 VALUES(3,3);
--#
CREATE TABLE t11(p INTEGER PRIMARY KEY, q);
--#
INSERT INTO t11 VALUES(2,111);
--#
INSERT INTO t11 VALUES(3,333);
--#
CREATE VIEW v10_11 AS SELECT x, q FROM t10, t11 WHERE t10.y=t11.p;
--#
SELECT * FROM t9 LEFT JOIN v10_11 ON( a=x );
--#
SELECT * FROM t9 LEFT JOIN (SELECT x, q FROM t10, t11 WHERE t10.y=t11.p)
           ON( a=x);
--#
SELECT * FROM v10_11 LEFT JOIN t9 ON( a=x );
--#
SELECT * FROM t9 LEFT JOIN (SELECT 44, p, q FROM t11) AS sub1 ON p=a
--#
CREATE TABLE t12(a,b);
--#
INSERT INTO t12 VALUES(1,11);
--#
INSERT INTO t12 VALUES(2,22);
--#
CREATE TABLE t13(b,c);
--#
INSERT INTO t13 VALUES(22,222);
--#
SELECT * FROM t12 NATURAL LEFT JOIN t13
      EXCEPT
      SELECT * FROM t12 NATURAL LEFT JOIN (SELECT * FROM t13 WHERE b>0);
--#
CREATE VIEW v13 AS SELECT * FROM t13 WHERE b>0;
--#
SELECT * FROM t12 NATURAL LEFT JOIN t13
        EXCEPT
        SELECT * FROM t12 NATURAL LEFT JOIN v13;
--#
CREATE TABLE t21(a,b,c);
--#
CREATE TABLE t22(p,q);
--#
CREATE INDEX i22 ON t22(q);
--#
SELECT a FROM t21 LEFT JOIN t22 ON b=p WHERE q=
         (SELECT max(m.q) FROM t22 m JOIN t21 n ON n.b=m.p WHERE n.c=1);
--#
CREATE TABLE t23(a, b, c);
--#
CREATE TABLE t24(a, b, c);
--#
INSERT INTO t23 VALUES(1, 2, 3);
--#
SELECT * FROM t23 LEFT JOIN t24;
--#
SELECT * FROM t23 LEFT JOIN (SELECT * FROM t24);
--#
INSERT INTO t1 VALUES(1,'abc');
--#
INSERT INTO t1 VALUES(2,'def');
--#
INSERT INTO t2 VALUES(1,'abc');
--#
INSERT INTO t2 VALUES(2,'def');
--#
SELECT * FROM t1 NATURAL JOIN t2;
--#
SELECT a FROM t1 JOIN t1 USING (a)
--#
SELECT a FROM t1 JOIN t1 AS t2 USING (a)
--#
SELECT * FROM t1 NATURAL JOIN t1 AS t2
--#
SELECT * FROM t1 NATURAL JOIN t1
--#
CREATE TABLE t1(a COLLATE nocase, b);
--#
INSERT INTO t1 VALUES('ONE', 1);
--#
INSERT INTO t1 VALUES('two', 2);
--#
INSERT INTO t2 VALUES('one', 1);
--#
INSERT INTO t2 VALUES('two', 2);
--#
SELECT * FROM t1 NATURAL JOIN t2
--#
SELECT * FROM t2 NATURAL JOIN t1
--#
CREATE TABLE t2(b INTEGER, a);
--#
INSERT INTO t1 VALUES('one', '1.0');
--#
INSERT INTO t1 VALUES('two', '2');
--#
SELECT * FROM t1 NATURAL JOIN t2 ON t1.a=t2.b;
--#
SELECT * FROM t1 NATURAL JOIN t2 USING(b);
--#
SELECT * FROM t1 JOIN t2 ON t1.a=t2.b USING(b);
--#
SELECT * FROM t1 JOIN t2 USING(a);
--#
SELECT * FROM t1 JOIN t2 USING(d);
--#
SELECT * FROM t1 USING(a)
--#
SELECT * FROM t1 JOIN t2 ON t3.a=t2.b;
--#
SELECT * FROM t1 INNER OUTER JOIN t2;
--#
SELECT * FROM t1 INNER OUTER CROSS JOIN t2;
--#
SELECT * FROM t1 OUTER NATURAL INNER JOIN t2;
--#
SELECT * FROM t1 LEFT BOGUS JOIN t2;
--#
SELECT * FROM t1 INNER BOGUS CROSS JOIN t2;
--#
SELECT * FROM t1 NATURAL AWK SED JOIN t2;
--#
INSERT INTO aa VALUES('one');
--#
INSERT INTO bb VALUES('one');
--#
INSERT INTO cc VALUES('one');
--#
CREATE TABLE t1(k1 INTEGER PRIMARY KEY, k2, k3);
--#
CREATE TABLE t2(k2 INTEGER PRIMARY KEY, v2);
--#
-- Prior to this problem being fixed, table t3_2 would be omitted from
  -- the join queries below, but if t3_1 were used in its place it would
  -- not.
  CREATE TABLE t3_1(k3 PRIMARY KEY, v3) WITHOUT ROWID;
--#
CREATE TABLE t3_2(v3, k3 PRIMARY KEY) WITHOUT ROWID;
--#
CREATE TABLE c1(k INTEGER PRIMARY KEY, v1);
--#
CREATE TABLE c2(k INTEGER PRIMARY KEY, v2);
--#
CREATE TABLE c3(k INTEGER PRIMARY KEY, v3);
--#
INSERT INTO c2 VALUES(2, 3);
--#
INSERT INTO c3 VALUES(3, 'v3');
--#
INSERT INTO c1 VALUES(111, 1112);
--#
INSERT INTO c2 VALUES(112, 1113);
--#
INSERT INTO c3 VALUES(113, 'v1113');
--#
SELECT v1, v3 FROM c1 LEFT JOIN c2 ON (c2.k=v1) LEFT JOIN c3 ON (c3.k=v2);
--#
SELECT v1, v3 FROM c1 LEFT JOIN c2 ON (c2.k=v1) LEFT JOIN c3 ON (c3.k=v1+1);
--#
SELECT DISTINCT v1, v3 FROM c1 LEFT JOIN c2 LEFT JOIN c3 ON (c3.k=v1+1);
--#
SELECT v1, v3 FROM c1 LEFT JOIN c2 LEFT JOIN c3 ON (c3.k=v1+1);
--#
DROP TABLE c2;
--#
DROP TABLE c3;
--#
CREATE TABLE c1(k UNIQUE, v1);
--#
CREATE TABLE c2(k UNIQUE, v2);
--#
CREATE TABLE c3(k UNIQUE, v3);
--#
CREATE TABLE t1(x PRIMARY KEY) WITHOUT ROWID;
--#
SELECT a.x
    FROM t1 AS a
    LEFT JOIN t1 AS b ON (a.x=b.x)
    LEFT JOIN t2 AS c ON (a.x=c.x);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<10)
    INSERT INTO t1(x) SELECT x FROM c;
--#
INSERT INTO t2(x) SELECT x+9 FROM t1;
--#
SELECT a.x, c.x
    FROM t1 AS a
    LEFT JOIN t1 AS b ON (a.x=b.x)
    LEFT JOIN t2 AS c ON (a.x=c.x);
--#
CREATE TABLE s1 (a INTEGER PRIMARY KEY);
--#
CREATE TABLE s2 (a INTEGER PRIMARY KEY);
--#
CREATE TABLE s3 (a INTEGER);
--#
CREATE UNIQUE INDEX ndx on s3(a);
--#
CREATE TABLE u1(a INTEGER PRIMARY KEY, b, c);
--#
CREATE TABLE u2(a INTEGER PRIMARY KEY, b, c);
--#
CREATE INDEX u1ab ON u1(b, c);
--#
CREATE TABLE t1(a,b);  INSERT INTO t1 VALUES(1,2),(3,4),(5,6);
--#
CREATE TABLE t2(c,d);  INSERT INTO t2 VALUES(2,4),(3,6);
--#
CREATE TABLE t3(x);    INSERT INTO t3 VALUES(9);
--#
CREATE VIEW test AS
    SELECT *, 'x'
      FROM t1 LEFT JOIN (SELECT * FROM t2, t3) ON (c=b AND x=9)
      WHERE c IS NULL;
--#
SELECT * FROM test;
--#
CREATE TABLE t1(c0);
--#
SELECT * FROM t0 LEFT JOIN t1 
  WHERE (t1.c0 BETWEEN 0 AND 0) > ('' AND t0.c0);
--#
CREATE VIEW v0(c0) AS SELECT CAST(t0.c0 AS INTEGER) FROM t0;
--#
SELECT typeof(c0), c0 FROM v0 WHERE c0>='0'
--#
SELECT * FROM t0, v0 WHERE v0.c0 >= '0';
--#
SELECT * FROM t0 LEFT JOIN v0 WHERE v0.c0 >= '0';
--#
SELECT * FROM t0 LEFT JOIN v0 ON v0.c0 >= '0';
--#
SELECT * FROM t0 LEFT JOIN v0 ON v0.c0 >= '0' WHERE TRUE 
  UNION SELECT 0,0 WHERE 0;
--#
CREATE TABLE t1 (aaa);
--#
INSERT INTO t1 VALUES(23456);
--#
CREATE TABLE t2(bbb);
--#
CREATE VIEW v2(ccc) AS SELECT bbb IS 1234 FROM t2;
--#
SELECT ccc, ccc IS NULL AS ddd FROM t1 LEFT JOIN v2;
--#
CREATE TABLE t1 (x INTEGER);
--#
INSERT INTO t1 VALUES(1);   -- Some true value
--#
CREATE TABLE t2 (z TEXT);
--#
INSERT INTO t2 VALUES('some value');
--#
CREATE TABLE t3(w TEXT);
--#
INSERT INTO t3 VALUES('some other value');
--#
SELECT (
    SELECT 1 FROM t2 LEFT JOIN (SELECT x AS v FROM t3) ON 500=v WHERE (v OR FALSE)
  ) FROM t1;
--#
SELECT (
    SELECT 1 FROM t2 LEFT JOIN (SELECT x AS v FROM t3) ON 500=v WHERE (v)
  ) FROM t1;
--#
CREATE TABLE t1(x TEXT, y INTEGER);
--#
INSERT INTO t1(x,y) VALUES(NULL,-2),(NULL,1),('0',2);
--#
CREATE TABLE t2(z INTEGER);
--#
INSERT INTO t2(z) VALUES(2),(-2);
--#
CREATE VIEW t3 AS SELECT z, (SELECT count(*) FROM t1) AS w FROM t2;
--#
SELECT * FROM t1 LEFT JOIN t3 ON y=z;
--#
DROP VIEW t3;
--#
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<100)
    INSERT INTO t1(a) SELECT n FROM c;
--#
CREATE VIEW t2(b) AS SELECT a FROM t1;
--#
CREATE TABLE t1(a1 INTEGER PRIMARY KEY, b1 INT);
--#
CREATE TABLE t2(c2 INT, d2 INTEGER PRIMARY KEY);
--#
CREATE TABLE t3(e3 INTEGER PRIMARY KEY);
--#
INSERT INTO t1 VALUES(33,0);
--#
INSERT INTO t2 VALUES(33,1),(33,2);
--#
SELECT t1.a1, t2.d2
    FROM (t1 LEFT JOIN t3 ON t3.e3=t1.b1) JOIN t2 ON t2.c2=t1.a1
   WHERE t1.a1=33
   ORDER BY t2.d2 DESC;
--#
SELECT * FROM aa LEFT JOIN cc ON (a=b) JOIN bb ON (b=coalesce(c,1));
--#
SELECT * FROM aa RIGHT JOIN cc ON (a=b) JOIN bb ON (b=coalesce(c,1));
--#
SELECT * FROM aa JOIN cc ON (a=b) JOIN bb ON (b=c);
--#
INSERT INTO t1 VALUES(3,33);
--#
INSERT INTO t2 VALUES(11,111);
--#
INSERT INTO t2 VALUES(33,333);
--#
INSERT INTO t2 VALUES(44,444);
--#
CREATE TABLE t3(c,d);
--#
INSERT INTO t3 VALUES(111,1111);
--#
INSERT INTO t3 VALUES(444,4444);
--#
INSERT INTO t3 VALUES(555,5555);
--#
SELECT * FROM
      t1 NATURAL JOIN t2 NATURAL JOIN t3
--#
SELECT * FROM
      t1 NATURAL JOIN t2 NATURAL LEFT OUTER JOIN t3
--#
SELECT * FROM
      t1 NATURAL LEFT OUTER JOIN t2 NATURAL JOIN t3
--#
SELECT * FROM
      t2 NATURAL RIGHT OUTER JOIN t1 NATURAL JOIN t3
--#
SELECT * FROM
        t1 NATURAL LEFT OUTER JOIN (t2 NATURAL JOIN t3)
--#
SELECT a, b, c, d FROM
        t2 NATURAL JOIN t3 NATURAL RIGHT JOIN t1
--#
create temp table t1(a integer, b varchar(10));
--#
insert into t1 values(1,'one');
--#
insert into t1 values(2,'two');
--#
insert into t1 values(3,'three');
--#
insert into t1 values(4,'four');
--#
create temp table t2(x integer, y varchar(10), z varchar(10));
--#
insert into t2 values(2,'niban','ok');
--#
insert into t2 values(4,'yonban','err');
--#
select * from t1 left outer join t2 on t1.a=t2.x where t2.z='ok'
--#
create table t1(a integer, b varchar(10));
--#
create table t2(x integer, y varchar(10), z varchar(10));
--#
select * from t1 left outer join t2 on t1.a=t2.x and t2.z='ok'
--#
create index i2 on t2(z);
--#
select * from t1 left outer join t2 on t1.a=t2.x where t2.z>='ok'
--#
select * from t1 left outer join t2 on t1.a=t2.x and t2.z>='ok'
--#
select * from t1 left outer join t2 on t1.a=t2.x where t2.z IN ('ok')
--#
select * from t1 left outer join t2 on t1.a=t2.x and t2.z IN ('ok')
--#
INSERT INTO x1 VALUES(1);
--#
CREATE TABLE x2(b NOT NULL);
--#
CREATE TABLE x3(c, d);
--#
INSERT INTO x3 VALUES('a', NULL);
--#
INSERT INTO x3 VALUES('b', NULL);
--#
INSERT INTO x3 VALUES('c', NULL);
--#
SELECT * FROM x1 LEFT JOIN x2 LEFT JOIN x3 ON x3.d = x2.b;
--#
CREATE TABLE t1(x text NOT NULL, y text);
--#
CREATE TABLE t2(u text NOT NULL, x text NOT NULL);
--#
CREATE TABLE t3(w text NOT NULL, v text);
--#
CREATE TABLE t4(w text NOT NULL, z text NOT NULL);
--#
CREATE TABLE t5(z text NOT NULL, m text);
--#
INSERT INTO t1 VALUES('f6d7661f-4efe-4c90-87b5-858e61cd178b',NULL);
--#
INSERT INTO t1 VALUES('f6ea82c3-2cad-45ce-ae8f-3ddca4fb2f48',NULL);
--#
INSERT INTO t1 VALUES('f6f47499-ecb4-474b-9a02-35be73c235e5',NULL);
--#
INSERT INTO t1 VALUES('56f47499-ecb4-474b-9a02-35be73c235e5',NULL);
--#
INSERT INTO t3 VALUES('007f2033-cb20-494c-b135-a1e4eb66130c',
                        'f6d7661f-4efe-4c90-87b5-858e61cd178b');
--#
SELECT *
    FROM t3
         INNER JOIN t1 ON t1.x= t3.v AND t1.y IS NULL
         LEFT JOIN t4  ON t4.w = t3.w
         LEFT JOIN t5  ON t5.z = t4.z
         LEFT JOIN t2  ON t2.u = t5.m
         LEFT JOIN t1 xyz ON xyz.y = t2.x;
--#
DROP TABLE IF EXISTS x3;
--#
SELECT * FROM x1 LEFT JOIN x2 JOIN x3 WHERE x3.d = x2.b;
--#
SELECT *
  FROM (
      SELECT 'apple' fruit
      UNION ALL SELECT 'banana'
  ) a
  JOIN (
      SELECT 'apple' fruit
      UNION ALL SELECT 'banana'
  ) b ON a.fruit=b.fruit
  LEFT JOIN (
      SELECT 1 isyellow
  ) c ON b.fruit='banana';
--#
SELECT *
    FROM (SELECT 'apple' fruit UNION ALL SELECT 'banana')
         LEFT JOIN (SELECT 1) ON fruit='banana';
--#
CREATE TABLE y1(x, y, z);
--#
INSERT INTO y1 VALUES(0, 0, 1);
--#
CREATE TABLE y2(a);
--#
SELECT count(z) FROM y1 LEFT JOIN y2 ON x GROUP BY y;
--#
SELECT count(z) FROM ( SELECT * FROM y1 ) LEFT JOIN y2 ON x GROUP BY y;
--#
CREATE VIEW v1 AS SELECT x, y, z FROM y1;
--#
SELECT count(z) FROM v1 LEFT JOIN y2 ON x GROUP BY y;
--#
SELECT count(z) FROM ( SELECT * FROM y1 ) LEFT JOIN y2 ON x
--#
SELECT * FROM ( SELECT * FROM y1 ) LEFT JOIN y2 ON x
--#
CREATE TABLE t2(y INTEGER PRIMARY KEY,a,b);
--#
SELECT * FROM t1 LEFT JOIN t2 ON a=2 OR b=3 WHERE y IS NULL;
--#
SELECT ifnull(z, '!!!') FROM t3 LEFT JOIN t4 ON (x=y);
--#
CREATE INDEX t4i ON t4(y, ifnull(z, '!!!'));
--#
CREATE TABLE t1(aa, bb);
--#
CREATE INDEX t1x1 on t1(abs(aa), abs(bb));
--#
INSERT INTO t1 VALUES(-2,-3),(+2,-3),(-2,+3),(+2,+3);
--#
SELECT * FROM (t1) 
   WHERE ((abs(aa)=1 AND 1=2) OR abs(aa)=2)
     AND abs(bb)=3
  ORDER BY +1, +2;
--#
CREATE INDEX t2xy ON t2(x, y);
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50000
  )
  INSERT INTO t2 SELECT i/10, i, NULL FROM s;
--#
INSERT INTO t3(x) VALUES(1);
--#
CREATE INDEX t3x ON t3(x);
--#
CREATE INDEX t4xy ON t4(x, y);
--#
CREATE INDEX t4xz ON t4(x, z);
--#
WITH s(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50000)
  INSERT INTO t4 SELECT i/10, i, i FROM s;
--#
UPDATE sqlite_stat1 SET stat='1000000 10 1' WHERE idx='t3x';
--#
CREATE TABLE t0 (c0, c1, PRIMARY KEY (c0, c1));
--#
CREATE TABLE t1 (c0);
--#
INSERT INTO t1 VALUES (2);
--#
INSERT INTO t0 VALUES(0, 10);
--#
INSERT INTO t0 VALUES(1, 10);
--#
INSERT INTO t0 VALUES(2, 10);
--#
INSERT INTO t0 VALUES(3, 10);
--#
SELECT * FROM t0, t1 
  WHERE (t0.c1 >= 1 OR t0.c1 < 1) AND t0.c0 IN (1, t1.c0) ORDER BY 1;
--#
CREATE TABLE t1(a ,b FLOAT);
--#
CREATE INDEX t1x1 ON t1(a,b,a,a,a,a,a,a,a,a,a,b);
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1x1','648 324 81 81 81 81 81 81 81081 81 81 81');
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<20)
    INSERT INTO t1(x) SELECT 0 FROM c;
--#
CREATE INDEX t1x1 ON t1(x BETWEEN 0 AND 10, x);
--#
INSERT INTO t1 VALUES(0),(0);
--#
CREATE VIEW v1 AS SELECT * FROM t1 NATURAL JOIN t1 WHERE (x BETWEEN 0 AND 10) OR true;
--#
CREATE VIEW v2 AS SELECT * FROM v1 NATURAL JOIN v1;
--#
CREATE VIEW v3 AS SELECT * FROM v2, v1 USING (x) GROUP BY x;
--#
SELECT x FROM v3;
--#
CREATE TABLE t2(c INTEGER PRIMARY KEY, d INT);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<8)
  INSERT INTO t1(a,b) SELECT x, 10*x FROM c;
--#
INSERT INTO t2(c,d) SELECT b*2, 100*a FROM t1;
--#
INSERT INTO sqlite_stat1(tbl,idx,stat) VALUES
    ('t1',NULL,150105),('t2',NULL,98747);
--#
SELECT count(*) FROM t1 LEFT JOIN t2 ON c=b WHERE d IS NULL;
--#
SELECT count(*) FROM t1 LEFT JOIN t2 ON c=b WHERE d=100;
--#
SELECT count(*) FROM t1 LEFT JOIN t2 ON c=b WHERE d>=300;
--#
CREATE TABLE t1(a INT, b INT, c INT);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
    INSERT INTO t1(a,b,c) SELECT x, x*1000, x*1000000 FROM c;
--#
CREATE TABLE t2(b INT, x INT);
--#
INSERT INTO t2(b,x) SELECT b, a FROM t1 WHERE a%3==0;
--#
CREATE TABLE t3(c INT, y INT);
--#
INSERT INTO t3(c,y) SELECT c, a FROM t1 WHERE a%4==0;
--#
CREATE INDEX t3c ON t3(c);
--#
INSERT INTO t1(a,b,c) VALUES(200, 200000, NULL);
--#
SELECT * FROM t1 NATURAL JOIN t2 NATURAL JOIN t3 WHERE x>0 AND y>0
  ORDER BY +a;
--#
SELECT a FROM 
      (SELECT a FROM t1 NATURAL LEFT JOIN t1) NATURAL LEFT JOIN t1 
  WHERE (rowid,1)<=(5,0);
--#
CREATE TABLE t1(a integer primary key, b integer, c integer);
--#
CREATE TABLE t2(x integer primary key, y);
--#
CREATE TABLE t3(p integer primary key, q);
--#
INSERT INTO t3 VALUES(11,'t3-11');
--#
INSERT INTO t3 VALUES(12,'t3-12');
--#
INSERT INTO t2 VALUES(11,'t2-11');
--#
INSERT INTO t2 VALUES(12,'t2-12');
--#
INSERT INTO t1 VALUES(1, 5, 0);
--#
INSERT INTO t1 VALUES(2, 11, 2);
--#
INSERT INTO t1 VALUES(3, 12, 1);
--#
select * from t1 left join t2 on t1.b=t2.x and t1.c=1
--#
select * from t1 left join t2 on t1.b=t2.x where t1.c=1
--#
select * from t1 left join t2 on t1.b=t2.x and t1.c=1
                     left join t3 on t1.b=t3.p and t1.c=2
--#
select * from t1 left join t2 on t1.b=t2.x and t1.c=1
                     left join t3 on t1.b=t3.p where t1.c=2
--#
CREATE TABLE ab(a,b);
--#
INSERT INTO "ab" VALUES(1,2);
--#
INSERT INTO "ab" VALUES(3,NULL);
--#
CREATE TABLE xy(x,y);
--#
INSERT INTO "xy" VALUES(2,3);
--#
INSERT INTO "xy" VALUES(NULL,1);
--#
SELECT * FROM xy LEFT JOIN ab ON 0
--#
SELECT * FROM xy LEFT JOIN ab ON 1
--#
SELECT * FROM xy LEFT JOIN ab ON NULL
--#
SELECT * FROM xy LEFT JOIN ab ON 0 WHERE 0
--#
SELECT * FROM xy LEFT JOIN ab ON 1 WHERE 0
--#
SELECT * FROM xy LEFT JOIN ab ON NULL WHERE 0
--#
SELECT * FROM xy LEFT JOIN ab ON 0 WHERE 1
--#
SELECT * FROM xy LEFT JOIN ab ON 1 WHERE 1
--#
SELECT * FROM xy LEFT JOIN ab ON NULL WHERE 1
--#
SELECT * FROM xy LEFT JOIN ab ON 0 WHERE NULL
--#
SELECT * FROM xy LEFT JOIN ab ON 1 WHERE NULL
--#
SELECT * FROM xy LEFT JOIN ab ON NULL WHERE NULL
--#
CREATE TABLE tx(a, b, c, d, e, f, g, h, i, j, k, l, m, n, o PRIMARY KEY) 
  WITHOUT ROWID;
--#
INSERT INTO tx VALUES(
    1,2,3,4,5,6,7,8,9,10,11,12,13,14,15
  );
--#
SELECT o FROM tx NATURAL JOIN tx;
--#
CREATE TABLE ty(a,Ñ,x6,x7,x8,Q,I,v,x1,L,E,x2,x3,x4,x5,s,g PRIMARY KEY,b,c)
  WITHOUT ROWID;
--#
SELECT a FROM ty NATURAL JOIN ty;
--#
SELECT * FROM t1 LEFT JOIN t2 USING(a) LEFT JOIN t3 USING(a);
--#
SELECT t1.a, t3.b 
      FROM t1 LEFT JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t2.a=t3.a;
--#
SELECT t1.a, t3.b
      FROM t1 LEFT JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t1.a=t3.a;
--#
CREATE TABLE t2(y,z);
