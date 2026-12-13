-- ==========================================================
-- Endo-Nutri: enrich 6 more drugs with PubChem and ChEMBL data
-- (run once, as root, in MySQL Workbench)
--
-- Before this script these drugs were stored as text only in prescription.medication.
-- It adds them to medication, adds their molecular targets, and links the
-- 31 existing prescriptions to them (prescription.medication_id).
--
-- Data retrieved on 2026-12-13 from:
--   PubChem PUG REST: CID, molecular formula, molecular weight, InChIKey
--   ChEMBL API:       molecule ChEMBL ID, mechanism of action, targets
-- ==========================================================
USE endo_nutri;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;   -- Workbench blocks UPDATE ... JOIN in "safe updates" mode; switched back at the end
START TRANSACTION;

-- 1. Drugs (ids 4-9; 1-3 already exist)
INSERT INTO medication (medication_id, name, pubchem_cid, medication_chembl_id, inchikey, molecular_formula, molecular_weight) VALUES
  (4, 'Insulin glargine', 118984454, 'CHEMBL1201497', 'COCFEDIXXNGUNL-RFKWWTKHSA-N', 'C267H404N72O78S6', 6063.00),
  (5, 'Insulin detemir',  16137271,  'CHEMBL2104391', 'UGOZVNFCFYTPAZ-IOXYNQHNSA-N', 'C267H402N64O76S6', 5917.00),
  (6, 'Semaglutide',      56843331,  'CHEMBL2108724', 'DLSWIYLPEUIQAV-CCUURXOWSA-N', 'C187H291N45O59',   4114.00),
  (7, 'Atorvastatin',     60823,     'CHEMBL1487',    'XUKUURHRXDUEBC-KAYWLYCHSA-N', 'C33H35FN2O5',       558.60),
  (8, 'Enalapril',        5388962,   'CHEMBL578',     'GBXSMTUPTTWBMN-XIRDDKMYSA-N', 'C20H28N2O5',        376.40),
  (9, 'Alendronic acid',  2088,      'CHEMBL870',     'OGSPWJRAVKPPFI-UHFFFAOYSA-N', 'C4H13NO7P2',        249.10);

-- 2. New molecular targets (all single human proteins)
INSERT INTO target (target_chembl_id, target_name, target_type, organism) VALUES
  ('CHEMBL1981', 'Insulin receptor',                                    'SINGLE PROTEIN', 'Homo sapiens'),
  ('CHEMBL1784', 'Glucagon-like peptide 1 receptor',                    'SINGLE PROTEIN', 'Homo sapiens'),
  ('CHEMBL402',  '3-hydroxy-3-methylglutaryl-coenzyme A reductase',     'SINGLE PROTEIN', 'Homo sapiens'),
  ('CHEMBL1808', 'Angiotensin-converting enzyme',                       'SINGLE PROTEIN', 'Homo sapiens'),
  ('CHEMBL1782', 'Farnesyl pyrophosphate synthase',                     'SINGLE PROTEIN', 'Homo sapiens');

-- 3. Drug -> target, with the mechanism of action from ChEMBL
INSERT INTO medication_target (medication_id, target_chembl_id, action_type, mechanism_of_action) VALUES
  (4, 'CHEMBL1981', 'AGONIST',   'Insulin receptor agonist'),
  (5, 'CHEMBL1981', 'AGONIST',   'Insulin receptor agonist'),
  (6, 'CHEMBL1784', 'AGONIST',   'Glucagon-like peptide 1 receptor agonist'),
  (7, 'CHEMBL402',  'INHIBITOR', 'HMG-CoA reductase inhibitor'),
  (8, 'CHEMBL1808', 'INHIBITOR', 'Angiotensin-converting enzyme inhibitor'),
  (9, 'CHEMBL1782', 'INHIBITOR', 'Farnesyl diphosphate synthase inhibitor');

-- 4. Link the existing prescriptions to the new drugs (matched by name)
UPDATE prescription p
JOIN medication m ON m.name = p.medication
SET p.medication_id = m.medication_id
WHERE p.medication_id IS NULL;

COMMIT;
SET SQL_SAFE_UPDATES = 1;

-- Check: should show 9 drugs and 0 prescriptions without a medication_id
SELECT COUNT(*) AS drugs FROM medication;
SELECT COUNT(*) AS unlinked_prescriptions FROM prescription WHERE medication_id IS NULL;
