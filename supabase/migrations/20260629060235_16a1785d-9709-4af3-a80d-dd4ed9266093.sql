-- ============================================================
-- HARMONY HEALTH SYSTEM — COMPLETE DATABASE SCHEMA (IDEMPOTENT)
-- Ensured enum value compatibility and text-cast safety
-- ============================================================

-- ============================================================
-- 1. ENUMS (Create type if missing + Add all values if missing)
-- ============================================================

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'app_role') THEN
    CREATE TYPE public.app_role AS ENUM ('patient');
  END IF;
END $$;
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'super_admin';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'hospital_admin';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'doctor';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'receptionist';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'nurse';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'pharmacist';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'lab_technician';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'accountant';
ALTER TYPE public.app_role ADD VALUE IF NOT EXISTS 'patient';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'appointment_status') THEN
    CREATE TYPE public.appointment_status AS ENUM ('scheduled');
  END IF;
END $$;
ALTER TYPE public.appointment_status ADD VALUE IF NOT EXISTS 'scheduled';
ALTER TYPE public.appointment_status ADD VALUE IF NOT EXISTS 'confirmed';
ALTER TYPE public.appointment_status ADD VALUE IF NOT EXISTS 'in_progress';
ALTER TYPE public.appointment_status ADD VALUE IF NOT EXISTS 'completed';
ALTER TYPE public.appointment_status ADD VALUE IF NOT EXISTS 'cancelled';
ALTER TYPE public.appointment_status ADD VALUE IF NOT EXISTS 'no_show';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'gender') THEN
    CREATE TYPE public.gender AS ENUM ('other');
  END IF;
END $$;
ALTER TYPE public.gender ADD VALUE IF NOT EXISTS 'male';
ALTER TYPE public.gender ADD VALUE IF NOT EXISTS 'female';
ALTER TYPE public.gender ADD VALUE IF NOT EXISTS 'other';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'blood_group') THEN
    CREATE TYPE public.blood_group AS ENUM ('unknown');
  END IF;
END $$;
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'A+';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'A-';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'B+';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'B-';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'AB+';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'AB-';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'O+';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'O-';
ALTER TYPE public.blood_group ADD VALUE IF NOT EXISTS 'unknown';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'bed_status') THEN
    CREATE TYPE public.bed_status AS ENUM ('available');
  END IF;
END $$;
ALTER TYPE public.bed_status ADD VALUE IF NOT EXISTS 'available';
ALTER TYPE public.bed_status ADD VALUE IF NOT EXISTS 'occupied';
ALTER TYPE public.bed_status ADD VALUE IF NOT EXISTS 'maintenance';
ALTER TYPE public.bed_status ADD VALUE IF NOT EXISTS 'reserved';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'admission_status') THEN
    CREATE TYPE public.admission_status AS ENUM ('admitted');
  END IF;
END $$;
ALTER TYPE public.admission_status ADD VALUE IF NOT EXISTS 'admitted';
ALTER TYPE public.admission_status ADD VALUE IF NOT EXISTS 'discharged';
ALTER TYPE public.admission_status ADD VALUE IF NOT EXISTS 'transferred';
ALTER TYPE public.admission_status ADD VALUE IF NOT EXISTS 'absconded';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'triage_level') THEN
    CREATE TYPE public.triage_level AS ENUM ('non_urgent');
  END IF;
END $$;
ALTER TYPE public.triage_level ADD VALUE IF NOT EXISTS 'critical';
ALTER TYPE public.triage_level ADD VALUE IF NOT EXISTS 'emergency';
ALTER TYPE public.triage_level ADD VALUE IF NOT EXISTS 'urgent';
ALTER TYPE public.triage_level ADD VALUE IF NOT EXISTS 'semi_urgent';
ALTER TYPE public.triage_level ADD VALUE IF NOT EXISTS 'non_urgent';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'lab_test_status') THEN
    CREATE TYPE public.lab_test_status AS ENUM ('requested');
  END IF;
END $$;
ALTER TYPE public.lab_test_status ADD VALUE IF NOT EXISTS 'requested';
ALTER TYPE public.lab_test_status ADD VALUE IF NOT EXISTS 'sample_collected';
ALTER TYPE public.lab_test_status ADD VALUE IF NOT EXISTS 'in_progress';
ALTER TYPE public.lab_test_status ADD VALUE IF NOT EXISTS 'completed';
ALTER TYPE public.lab_test_status ADD VALUE IF NOT EXISTS 'cancelled';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'radiology_status') THEN
    CREATE TYPE public.radiology_status AS ENUM ('requested');
  END IF;
END $$;
ALTER TYPE public.radiology_status ADD VALUE IF NOT EXISTS 'requested';
ALTER TYPE public.radiology_status ADD VALUE IF NOT EXISTS 'scheduled';
ALTER TYPE public.radiology_status ADD VALUE IF NOT EXISTS 'in_progress';
ALTER TYPE public.radiology_status ADD VALUE IF NOT EXISTS 'completed';
ALTER TYPE public.radiology_status ADD VALUE IF NOT EXISTS 'cancelled';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'invoice_status') THEN
    CREATE TYPE public.invoice_status AS ENUM ('draft');
  END IF;
END $$;
ALTER TYPE public.invoice_status ADD VALUE IF NOT EXISTS 'draft';
ALTER TYPE public.invoice_status ADD VALUE IF NOT EXISTS 'sent';
ALTER TYPE public.invoice_status ADD VALUE IF NOT EXISTS 'paid';
ALTER TYPE public.invoice_status ADD VALUE IF NOT EXISTS 'partially_paid';
ALTER TYPE public.invoice_status ADD VALUE IF NOT EXISTS 'overdue';
ALTER TYPE public.invoice_status ADD VALUE IF NOT EXISTS 'cancelled';
ALTER TYPE public.invoice_status ADD VALUE IF NOT EXISTS 'refunded';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'payment_method') THEN
    CREATE TYPE public.payment_method AS ENUM ('cash');
  END IF;
END $$;
ALTER TYPE public.payment_method ADD VALUE IF NOT EXISTS 'cash';
ALTER TYPE public.payment_method ADD VALUE IF NOT EXISTS 'card';
ALTER TYPE public.payment_method ADD VALUE IF NOT EXISTS 'upi';
ALTER TYPE public.payment_method ADD VALUE IF NOT EXISTS 'net_banking';
ALTER TYPE public.payment_method ADD VALUE IF NOT EXISTS 'insurance';
ALTER TYPE public.payment_method ADD VALUE IF NOT EXISTS 'cheque';
ALTER TYPE public.payment_method ADD VALUE IF NOT EXISTS 'other';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'transaction_type') THEN
    CREATE TYPE public.transaction_type AS ENUM ('income');
  END IF;
END $$;
ALTER TYPE public.transaction_type ADD VALUE IF NOT EXISTS 'income';
ALTER TYPE public.transaction_type ADD VALUE IF NOT EXISTS 'expense';
ALTER TYPE public.transaction_type ADD VALUE IF NOT EXISTS 'refund';
ALTER TYPE public.transaction_type ADD VALUE IF NOT EXISTS 'adjustment';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'inventory_category') THEN
    CREATE TYPE public.inventory_category AS ENUM ('other');
  END IF;
END $$;
ALTER TYPE public.inventory_category ADD VALUE IF NOT EXISTS 'equipment';
ALTER TYPE public.inventory_category ADD VALUE IF NOT EXISTS 'consumable';
ALTER TYPE public.inventory_category ADD VALUE IF NOT EXISTS 'medicine';
ALTER TYPE public.inventory_category ADD VALUE IF NOT EXISTS 'instrument';
ALTER TYPE public.inventory_category ADD VALUE IF NOT EXISTS 'other';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'shift_type') THEN
    CREATE TYPE public.shift_type AS ENUM ('general');
  END IF;
