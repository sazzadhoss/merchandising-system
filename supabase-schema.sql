-- Merchandising System schema (Supabase PostgreSQL)
create table users(id uuid primary key, name text, email text unique, role text);
create table buys(id bigint generated always as identity primary key, season text, buyer text, total_qty int, status text);
create table styles(id bigint generated always as identity primary key, buy_id bigint references buys, style_code text, qty int, fob numeric, crd date, region text, owner text);
create table purchase_orders(id bigint generated always as identity primary key, style_id bigint references styles, po_number text, qty int, fob numeric, crd date, status text);
create table suppliers(id bigint generated always as identity primary key, name text, contact text, category text);
create table bookings(id bigint generated always as identity primary key, style_id bigint, supplier_id bigint, item_code text, qty numeric, unit text, status text, owner text);
create table proforma_invoices(id bigint generated always as identity primary key, booking_id bigint, pi_number text, qty numeric, value numeric, delivery_date date, etd date, signback_status text);
create table payments(id bigint generated always as identity primary key, pi_id bigint, payment_type text, amount numeric, pay_date date, status text);
create table audit_log(id bigint generated always as identity primary key, user_name text, table_name text, record_id text, action text, created_at timestamptz default now());
-- Enable RLS on all tables before launch; authenticated team only.
alter table buys enable row level security; alter table styles enable row level security;
alter table bookings enable row level security; alter table proforma_invoices enable row level security;
alter table payments enable row level security;
