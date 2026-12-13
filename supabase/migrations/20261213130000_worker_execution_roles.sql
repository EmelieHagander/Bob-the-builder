-- The metrics writer (execution-metrics.ts) attributes worker model calls to
-- structure-worker, materials-worker, drawing-worker and store-worker; the
-- check refused them, so those events were lost (seen in live logs 2026-12-13).
begin;
set local lock_timeout = '5s';
set local statement_timeout = '60s';

alter table bob.execution_events drop constraint execution_events_role_check;
alter table bob.execution_events add constraint execution_events_role_check
  check (role in ('bob','tool','ask-bob','structure-worker','materials-worker',
    'drawing-worker','store-worker','cad-research','cad-designer','cad-reviewer',
    'context-summary','plan-compiler','plan-reviewer','bob-tool-discovery',
    'bob-work-intent','bob-delivery-language','other'));

commit;