END $$;
ALTER TYPE public.shift_type ADD VALUE IF NOT EXISTS 'morning';
ALTER TYPE public.shift_type ADD VALUE IF NOT EXISTS 'afternoon';
ALTER TYPE public.shift_type ADD VALUE IF NOT EXISTS 'night';
ALTER TYPE public.shift_type ADD VALUE IF NOT EXISTS 'general';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'leave_status') THEN
    CREATE TYPE public.leave_status AS ENUM ('pending');
  END IF;
END $$;
ALTER TYPE public.leave_status ADD VALUE IF NOT EXISTS 'pending';
ALTER TYPE public.leave_status ADD VALUE IF NOT EXISTS 'approved';
ALTER TYPE public.leave_status ADD VALUE IF NOT EXISTS 'rejected';
ALTER TYPE public.leave_status ADD VALUE IF NOT EXISTS 'cancelled';

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'audit_action') THEN
    CREATE TYPE public.audit_action AS ENUM ('view');
  END IF;
END $$;
ALTER TYPE public.audit_action ADD VALUE IF NOT EXISTS 'login';
ALTER TYPE public.audit_action ADD VALUE IF NOT EXISTS 'logout';
ALTER TYPE public.audit_action ADD VALUE IF NOT EXISTS 'create';
ALTER TYPE public.audit_action ADD VALUE IF NOT EXISTS 'update';
ALTER TYPE public.audit_action ADD VALUE IF NOT EXISTS 'delete';
ALTER TYPE public.audit_action ADD VALUE IF NOT EXISTS 'view';
ALTER TYPE public.audit_action ADD VALUE IF NOT EXISTS 'export';


-- ============================================================
-- 2. ALL TABLES CREATION (Base structures first)
-- ============================================================

