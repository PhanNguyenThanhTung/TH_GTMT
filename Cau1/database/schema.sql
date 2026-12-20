-- Apply manually in the project's Supabase SQL editor.
-- If you previously created an older schema with dht_* or rfid_* columns, run:
--   DROP TABLE IF EXISTS public.samples;
-- before executing this script.
CREATE TABLE IF NOT EXISTS public.samples (
    owner_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    device_id text NOT NULL CHECK (device_id ~ '^[0-9a-f]{16}$'),
    session text NOT NULL CHECK (session ~ '^(0|[1-9][0-9]{0,9})$' AND session::numeric <= 4294967295),
    sequence text NOT NULL CHECK (sequence ~ '^(0|[1-9][0-9]{0,9})$' AND sequence::numeric <= 4294967295),
    received_utc timestamptz NOT NULL DEFAULT now(),
    aht_temp smallint NOT NULL,
    aht_rh integer NOT NULL CHECK (aht_rh BETWEEN 0 AND 65535),
    bme_temp smallint NOT NULL,
    bme_press_pa bigint NOT NULL CHECK (bme_press_pa BETWEEN 0 AND 4294967295),
    bme_rh integer NOT NULL CHECK (bme_rh BETWEEN 0 AND 65535),
    aht_status smallint NOT NULL CHECK (aht_status BETWEEN 0 AND 255),
    bme_status smallint NOT NULL CHECK (bme_status BETWEEN 0 AND 255),
    bme_chip_id smallint NOT NULL CHECK (bme_chip_id BETWEEN 0 AND 255),
    flags smallint NOT NULL CHECK (flags BETWEEN 0 AND 255),
    uptime_ms bigint NOT NULL CHECK (uptime_ms BETWEEN 0 AND 4294967295),
    CONSTRAINT samples_owner_device_session_sequence_key
        UNIQUE (owner_id, device_id, session, sequence)
);
CREATE INDEX IF NOT EXISTS samples_owner_received_utc
    ON public.samples (owner_id, received_utc);
ALTER TABLE public.samples ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.samples FORCE ROW LEVEL SECURITY;
REVOKE ALL ON public.samples FROM PUBLIC, anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT SELECT, INSERT, UPDATE ON public.samples TO authenticated;
DROP POLICY IF EXISTS samples_select_own ON public.samples;
CREATE POLICY samples_select_own ON public.samples FOR SELECT TO authenticated
    USING ((SELECT auth.uid()) = owner_id);
DROP POLICY IF EXISTS samples_insert_own ON public.samples;
CREATE POLICY samples_insert_own ON public.samples FOR INSERT TO authenticated
    WITH CHECK ((SELECT auth.uid()) = owner_id);
DROP POLICY IF EXISTS samples_update_own ON public.samples;
CREATE POLICY samples_update_own ON public.samples FOR UPDATE TO authenticated
    USING ((SELECT auth.uid()) = owner_id)
    WITH CHECK ((SELECT auth.uid()) = owner_id);

-- Enforce server real-time clock on every new insert
ALTER TABLE public.samples
    ALTER COLUMN received_utc SET DEFAULT now();

CREATE OR REPLACE FUNCTION public.set_realtime_utc()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
    NEW.received_utc := now();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_samples_realtime_utc ON public.samples;
CREATE TRIGGER trg_samples_realtime_utc
BEFORE INSERT ON public.samples
FOR EACH ROW
EXECUTE FUNCTION public.set_realtime_utc();

-- Vietnam local time (+07:00) and human-readable units view (inherits RLS)
CREATE OR REPLACE VIEW public.samples_vn
WITH (security_invoker = true) AS
SELECT
    received_utc AT TIME ZONE 'Asia/Ho_Chi_Minh' AS thoi_gian_vn,
    device_id,
    session,
    sequence,
    round(aht_temp / 100.0, 2)     AS aht_temp_c,
    round(aht_rh / 100.0, 2)       AS aht_rh_pct,
    round(bme_temp / 100.0, 2)     AS bme_temp_c,
    round(bme_press_pa / 100.0, 2) AS bme_press_hpa,
    round(bme_rh / 100.0, 2)       AS bme_rh_pct,
    aht_status,
    bme_status,
    bme_chip_id,
    flags,
    uptime_ms
FROM public.samples
ORDER BY received_utc DESC;

REVOKE ALL ON public.samples_vn FROM PUBLIC, anon;
GRANT SELECT ON public.samples_vn TO authenticated;