-- PROFILES
CREATE TABLE IF NOT EXISTS public.profiles (
  id          UUID PRIMARY KEY,
  full_name   TEXT,
  email       TEXT,
  phone       TEXT,
  job_title   TEXT,
  avatar_url  TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- USER ROLES
CREATE TABLE IF NOT EXISTS public.user_roles (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id    UUID NOT NULL,
  role       public.app_role NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (user_id, role)
);

-- DEPARTMENTS
CREATE TABLE IF NOT EXISTS public.departments (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name         TEXT NOT NULL UNIQUE,
  description  TEXT,
  head_id      UUID REFERENCES public.profiles(id),
  is_active    BOOLEAN NOT NULL DEFAULT true,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- DOCTORS
CREATE TABLE IF NOT EXISTS public.doctors (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         UUID NOT NULL REFERENCES public.profiles(id),
  department_id   UUID REFERENCES public.departments(id),
  specialization  TEXT,
  qualification   TEXT,
  license_number  TEXT,
  experience_years INT,
  consultation_fee NUMERIC(10,2) DEFAULT 0,
  is_available    BOOLEAN NOT NULL DEFAULT true,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- DOCTOR SCHEDULES
CREATE TABLE IF NOT EXISTS public.doctor_schedules (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  doctor_id    UUID NOT NULL REFERENCES public.doctors(id) ON DELETE CASCADE,
  day_of_week  INT NOT NULL CHECK (day_of_week BETWEEN 0 AND 6),
  start_time   TIME NOT NULL,
  end_time     TIME NOT NULL,
  max_patients INT DEFAULT 30,
  is_active    BOOLEAN NOT NULL DEFAULT true,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- DOCTOR LEAVES
CREATE TABLE IF NOT EXISTS public.doctor_leaves (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  doctor_id   UUID NOT NULL REFERENCES public.doctors(id) ON DELETE CASCADE,
  start_date  DATE NOT NULL,
  end_date    DATE NOT NULL,
  reason      TEXT,
  status      public.leave_status NOT NULL DEFAULT 'pending',
  approved_by UUID REFERENCES public.profiles(id),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PATIENTS
CREATE TABLE IF NOT EXISTS public.patients (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         UUID REFERENCES public.profiles(id),
  patient_code    TEXT UNIQUE,
  first_name      TEXT NOT NULL,
  last_name       TEXT,
  date_of_birth   DATE,
  gender          public.gender,
  blood_group     public.blood_group DEFAULT 'unknown',
  phone           TEXT,
  email           TEXT,
  address         TEXT,
  city            TEXT,
  state           TEXT,
  pin_code        TEXT,
  emergency_contact_name  TEXT,
  emergency_contact_phone TEXT,
  allergies       TEXT[],
  chronic_conditions TEXT[],
  insurance_provider TEXT,
  insurance_id    TEXT,
  notes           TEXT,
  is_active       BOOLEAN NOT NULL DEFAULT true,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- MEDICAL HISTORY
CREATE TABLE IF NOT EXISTS public.medical_history (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id  UUID NOT NULL REFERENCES public.patients(id) ON DELETE CASCADE,
  doctor_id   UUID REFERENCES public.doctors(id),
  diagnosis   TEXT NOT NULL,
  treatment   TEXT,
  notes       TEXT,
  visit_date  DATE NOT NULL DEFAULT CURRENT_DATE,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PATIENT DOCUMENTS
CREATE TABLE IF NOT EXISTS public.patient_documents (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id  UUID NOT NULL REFERENCES public.patients(id) ON DELETE CASCADE,
  file_name   TEXT NOT NULL,
  file_url    TEXT NOT NULL,
  file_type   TEXT,
  file_size   INT,
  uploaded_by UUID REFERENCES public.profiles(id),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- APPOINTMENTS
CREATE TABLE IF NOT EXISTS public.appointments (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id      UUID NOT NULL REFERENCES public.patients(id),
  doctor_id       UUID NOT NULL REFERENCES public.doctors(id),
  department_id   UUID REFERENCES public.departments(id),
  appointment_date DATE NOT NULL,
  start_time      TIME NOT NULL,
  end_time        TIME,
  token_number    INT,
  status          public.appointment_status NOT NULL DEFAULT 'scheduled',
  reason          TEXT,
  notes           TEXT,
  cancelled_reason TEXT,
  created_by      UUID REFERENCES public.profiles(id),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PRESCRIPTIONS
CREATE TABLE IF NOT EXISTS public.prescriptions (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  appointment_id  UUID REFERENCES public.appointments(id),
  patient_id      UUID NOT NULL REFERENCES public.patients(id),
  doctor_id       UUID NOT NULL REFERENCES public.doctors(id),
  diagnosis       TEXT,
  notes           TEXT,
  follow_up_date  DATE,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PRESCRIPTION ITEMS
CREATE TABLE IF NOT EXISTS public.prescription_items (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  prescription_id UUID NOT NULL REFERENCES public.prescriptions(id) ON DELETE CASCADE,
  medicine_name   TEXT NOT NULL,
  dosage          TEXT,
  frequency       TEXT,
  duration        TEXT,
  instructions    TEXT,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- WARDS
CREATE TABLE IF NOT EXISTS public.wards (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name        TEXT NOT NULL UNIQUE,
  department_id UUID REFERENCES public.departments(id),
  floor       TEXT,
  total_beds  INT NOT NULL DEFAULT 0,
  is_active   BOOLEAN NOT NULL DEFAULT true,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- BEDS
CREATE TABLE IF NOT EXISTS public.beds (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  ward_id    UUID NOT NULL REFERENCES public.wards(id) ON DELETE CASCADE,
  bed_number TEXT NOT NULL,
  bed_type   TEXT DEFAULT 'General',
  status     public.bed_status NOT NULL DEFAULT 'available',
  daily_rate NUMERIC(10,2) DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (ward_id, bed_number)
);

-- ADMISSIONS
CREATE TABLE IF NOT EXISTS public.admissions (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id      UUID NOT NULL REFERENCES public.patients(id),
  doctor_id       UUID NOT NULL REFERENCES public.doctors(id),
  bed_id          UUID REFERENCES public.beds(id),
  ward_id         UUID REFERENCES public.wards(id),
  admission_date  TIMESTAMPTZ NOT NULL DEFAULT now(),
  discharge_date  TIMESTAMPTZ,
  status          public.admission_status NOT NULL DEFAULT 'admitted',
  reason          TEXT,
  discharge_notes TEXT,
  created_by      UUID REFERENCES public.profiles(id),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- BED TRANSFERS
CREATE TABLE IF NOT EXISTS public.bed_transfers (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  admission_id  UUID NOT NULL REFERENCES public.admissions(id) ON DELETE CASCADE,
  from_bed_id   UUID REFERENCES public.beds(id),
  to_bed_id     UUID NOT NULL REFERENCES public.beds(id),
  reason        TEXT,
  transferred_by UUID REFERENCES public.profiles(id),
  transferred_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- MEDICINES
CREATE TABLE IF NOT EXISTS public.medicines (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name            TEXT NOT NULL,
  generic_name    TEXT,
  brand           TEXT,
  category        TEXT,
  dosage_form     TEXT,
  strength        TEXT,
  unit_price      NUMERIC(10,2) NOT NULL DEFAULT 0,
  stock_quantity  INT NOT NULL DEFAULT 0,
  reorder_level   INT DEFAULT 10,
  expiry_date     DATE,
  batch_number    TEXT,
  supplier        TEXT,
  is_active       BOOLEAN NOT NULL DEFAULT true,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PHARMACY SALES
CREATE TABLE IF NOT EXISTS public.pharmacy_sales (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id    UUID REFERENCES public.patients(id),
  prescription_id UUID REFERENCES public.prescriptions(id),
  total_amount  NUMERIC(10,2) NOT NULL DEFAULT 0,
  discount      NUMERIC(10,2) DEFAULT 0,
  net_amount    NUMERIC(10,2) NOT NULL DEFAULT 0,
  payment_method public.payment_method DEFAULT 'cash',
  sold_by       UUID REFERENCES public.profiles(id),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PHARMACY SALE ITEMS
CREATE TABLE IF NOT EXISTS public.pharmacy_sale_items (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  sale_id      UUID NOT NULL REFERENCES public.pharmacy_sales(id) ON DELETE CASCADE,
  medicine_id  UUID NOT NULL REFERENCES public.medicines(id),
  quantity     INT NOT NULL DEFAULT 1,
  unit_price   NUMERIC(10,2) NOT NULL,
  total_price  NUMERIC(10,2) NOT NULL,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- LAB TEST CATALOG
CREATE TABLE IF NOT EXISTS public.lab_test_catalog (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  test_name     TEXT NOT NULL,
  test_code     TEXT UNIQUE,
  category      TEXT,
  description   TEXT,
  normal_range  TEXT,
  unit          TEXT,
  price         NUMERIC(10,2) NOT NULL DEFAULT 0,
  turnaround_hours INT DEFAULT 24,
  is_active     BOOLEAN NOT NULL DEFAULT true,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- LAB ORDERS
CREATE TABLE IF NOT EXISTS public.lab_orders (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id      UUID NOT NULL REFERENCES public.patients(id),
  doctor_id       UUID NOT NULL REFERENCES public.doctors(id),
  appointment_id  UUID REFERENCES public.appointments(id),
  status          public.lab_test_status NOT NULL DEFAULT 'requested',
  priority        TEXT DEFAULT 'normal',
  notes           TEXT,
  ordered_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  completed_at    TIMESTAMPTZ,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- LAB ORDER ITEMS
CREATE TABLE IF NOT EXISTS public.lab_order_items (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  lab_order_id  UUID NOT NULL REFERENCES public.lab_orders(id) ON DELETE CASCADE,
  test_id       UUID NOT NULL REFERENCES public.lab_test_catalog(id),
  result        TEXT,
  result_value  NUMERIC,
  is_abnormal   BOOLEAN DEFAULT false,
  remarks       TEXT,
  tested_by     UUID REFERENCES public.profiles(id),
  tested_at     TIMESTAMPTZ,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- RADIOLOGY ORDERS
CREATE TABLE IF NOT EXISTS public.radiology_orders (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id      UUID NOT NULL REFERENCES public.patients(id),
  doctor_id       UUID NOT NULL REFERENCES public.doctors(id),
  modality        TEXT NOT NULL,
  body_part       TEXT,
  clinical_info   TEXT,
  status          public.radiology_status NOT NULL DEFAULT 'requested',
  priority        TEXT DEFAULT 'normal',
  findings        TEXT,
  impression      TEXT,
  report_url      TEXT,
  performed_by    UUID REFERENCES public.profiles(id),
  reported_by     UUID REFERENCES public.profiles(id),
  scheduled_at    TIMESTAMPTZ,
  performed_at    TIMESTAMPTZ,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- VITALS
CREATE TABLE IF NOT EXISTS public.vitals (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id        UUID NOT NULL REFERENCES public.patients(id),
  admission_id      UUID REFERENCES public.admissions(id),
  recorded_by       UUID REFERENCES public.profiles(id),
  temperature       NUMERIC(4,1),
  pulse             INT,
  blood_pressure_sys INT,
  blood_pressure_dia INT,
  respiratory_rate  INT,
  oxygen_saturation NUMERIC(4,1),
  weight            NUMERIC(5,1),
  height            NUMERIC(5,1),
  blood_sugar       NUMERIC(5,1),
  notes             TEXT,
  recorded_at       TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- NURSING NOTES
CREATE TABLE IF NOT EXISTS public.nursing_notes (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id    UUID NOT NULL REFERENCES public.patients(id),
  admission_id  UUID REFERENCES public.admissions(id),
  nurse_id      UUID NOT NULL REFERENCES public.profiles(id),
  note_type     TEXT DEFAULT 'daily',
  content       TEXT NOT NULL,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- MEDICINE ADMINISTRATION
CREATE TABLE IF NOT EXISTS public.medicine_administration (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id      UUID NOT NULL REFERENCES public.patients(id),
  admission_id    UUID REFERENCES public.admissions(id),
  medicine_name   TEXT NOT NULL,
  dosage          TEXT,
  route           TEXT,
  administered_by UUID NOT NULL REFERENCES public.profiles(id),
  administered_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  notes           TEXT,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- EMERGENCY VISITS
CREATE TABLE IF NOT EXISTS public.emergency_visits (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  patient_id      UUID REFERENCES public.patients(id),
  walk_in_name    TEXT,
  walk_in_phone   TEXT,
  walk_in_age     INT,
  walk_in_gender  public.gender,
  triage_level    public.triage_level NOT NULL DEFAULT 'non_urgent',
  chief_complaint TEXT NOT NULL,
  arrival_mode    TEXT DEFAULT 'walk_in',
  assigned_doctor UUID REFERENCES public.doctors(id),
  status          TEXT NOT NULL DEFAULT 'waiting',
  disposition     TEXT,
  admission_id    UUID REFERENCES public.admissions(id),
  notes           TEXT,
  arrived_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  triaged_at      TIMESTAMPTZ,
  seen_at         TIMESTAMPTZ,
  resolved_at     TIMESTAMPTZ,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- INVOICES
CREATE TABLE IF NOT EXISTS public.invoices (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  invoice_number  TEXT UNIQUE,
  patient_id      UUID NOT NULL REFERENCES public.patients(id),
  admission_id    UUID REFERENCES public.admissions(id),
  appointment_id  UUID REFERENCES public.appointments(id),
  subtotal        NUMERIC(12,2) NOT NULL DEFAULT 0,
  discount        NUMERIC(12,2) DEFAULT 0,
  tax_amount      NUMERIC(12,2) DEFAULT 0,
  gst_percent     NUMERIC(4,2) DEFAULT 0,
  total_amount    NUMERIC(12,2) NOT NULL DEFAULT 0,
  paid_amount     NUMERIC(12,2) DEFAULT 0,
  balance_due     NUMERIC(12,2) DEFAULT 0,
  status          public.invoice_status NOT NULL DEFAULT 'draft',
  payment_method  public.payment_method,
  insurance_claim_id TEXT,
  notes           TEXT,
  issued_date     DATE NOT NULL DEFAULT CURRENT_DATE,
  due_date        DATE,
  paid_date       DATE,
  created_by      UUID REFERENCES public.profiles(id),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- INVOICE ITEMS
CREATE TABLE IF NOT EXISTS public.invoice_items (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  invoice_id  UUID NOT NULL REFERENCES public.invoices(id) ON DELETE CASCADE,
  description TEXT NOT NULL,
  category    TEXT,
  quantity    INT NOT NULL DEFAULT 1,
  unit_price  NUMERIC(10,2) NOT NULL,
  total_price NUMERIC(10,2) NOT NULL,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PAYMENTS
CREATE TABLE IF NOT EXISTS public.payments (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  invoice_id     UUID NOT NULL REFERENCES public.invoices(id),
  amount         NUMERIC(12,2) NOT NULL,
  payment_method public.payment_method NOT NULL DEFAULT 'cash',
  reference_number TEXT,
  notes          TEXT,
  received_by    UUID REFERENCES public.profiles(id),
  payment_date   TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- INVENTORY ITEMS
CREATE TABLE IF NOT EXISTS public.inventory_items (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name            TEXT NOT NULL,
  category        public.inventory_category NOT NULL DEFAULT 'other',
  description     TEXT,
  sku             TEXT UNIQUE,
  quantity        INT NOT NULL DEFAULT 0,
  unit            TEXT DEFAULT 'piece',
  unit_cost       NUMERIC(10,2) DEFAULT 0,
  reorder_level   INT DEFAULT 5,
  supplier_name   TEXT,
  supplier_contact TEXT,
  location        TEXT,
  is_active       BOOLEAN NOT NULL DEFAULT true,
  last_restocked  TIMESTAMPTZ,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- INVENTORY TRANSACTIONS
CREATE TABLE IF NOT EXISTS public.inventory_transactions (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  item_id      UUID NOT NULL REFERENCES public.inventory_items(id) ON DELETE CASCADE,
  type         TEXT NOT NULL,
  quantity     INT NOT NULL,
  reference    TEXT,
  notes        TEXT,
  performed_by UUID REFERENCES public.profiles(id),
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- STAFF
CREATE TABLE IF NOT EXISTS public.staff (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         UUID REFERENCES public.profiles(id),
  employee_code   TEXT UNIQUE,
  department_id   UUID REFERENCES public.departments(id),
  designation     TEXT,
  date_of_joining DATE,
  employment_type TEXT DEFAULT 'full_time',
  salary          NUMERIC(12,2) DEFAULT 0,
  bank_account    TEXT,
  ifsc_code       TEXT,
  pan_number      TEXT,
  aadhar_number   TEXT,
  is_active       BOOLEAN NOT NULL DEFAULT true,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ATTENDANCE
CREATE TABLE IF NOT EXISTS public.attendance (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  staff_id    UUID NOT NULL REFERENCES public.staff(id) ON DELETE CASCADE,
  date        DATE NOT NULL DEFAULT CURRENT_DATE,
  check_in    TIMESTAMPTZ,
  check_out   TIMESTAMPTZ,
  status      TEXT NOT NULL DEFAULT 'present',
  shift       public.shift_type DEFAULT 'general',
  notes       TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (staff_id, date)
);

-- SHIFT SCHEDULES
CREATE TABLE IF NOT EXISTS public.shift_schedules (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  staff_id    UUID NOT NULL REFERENCES public.staff(id) ON DELETE CASCADE,
  date        DATE NOT NULL,
  shift       public.shift_type NOT NULL,
  start_time  TIME,
  end_time    TIME,
  notes       TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- PAYSLIPS
CREATE TABLE IF NOT EXISTS public.payslips (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  staff_id        UUID NOT NULL REFERENCES public.staff(id) ON DELETE CASCADE,
  month           INT NOT NULL CHECK (month BETWEEN 1 AND 12),
  year            INT NOT NULL,
  basic_salary    NUMERIC(12,2) NOT NULL DEFAULT 0,
  allowances      NUMERIC(12,2) DEFAULT 0,
  deductions      NUMERIC(12,2) DEFAULT 0,
  net_salary      NUMERIC(12,2) NOT NULL DEFAULT 0,
  payment_date    DATE,
  payment_method  public.payment_method DEFAULT 'net_banking',
  status          TEXT NOT NULL DEFAULT 'pending',
  generated_by    UUID REFERENCES public.profiles(id),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (staff_id, month, year)
);

-- ACCOUNT TRANSACTIONS
CREATE TABLE IF NOT EXISTS public.account_transactions (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type            public.transaction_type NOT NULL,
  category        TEXT NOT NULL,
  description     TEXT,
  amount          NUMERIC(12,2) NOT NULL,
  reference_id    UUID,
  reference_type  TEXT,
  transaction_date DATE NOT NULL DEFAULT CURRENT_DATE,
  payment_method  public.payment_method,
  recorded_by     UUID REFERENCES public.profiles(id),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- AUDIT LOGS
CREATE TABLE IF NOT EXISTS public.audit_logs (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id       UUID REFERENCES public.profiles(id),
  action        public.audit_action NOT NULL,
  table_name    TEXT,
  record_id     UUID,
  old_data      JSONB,
  new_data      JSONB,
  ip_address    TEXT,
  user_agent    TEXT,
  description   TEXT,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- NOTIFICATIONS
CREATE TABLE IF NOT EXISTS public.notifications (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id     UUID NOT NULL REFERENCES public.profiles(id),
  title       TEXT NOT NULL,
  message     TEXT,
  type        TEXT DEFAULT 'info',
  is_read     BOOLEAN NOT NULL DEFAULT false,
  link        TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- SETTINGS
CREATE TABLE IF NOT EXISTS public.settings (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  key            TEXT NOT NULL UNIQUE,
  value          JSONB NOT NULL DEFAULT '{}',
  description    TEXT,
  updated_by     UUID REFERENCES public.profiles(id),
  created_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);


-- ============================================================
-- 3. FUNCTIONS (With text casting for bulletproof enum validation)
-- ============================================================

CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

CREATE OR REPLACE FUNCTION public.has_role(_user_id UUID, _role public.app_role)
RETURNS BOOLEAN
LANGUAGE SQL
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.user_roles
    WHERE user_id = _user_id AND role::text = _role::text
  )
$$;

CREATE OR REPLACE FUNCTION public.has_role(_user_id UUID, _role text)
RETURNS BOOLEAN
LANGUAGE SQL
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.user_roles
    WHERE user_id = _user_id AND role::text = _role
  )
$$;

CREATE OR REPLACE FUNCTION public.is_admin(_user_id UUID)
RETURNS BOOLEAN
LANGUAGE SQL
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.user_roles
    WHERE user_id = _user_id
      AND role::text IN ('super_admin', 'hospital_admin')
  )
$$;

CREATE OR REPLACE FUNCTION public.generate_patient_code()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = public
AS $$
DECLARE
  next_num INT;
BEGIN
  SELECT COALESCE(MAX(CAST(SUBSTRING(patient_code FROM 4) AS INT)), 10000) + 1
    INTO next_num
    FROM public.patients
    WHERE patient_code ~ '^PT-[0-9]+$';
  NEW.patient_code = 'PT-' || next_num;
  RETURN NEW;
END;
$$;

CREATE OR REPLACE FUNCTION public.generate_invoice_number()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = public
AS $$
DECLARE
  next_num INT;
BEGIN
  SELECT COALESCE(MAX(CAST(SUBSTRING(invoice_number FROM 5) AS INT)), 0) + 1
    INTO next_num
    FROM public.invoices
    WHERE invoice_number ~ '^INV-[0-9]+$';
  NEW.invoice_number = 'INV-' || LPAD(next_num::TEXT, 4, '0');
  RETURN NEW;
END;
$$;


-- ============================================================
-- 4. TRIGGERS, RLS & POLICIES
-- ============================================================

-- PROFILES
DROP TRIGGER IF EXISTS update_profiles_updated_at ON public.profiles;
CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.profiles TO authenticated;
GRANT ALL ON public.profiles TO service_role;
DROP POLICY IF EXISTS "Users can view own profile" ON public.profiles;
CREATE POLICY "Users can view own profile" ON public.profiles FOR SELECT TO authenticated USING (auth.uid() = id OR public.is_admin(auth.uid()));
DROP POLICY IF EXISTS "Users can insert own profile" ON public.profiles;
CREATE POLICY "Users can insert own profile" ON public.profiles FOR INSERT TO authenticated WITH CHECK (auth.uid() = id);
DROP POLICY IF EXISTS "Users can update own profile" ON public.profiles;
CREATE POLICY "Users can update own profile" ON public.profiles FOR UPDATE TO authenticated USING (auth.uid() = id OR public.is_admin(auth.uid())) WITH CHECK (auth.uid() = id OR public.is_admin(auth.uid()));
DROP POLICY IF EXISTS "Admins can delete profiles" ON public.profiles;
CREATE POLICY "Admins can delete profiles" ON public.profiles FOR DELETE TO authenticated USING (public.is_admin(auth.uid()));

-- USER ROLES
ALTER TABLE public.user_roles ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.user_roles TO authenticated;
GRANT ALL ON public.user_roles TO service_role;
DROP POLICY IF EXISTS "Users can view own roles" ON public.user_roles;
CREATE POLICY "Users can view own roles" ON public.user_roles FOR SELECT TO authenticated USING (auth.uid() = user_id OR public.is_admin(auth.uid()));
DROP POLICY IF EXISTS "Admins can assign roles" ON public.user_roles;
CREATE POLICY "Admins can assign roles" ON public.user_roles FOR INSERT TO authenticated WITH CHECK (public.is_admin(auth.uid()));
DROP POLICY IF EXISTS "Admins can update roles" ON public.user_roles;
CREATE POLICY "Admins can update roles" ON public.user_roles FOR UPDATE TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));
DROP POLICY IF EXISTS "Admins can delete roles" ON public.user_roles;
CREATE POLICY "Admins can delete roles" ON public.user_roles FOR DELETE TO authenticated USING (public.is_admin(auth.uid()));

-- DEPARTMENTS
DROP TRIGGER IF EXISTS update_departments_updated_at ON public.departments;
CREATE TRIGGER update_departments_updated_at BEFORE UPDATE ON public.departments FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.departments ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.departments TO authenticated;
GRANT ALL ON public.departments TO service_role;
DROP POLICY IF EXISTS "Authenticated can view departments" ON public.departments;
CREATE POLICY "Authenticated can view departments" ON public.departments FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage departments" ON public.departments;
CREATE POLICY "Admins can manage departments" ON public.departments FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- DOCTORS
DROP TRIGGER IF EXISTS update_doctors_updated_at ON public.doctors;
CREATE TRIGGER update_doctors_updated_at BEFORE UPDATE ON public.doctors FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.doctors ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.doctors TO authenticated;
GRANT ALL ON public.doctors TO service_role;
DROP POLICY IF EXISTS "Authenticated can view doctors" ON public.doctors;
CREATE POLICY "Authenticated can view doctors" ON public.doctors FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage doctors" ON public.doctors;
CREATE POLICY "Admins can manage doctors" ON public.doctors FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- DOCTOR SCHEDULES
ALTER TABLE public.doctor_schedules ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.doctor_schedules TO authenticated;
GRANT ALL ON public.doctor_schedules TO service_role;
DROP POLICY IF EXISTS "Authenticated can view schedules" ON public.doctor_schedules;
CREATE POLICY "Authenticated can view schedules" ON public.doctor_schedules FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins and doctors can manage schedules" ON public.doctor_schedules;
CREATE POLICY "Admins and doctors can manage schedules" ON public.doctor_schedules FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR EXISTS (SELECT 1 FROM public.doctors WHERE doctors.id = doctor_schedules.doctor_id AND doctors.user_id = auth.uid())) WITH CHECK (public.is_admin(auth.uid()) OR EXISTS (SELECT 1 FROM public.doctors WHERE doctors.id = doctor_schedules.doctor_id AND doctors.user_id = auth.uid()));

-- DOCTOR LEAVES
ALTER TABLE public.doctor_leaves ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.doctor_leaves TO authenticated;
GRANT ALL ON public.doctor_leaves TO service_role;
DROP POLICY IF EXISTS "Authenticated can view doctor leaves" ON public.doctor_leaves;
CREATE POLICY "Authenticated can view doctor leaves" ON public.doctor_leaves FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins and doctors can manage leaves" ON public.doctor_leaves;
CREATE POLICY "Admins and doctors can manage leaves" ON public.doctor_leaves FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR EXISTS (SELECT 1 FROM public.doctors WHERE doctors.id = doctor_leaves.doctor_id AND doctors.user_id = auth.uid())) WITH CHECK (public.is_admin(auth.uid()) OR EXISTS (SELECT 1 FROM public.doctors WHERE doctors.id = doctor_leaves.doctor_id AND doctors.user_id = auth.uid()));

-- PATIENTS
DROP TRIGGER IF EXISTS generate_patient_code_trigger ON public.patients;
CREATE TRIGGER generate_patient_code_trigger BEFORE INSERT ON public.patients FOR EACH ROW WHEN (NEW.patient_code IS NULL) EXECUTE FUNCTION public.generate_patient_code();
DROP TRIGGER IF EXISTS update_patients_updated_at ON public.patients;
CREATE TRIGGER update_patients_updated_at BEFORE UPDATE ON public.patients FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.patients ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.patients TO authenticated;
GRANT ALL ON public.patients TO service_role;
DROP POLICY IF EXISTS "Authenticated can view patients" ON public.patients;
CREATE POLICY "Authenticated can view patients" ON public.patients FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Staff can manage patients" ON public.patients;
CREATE POLICY "Staff can manage patients" ON public.patients FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'receptionist') OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'receptionist') OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse'));

-- MEDICAL HISTORY
ALTER TABLE public.medical_history ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.medical_history TO authenticated;
GRANT ALL ON public.medical_history TO service_role;
DROP POLICY IF EXISTS "Authenticated can view medical history" ON public.medical_history;
CREATE POLICY "Authenticated can view medical history" ON public.medical_history FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Doctors can manage medical history" ON public.medical_history;
CREATE POLICY "Doctors can manage medical history" ON public.medical_history FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor'));

-- PATIENT DOCUMENTS
ALTER TABLE public.patient_documents ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.patient_documents TO authenticated;
GRANT ALL ON public.patient_documents TO service_role;
DROP POLICY IF EXISTS "Authenticated can view patient documents" ON public.patient_documents;
CREATE POLICY "Authenticated can view patient documents" ON public.patient_documents FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Staff can manage patient documents" ON public.patient_documents;
CREATE POLICY "Staff can manage patient documents" ON public.patient_documents FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'receptionist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'receptionist'));

-- APPOINTMENTS
DROP TRIGGER IF EXISTS update_appointments_updated_at ON public.appointments;
CREATE TRIGGER update_appointments_updated_at BEFORE UPDATE ON public.appointments FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.appointments ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.appointments TO authenticated;
GRANT ALL ON public.appointments TO service_role;
DROP POLICY IF EXISTS "Authenticated can view appointments" ON public.appointments;
CREATE POLICY "Authenticated can view appointments" ON public.appointments FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Staff can manage appointments" ON public.appointments;
CREATE POLICY "Staff can manage appointments" ON public.appointments FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'receptionist') OR public.has_role(auth.uid(), 'doctor')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'receptionist') OR public.has_role(auth.uid(), 'doctor'));

-- PRESCRIPTIONS
ALTER TABLE public.prescriptions ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.prescriptions TO authenticated;
GRANT ALL ON public.prescriptions TO service_role;
DROP POLICY IF EXISTS "Authenticated can view prescriptions" ON public.prescriptions;
CREATE POLICY "Authenticated can view prescriptions" ON public.prescriptions FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Doctors can manage prescriptions" ON public.prescriptions;
CREATE POLICY "Doctors can manage prescriptions" ON public.prescriptions FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor'));

-- PRESCRIPTION ITEMS
ALTER TABLE public.prescription_items ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.prescription_items TO authenticated;
GRANT ALL ON public.prescription_items TO service_role;
DROP POLICY IF EXISTS "Authenticated can view prescription items" ON public.prescription_items;
CREATE POLICY "Authenticated can view prescription items" ON public.prescription_items FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Doctors can manage prescription items" ON public.prescription_items;
CREATE POLICY "Doctors can manage prescription items" ON public.prescription_items FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor'));

-- WARDS
DROP TRIGGER IF EXISTS update_wards_updated_at ON public.wards;
CREATE TRIGGER update_wards_updated_at BEFORE UPDATE ON public.wards FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.wards ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.wards TO authenticated;
GRANT ALL ON public.wards TO service_role;
DROP POLICY IF EXISTS "Authenticated can view wards" ON public.wards;
CREATE POLICY "Authenticated can view wards" ON public.wards FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage wards" ON public.wards;
CREATE POLICY "Admins can manage wards" ON public.wards FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- BEDS
DROP TRIGGER IF EXISTS update_beds_updated_at ON public.beds;
CREATE TRIGGER update_beds_updated_at BEFORE UPDATE ON public.beds FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.beds ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.beds TO authenticated;
GRANT ALL ON public.beds TO service_role;
DROP POLICY IF EXISTS "Authenticated can view beds" ON public.beds;
CREATE POLICY "Authenticated can view beds" ON public.beds FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins and nurses can manage beds" ON public.beds;
CREATE POLICY "Admins and nurses can manage beds" ON public.beds FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse'));

-- ADMISSIONS
DROP TRIGGER IF EXISTS update_admissions_updated_at ON public.admissions;
CREATE TRIGGER update_admissions_updated_at BEFORE UPDATE ON public.admissions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.admissions ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.admissions TO authenticated;
GRANT ALL ON public.admissions TO service_role;
DROP POLICY IF EXISTS "Authenticated can view admissions" ON public.admissions;
CREATE POLICY "Authenticated can view admissions" ON public.admissions FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Staff can manage admissions" ON public.admissions;
CREATE POLICY "Staff can manage admissions" ON public.admissions FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'receptionist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'receptionist'));

-- BED TRANSFERS
ALTER TABLE public.bed_transfers ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.bed_transfers TO authenticated;
GRANT ALL ON public.bed_transfers TO service_role;
DROP POLICY IF EXISTS "Authenticated can view bed transfers" ON public.bed_transfers;
CREATE POLICY "Authenticated can view bed transfers" ON public.bed_transfers FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Staff can manage bed transfers" ON public.bed_transfers;
CREATE POLICY "Staff can manage bed transfers" ON public.bed_transfers FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse'));

-- MEDICINES
DROP TRIGGER IF EXISTS update_medicines_updated_at ON public.medicines;
CREATE TRIGGER update_medicines_updated_at BEFORE UPDATE ON public.medicines FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.medicines ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.medicines TO authenticated;
GRANT ALL ON public.medicines TO service_role;
DROP POLICY IF EXISTS "Authenticated can view medicines" ON public.medicines;
CREATE POLICY "Authenticated can view medicines" ON public.medicines FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Pharmacists and admins can manage medicines" ON public.medicines;
CREATE POLICY "Pharmacists and admins can manage medicines" ON public.medicines FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'pharmacist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'pharmacist'));

-- PHARMACY SALES
ALTER TABLE public.pharmacy_sales ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.pharmacy_sales TO authenticated;
GRANT ALL ON public.pharmacy_sales TO service_role;
DROP POLICY IF EXISTS "Authenticated can view pharmacy sales" ON public.pharmacy_sales;
CREATE POLICY "Authenticated can view pharmacy sales" ON public.pharmacy_sales FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Pharmacists can manage pharmacy sales" ON public.pharmacy_sales;
CREATE POLICY "Pharmacists can manage pharmacy sales" ON public.pharmacy_sales FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'pharmacist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'pharmacist'));

-- PHARMACY SALE ITEMS
ALTER TABLE public.pharmacy_sale_items ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.pharmacy_sale_items TO authenticated;
GRANT ALL ON public.pharmacy_sale_items TO service_role;
DROP POLICY IF EXISTS "Authenticated can view pharmacy sale items" ON public.pharmacy_sale_items;
CREATE POLICY "Authenticated can view pharmacy sale items" ON public.pharmacy_sale_items FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Pharmacists can manage sale items" ON public.pharmacy_sale_items;
CREATE POLICY "Pharmacists can manage sale items" ON public.pharmacy_sale_items FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'pharmacist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'pharmacist'));

-- LAB TEST CATALOG
ALTER TABLE public.lab_test_catalog ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.lab_test_catalog TO authenticated;
GRANT ALL ON public.lab_test_catalog TO service_role;
DROP POLICY IF EXISTS "Authenticated can view lab test catalog" ON public.lab_test_catalog;
CREATE POLICY "Authenticated can view lab test catalog" ON public.lab_test_catalog FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Lab techs and admins can manage catalog" ON public.lab_test_catalog;
CREATE POLICY "Lab techs and admins can manage catalog" ON public.lab_test_catalog FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'lab_technician')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'lab_technician'));

-- LAB ORDERS
DROP TRIGGER IF EXISTS update_lab_orders_updated_at ON public.lab_orders;
CREATE TRIGGER update_lab_orders_updated_at BEFORE UPDATE ON public.lab_orders FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.lab_orders ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.lab_orders TO authenticated;
GRANT ALL ON public.lab_orders TO service_role;
DROP POLICY IF EXISTS "Authenticated can view lab orders" ON public.lab_orders;
CREATE POLICY "Authenticated can view lab orders" ON public.lab_orders FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Doctors and lab techs can manage lab orders" ON public.lab_orders;
CREATE POLICY "Doctors and lab techs can manage lab orders" ON public.lab_orders FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'lab_technician')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'lab_technician'));

-- LAB ORDER ITEMS
ALTER TABLE public.lab_order_items ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.lab_order_items TO authenticated;
GRANT ALL ON public.lab_order_items TO service_role;
DROP POLICY IF EXISTS "Authenticated can view lab order items" ON public.lab_order_items;
CREATE POLICY "Authenticated can view lab order items" ON public.lab_order_items FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Lab techs can manage lab order items" ON public.lab_order_items;
CREATE POLICY "Lab techs can manage lab order items" ON public.lab_order_items FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'lab_technician')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'lab_technician'));

-- RADIOLOGY ORDERS
DROP TRIGGER IF EXISTS update_radiology_orders_updated_at ON public.radiology_orders;
CREATE TRIGGER update_radiology_orders_updated_at BEFORE UPDATE ON public.radiology_orders FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.radiology_orders ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.radiology_orders TO authenticated;
GRANT ALL ON public.radiology_orders TO service_role;
DROP POLICY IF EXISTS "Authenticated can view radiology orders" ON public.radiology_orders;
CREATE POLICY "Authenticated can view radiology orders" ON public.radiology_orders FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Doctors and admins can manage radiology orders" ON public.radiology_orders;
CREATE POLICY "Doctors and admins can manage radiology orders" ON public.radiology_orders FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'lab_technician')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'lab_technician'));

-- VITALS
ALTER TABLE public.vitals ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.vitals TO authenticated;
GRANT ALL ON public.vitals TO service_role;
DROP POLICY IF EXISTS "Authenticated can view vitals" ON public.vitals;
CREATE POLICY "Authenticated can view vitals" ON public.vitals FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Nurses and doctors can manage vitals" ON public.vitals;
CREATE POLICY "Nurses and doctors can manage vitals" ON public.vitals FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'doctor')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'doctor'));

-- NURSING NOTES
ALTER TABLE public.nursing_notes ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.nursing_notes TO authenticated;
GRANT ALL ON public.nursing_notes TO service_role;
DROP POLICY IF EXISTS "Authenticated can view nursing notes" ON public.nursing_notes;
CREATE POLICY "Authenticated can view nursing notes" ON public.nursing_notes FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Nurses can manage nursing notes" ON public.nursing_notes;
CREATE POLICY "Nurses can manage nursing notes" ON public.nursing_notes FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse'));

-- MEDICINE ADMINISTRATION
ALTER TABLE public.medicine_administration ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.medicine_administration TO authenticated;
GRANT ALL ON public.medicine_administration TO service_role;
DROP POLICY IF EXISTS "Authenticated can view medicine administration" ON public.medicine_administration;
CREATE POLICY "Authenticated can view medicine administration" ON public.medicine_administration FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Nurses can manage medicine administration" ON public.medicine_administration;
CREATE POLICY "Nurses can manage medicine administration" ON public.medicine_administration FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'nurse'));

-- EMERGENCY VISITS
DROP TRIGGER IF EXISTS update_emergency_visits_updated_at ON public.emergency_visits;
CREATE TRIGGER update_emergency_visits_updated_at BEFORE UPDATE ON public.emergency_visits FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.emergency_visits ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.emergency_visits TO authenticated;
GRANT ALL ON public.emergency_visits TO service_role;
DROP POLICY IF EXISTS "Authenticated can view emergency visits" ON public.emergency_visits;
CREATE POLICY "Authenticated can view emergency visits" ON public.emergency_visits FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Staff can manage emergency visits" ON public.emergency_visits;
CREATE POLICY "Staff can manage emergency visits" ON public.emergency_visits FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'receptionist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'doctor') OR public.has_role(auth.uid(), 'nurse') OR public.has_role(auth.uid(), 'receptionist'));

-- INVOICES
DROP TRIGGER IF EXISTS generate_invoice_number_trigger ON public.invoices;
CREATE TRIGGER generate_invoice_number_trigger BEFORE INSERT ON public.invoices FOR EACH ROW WHEN (NEW.invoice_number IS NULL) EXECUTE FUNCTION public.generate_invoice_number();
DROP TRIGGER IF EXISTS update_invoices_updated_at ON public.invoices;
CREATE TRIGGER update_invoices_updated_at BEFORE UPDATE ON public.invoices FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.invoices ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.invoices TO authenticated;
GRANT ALL ON public.invoices TO service_role;
DROP POLICY IF EXISTS "Authenticated can view invoices" ON public.invoices;
CREATE POLICY "Authenticated can view invoices" ON public.invoices FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Accountants and admins can manage invoices" ON public.invoices;
CREATE POLICY "Accountants and admins can manage invoices" ON public.invoices FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant') OR public.has_role(auth.uid(), 'receptionist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant') OR public.has_role(auth.uid(), 'receptionist'));

-- INVOICE ITEMS
ALTER TABLE public.invoice_items ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.invoice_items TO authenticated;
GRANT ALL ON public.invoice_items TO service_role;
DROP POLICY IF EXISTS "Authenticated can view invoice items" ON public.invoice_items;
CREATE POLICY "Authenticated can view invoice items" ON public.invoice_items FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Accountants can manage invoice items" ON public.invoice_items;
CREATE POLICY "Accountants can manage invoice items" ON public.invoice_items FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant'));

-- PAYMENTS
ALTER TABLE public.payments ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.payments TO authenticated;
GRANT ALL ON public.payments TO service_role;
DROP POLICY IF EXISTS "Authenticated can view payments" ON public.payments;
CREATE POLICY "Authenticated can view payments" ON public.payments FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Accountants can manage payments" ON public.payments;
CREATE POLICY "Accountants can manage payments" ON public.payments FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant') OR public.has_role(auth.uid(), 'receptionist')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant') OR public.has_role(auth.uid(), 'receptionist'));

-- INVENTORY ITEMS
DROP TRIGGER IF EXISTS update_inventory_items_updated_at ON public.inventory_items;
CREATE TRIGGER update_inventory_items_updated_at BEFORE UPDATE ON public.inventory_items FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.inventory_items ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.inventory_items TO authenticated;
GRANT ALL ON public.inventory_items TO service_role;
DROP POLICY IF EXISTS "Authenticated can view inventory items" ON public.inventory_items;
CREATE POLICY "Authenticated can view inventory items" ON public.inventory_items FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage inventory" ON public.inventory_items;
CREATE POLICY "Admins can manage inventory" ON public.inventory_items FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- INVENTORY TRANSACTIONS
ALTER TABLE public.inventory_transactions ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.inventory_transactions TO authenticated;
GRANT ALL ON public.inventory_transactions TO service_role;
DROP POLICY IF EXISTS "Authenticated can view inventory transactions" ON public.inventory_transactions;
CREATE POLICY "Authenticated can view inventory transactions" ON public.inventory_transactions FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage inventory transactions" ON public.inventory_transactions;
CREATE POLICY "Admins can manage inventory transactions" ON public.inventory_transactions FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- STAFF
DROP TRIGGER IF EXISTS update_staff_updated_at ON public.staff;
CREATE TRIGGER update_staff_updated_at BEFORE UPDATE ON public.staff FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.staff ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.staff TO authenticated;
GRANT ALL ON public.staff TO service_role;
DROP POLICY IF EXISTS "Authenticated can view staff" ON public.staff;
CREATE POLICY "Authenticated can view staff" ON public.staff FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage staff" ON public.staff;
CREATE POLICY "Admins can manage staff" ON public.staff FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- ATTENDANCE
ALTER TABLE public.attendance ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.attendance TO authenticated;
GRANT ALL ON public.attendance TO service_role;
DROP POLICY IF EXISTS "Authenticated can view attendance" ON public.attendance;
CREATE POLICY "Authenticated can view attendance" ON public.attendance FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage attendance" ON public.attendance;
CREATE POLICY "Admins can manage attendance" ON public.attendance FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- SHIFT SCHEDULES
ALTER TABLE public.shift_schedules ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.shift_schedules TO authenticated;
GRANT ALL ON public.shift_schedules TO service_role;
DROP POLICY IF EXISTS "Authenticated can view shift schedules" ON public.shift_schedules;
CREATE POLICY "Authenticated can view shift schedules" ON public.shift_schedules FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage shifts" ON public.shift_schedules;
CREATE POLICY "Admins can manage shifts" ON public.shift_schedules FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));

-- PAYSLIPS
ALTER TABLE public.payslips ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.payslips TO authenticated;
GRANT ALL ON public.payslips TO service_role;
DROP POLICY IF EXISTS "Staff can view own payslips" ON public.payslips;
CREATE POLICY "Staff can view own payslips" ON public.payslips FOR SELECT TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant') OR EXISTS (SELECT 1 FROM public.staff WHERE staff.id = payslips.staff_id AND staff.user_id = auth.uid()));
DROP POLICY IF EXISTS "Admins and accountants can manage payslips" ON public.payslips;
CREATE POLICY "Admins and accountants can manage payslips" ON public.payslips FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant'));

-- ACCOUNT TRANSACTIONS
DROP TRIGGER IF EXISTS update_account_transactions_updated_at ON public.account_transactions;
CREATE TRIGGER update_account_transactions_updated_at BEFORE UPDATE ON public.account_transactions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.account_transactions ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.account_transactions TO authenticated;
GRANT ALL ON public.account_transactions TO service_role;
DROP POLICY IF EXISTS "Admins and accountants can view transactions" ON public.account_transactions;
CREATE POLICY "Admins and accountants can view transactions" ON public.account_transactions FOR SELECT TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant'));
DROP POLICY IF EXISTS "Admins and accountants can manage transactions" ON public.account_transactions;
CREATE POLICY "Admins and accountants can manage transactions" ON public.account_transactions FOR ALL TO authenticated USING (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant')) WITH CHECK (public.is_admin(auth.uid()) OR public.has_role(auth.uid(), 'accountant'));

-- AUDIT LOGS
ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT ON public.audit_logs TO authenticated;
GRANT ALL ON public.audit_logs TO service_role;
DROP POLICY IF EXISTS "Admins can view audit logs" ON public.audit_logs;
CREATE POLICY "Admins can view audit logs" ON public.audit_logs FOR SELECT TO authenticated USING (public.is_admin(auth.uid()));
DROP POLICY IF EXISTS "Authenticated can insert audit logs" ON public.audit_logs;
CREATE POLICY "Authenticated can insert audit logs" ON public.audit_logs FOR INSERT TO authenticated WITH CHECK (true);

-- NOTIFICATIONS
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.notifications TO authenticated;
GRANT ALL ON public.notifications TO service_role;
DROP POLICY IF EXISTS "Users can view own notifications" ON public.notifications;
CREATE POLICY "Users can view own notifications" ON public.notifications FOR SELECT TO authenticated USING (auth.uid() = user_id);
DROP POLICY IF EXISTS "Users can update own notifications" ON public.notifications;
CREATE POLICY "Users can update own notifications" ON public.notifications FOR UPDATE TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS "System can insert notifications" ON public.notifications;
CREATE POLICY "System can insert notifications" ON public.notifications FOR INSERT TO authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "Users can delete own notifications" ON public.notifications;
CREATE POLICY "Users can delete own notifications" ON public.notifications FOR DELETE TO authenticated USING (auth.uid() = user_id);

-- SETTINGS
DROP TRIGGER IF EXISTS update_settings_updated_at ON public.settings;
CREATE TRIGGER update_settings_updated_at BEFORE UPDATE ON public.settings FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
ALTER TABLE public.settings ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.settings TO authenticated;
GRANT ALL ON public.settings TO service_role;
DROP POLICY IF EXISTS "Authenticated can view settings" ON public.settings;
CREATE POLICY "Authenticated can view settings" ON public.settings FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "Admins can manage settings" ON public.settings;
CREATE POLICY "Admins can manage settings" ON public.settings FOR ALL TO authenticated USING (public.is_admin(auth.uid())) WITH CHECK (public.is_admin(auth.uid()));


-- ============================================================
-- 5. INDEXES
-- ============================================================

CREATE INDEX IF NOT EXISTS idx_patients_patient_code ON public.patients(patient_code);
CREATE INDEX IF NOT EXISTS idx_patients_phone ON public.patients(phone);
CREATE INDEX IF NOT EXISTS idx_patients_name ON public.patients(first_name, last_name);

CREATE INDEX IF NOT EXISTS idx_appointments_date ON public.appointments(appointment_date);
CREATE INDEX IF NOT EXISTS idx_appointments_patient ON public.appointments(patient_id);
CREATE INDEX IF NOT EXISTS idx_appointments_doctor ON public.appointments(doctor_id);
CREATE INDEX IF NOT EXISTS idx_appointments_status ON public.appointments(status);

CREATE INDEX IF NOT EXISTS idx_admissions_patient ON public.admissions(patient_id);
CREATE INDEX IF NOT EXISTS idx_admissions_status ON public.admissions(status);

CREATE INDEX IF NOT EXISTS idx_lab_orders_patient ON public.lab_orders(patient_id);
CREATE INDEX IF NOT EXISTS idx_lab_orders_status ON public.lab_orders(status);

CREATE INDEX IF NOT EXISTS idx_invoices_patient ON public.invoices(patient_id);
CREATE INDEX IF NOT EXISTS idx_invoices_status ON public.invoices(status);
CREATE INDEX IF NOT EXISTS idx_invoices_number ON public.invoices(invoice_number);

CREATE INDEX IF NOT EXISTS idx_audit_logs_user ON public.audit_logs(user_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_action ON public.audit_logs(action);
CREATE INDEX IF NOT EXISTS idx_audit_logs_created ON public.audit_logs(created_at DESC);

CREATE INDEX IF NOT EXISTS idx_medicines_name ON public.medicines(name);
CREATE INDEX IF NOT EXISTS idx_medicines_stock ON public.medicines(stock_quantity);

CREATE INDEX IF NOT EXISTS idx_staff_employee_code ON public.staff(employee_code);
CREATE INDEX IF NOT EXISTS idx_staff_department ON public.staff(department_id);

CREATE INDEX IF NOT EXISTS idx_notifications_user ON public.notifications(user_id, is_read);

CREATE INDEX IF NOT EXISTS idx_emergency_triage ON public.emergency_visits(triage_level);
CREATE INDEX IF NOT EXISTS idx_emergency_status ON public.emergency_visits(status);

-- ============================================================
-- DONE! Complete schema with enum value synchronization.
-- ============================================================
