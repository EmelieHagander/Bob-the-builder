# bob — UI index

> Navigation and frontend ownership contract. This file does not replace product behavior, data contracts or runtime code.

## Read in this order for UI work

1. `CLAUDE.md` — product/session invariants.
2. `.claude/agents/vera.md` — Vera's review contract.
3. The relevant product behavior source (`README.md`, PRD, or current journey contract).
4. For Project/Area lifecycle UI, `Docs/project-phases.md` + `Docs/project-phase-ui.md`.
5. `src/theme.css` — current canonical visual tokens and global responsive rules.
6. `src/components/Layout.tsx` — shell/navigation/Ask bob anatomy.
7. `src/components/ui.tsx`, `src/components/form.tsx`, `src/components/Modal.tsx` — shared UI machinery.
8. The page/component being changed.
9. `.claude/skills/verify/SKILL.md` — runtime verification.

## Current visual language

bob should feel like a warm, practical site office: clear enough to use outdoors, friendly without becoming toy-like, and structured around real work rather than decorative dashboards.

Current implementation anchors:

- The shared forest workbench uses deep green chrome, warm ivory surfaces, amber actions, strong display headings and compact divided lists across all routes. `birch` is the default theme; `forest` and `dusk` are supported alternatives.
- `src/theme.css` owns reusable palette, semantic state colors, radii, shadows, shell dimensions and responsive behavior.
- Baloo 2 is used for display character; Hanken Grotesk/system sans is used for working text.
- Semantic status color remains meaningful: green/leaf = ready/done, honey/amber = pending/in progress, clay/red = blocked/warning.
- Cards and pills are compact, practical information containers; they should not become ornamental chrome.
- Phase UI should use text/icon + mostly neutral/brand treatment so lifecycle phase does not compete with readiness/blocker colors.
- The original `Docs/Mockups and initial plans/bob-the-builder.html` is a historical style/composition anchor, not a pixel or behavior specification.

## Boningshuset navigation workshop (2026-11-30)

**Design notes.** The owner recognises projects by their pictures and usually returns to work already in progress. With several projects open, she also wants to find Bob’s messages and see which ones need her reply. A participant may enter one shared project directly. The proposed overview and project page cover those two entry points. The bottom menu, its labels and whether it changes with context are still open.

The [Swedish story-to-UI guide](ui-user-stories.md) maps these situations to what people see first, what they can do and how the next person sees the result. It also gives mobile test scenarios and a way to compare menu labels.

Review the next mockup against the [five accepted outcomes](user-stories.md#product-mandate--2026-09-24) and the [existing work modes](#core-work-modes). Walk through these examples on a phone:

| Starting situation | What the person should be able to finish |
| --- | --- |
| A first-time builder asks for a bunk bed. | Give Bob the idea and room photos. Follow his proposal through a drawing, material needs, cuts and illustrated work. Record what was actually built. Either the builder or Bob can attach a picture or drawing to the step where it will be used. |
| An owner returns to Boningshuset with several projects running. | Recognise the right project by its picture, see which question needs a decision and pick up the affected step. Open a room from the drawing. Follow the VVS work area across both toilets, or find both VVS and surface finishes in the downstairs toilet. Keep its estimated dimensions visible until someone measures it. |
| A helper opens a build-day invitation and later has to cancel. | Find the time, room, task, teammate and current instructions directly. The organiser can see which skill and shift need cover, adjust the schedule and carry unfinished work to the next day. |
| The food coordinator prepares Saturday lunch. | See who is coming, check dietary needs, update portions and tick off the food shopping. A change in attendance should be traceable from the day plan to the meal. |

Use the [domain dictionary](domain-dictionary.md) to distinguish a physical room from an optional work area. A small project can have steps directly under the project. Buildings and measured room records remain useful across projects. For the next workshop, compare what the owner, helper and food coordinator each need to see first, and which actions should stay in the same place across views.

### Role walkthrough (2026-12-01)

Read the [original personas and their jobs](Mockups%20and%20initial%20plans/BuildCoord_PRD.md#5-user-personas) alongside the [current personas](user-stories.md#personas) and stories BOB-US-040–048. On the same build day, an experienced helper with an assignment needs the drawing, crew and material readiness. A newcomer with no assignment needs a suitable first task and someone to meet. Try both routes from the invitation before choosing the tabs.

**A date gets lost on two routes.** [Event detail](../src/pages/EventDetail.tsx) opens `/today?mine=1` and `/food` without carrying the selected build day. [Today](../src/pages/Today.tsx) prioritises the next event. [Food](../src/pages/Food.tsx) reads meals, people and dietary notes without receiving the selected event. This finding comes from source review.

**Phone walkthrough to try.** Schedule Saturday and Sunday with different helpers. While Saturday is still upcoming, open Sunday, then open “See my tasks” and “Food & allergies”. Each destination should show Sunday’s date and the work or attendees for that day. When a Sunday lunch guest cancels, the food coordinator should see which portions need adjusting, including any affected dietary requirement. Saturday’s plan should still be intact.

## Surface anatomy

### App shell

Owned by `src/components/Layout.tsx`:

- desktop sidebar;
- permanent Home (`/`), separate Account (`/account`) and Project plan (`/project`), and shared Plan / Reference / Together workspace doors;
- active-project entry/account switch; **Close project** on Account clears the active choice without deleting the Project or changing membership, including after reload;
- mobile bottom navigation;
- floating Ask bob control and drawer host on project surfaces; Account routes hide the project composer and remain usable with no active Project;
- signed-in identity/sign-out affordance.

Do not create another shell/navigation system inside feature pages.

Project phases are **state**, not routes: do not add Concept / Design / Planning / Build / Complete as shell navigation.

### Project creation and room notes

`NewProjectForm` is shared by the start screen and Account modal. Creation asks
for a Project name and, optionally, its Building: one the creator can edit, a
new Building by name, or **Choose later**. A failed Building step keeps the
created Project and offers **Try again** or **Open project**. Empty details and
an unscheduled build can be enriched later through the existing Project
detail/schedule editor. Account navigation
hides an already-open Bob composer without discarding its unsent project draft.
The project creation modal renders above the Bob drawer. Creating a Project
opens it. A connected project with no plan, proposal, areas, tasks, saved designs, physical records or photos leads with **What do you want
to build?** (`ProjectStart`): the idea goes into the Bob composer as an unsent
draft, never auto-sent, followed by an optional manual path (photos,
measurements, Areas, build day).

**Start this build** moves a Project into Build. It is a person's explicit
action, never automatic. While the Project is not yet Build or Complete:
with an upcoming build day, Project Home offers a large **Start this build**
card and starting opens Today. Without a build day, a Planning project offers the action under Planning tools (in demo mode, in the header). In Build, Project Home leads with a **Build mode**
card (next build day on one line, **What needs doing** → Today), immediately followed
by the Plan before project notes and planning tools. Drawings remain accessible, and
measurements, materials, target and project focus fold under
**Planning tools**. The desktop sidebar moves Today next to Project. Covered by
`scripts/check-build-start-browser.mjs`.

**Build flow (2026-11-15).** When the newest construction has a generated build
guide, Project Home also offers the large **Start this build** card without a build
day, and starting stays on the project. In Build it then opens on three folded
stages instead of the Build mode card and Plan: **1 Shopping list** (bought rows
on `bob.materials`), **2 Cut list** (one row per part kind with the drawing's P
numbers) and **3 Build guide** (the flip viewer with **Done, next page**). Cut and
page ticks are shared per exact drawing version in `bob.build_checks`. The first
stage not done opens; state is the card colour. The build day shrinks to one link
and the Plan folds under **Plan steps**. Covered by
`scripts/check-build-flow-browser.mjs`.

Building & spaces uses practical labels. Space notes are collapsed under
**Notes**, retained verbatim and expandable; truth labels and proposed/current
separation remain visible. Presentation changes never delete physical records.

In a Project, a Building linked as a whole lists its rooms with an **In this
project** toggle and a **Rooms in this project** summary; rooms come before
household sharing. Only a Building editor is offered **Use in this project**.
**Unlink from this project** confirms that the Project's room marks and Area
rooms in that Building are removed too. The Area page's **Rooms** panel maps an
Area to rooms of Buildings the Project links as a whole. The backend scope
command remains the authority. Covered by `scripts/check-project-rooms-browser.mjs`.

Each room on Building & spaces, and each mapped room in the Area **Rooms**
panel, shows its saved measurements (`RoomMeasurements`): only the snapshots of
the room revision on screen, labels verbatim, value and unit as saved, a truth
label (a missing value reads **Not measured yet**) and the source on tap. More
than three collapse behind **Show all N measurements**. One read covers the
page; a failed read says so once with Retry and is never shown as empty. Labels
are not interpreted: measurements that say what they measure (typed field, see
below) come first, with that shown under the label. Covered by the same browser
script.

Inside a Project, the same rooms show a **room size** line above the list
(`RoomDimensions`, source only 2026-10-26): "3970 × 2700 mm · height 1920 mm"
from `project_room_dimensions` (one read per page), its truth (one chip, or one
per part when they differ), unknown parts named ("Length unknown, width 2700 mm
· height unknown") and a conflict note listing every value. Only the room's own
length, width and ceiling height count; nothing is derived. A failed size read
says so once with Retry and per room ("Room size not loaded."), never as
unknown. Account Buildings (no Project) shows the list only. On **Measurements &
parts** a measurement says what it measures once: **What does it measure?** (with
optional side and "measured from") when adding, when updating an unclassified
one, or with **What it measures** on its card, which adds no version. Afterwards
it is shown, not editable; the hint says to archive and add a new one.
Backend rules: [building model](building-model.md#room-dimensions--owner-decisions-2026-10-26).

### Compact Project home and phone conversation

The connected project opens one approved step at a time. Its heading, owner,
a person’s outstanding requirement or blocker, and a linked drawing or task are
the working view. Previous/Next browse the ordered plan without changing its
focus or recording completion. Goals, editing and project-wide background are
available under Step details and Project information.
The full plan preserves area groups, parallel steps, archived areas and tasks
awaiting organisation. Browsing a step and following its deep link publish
the same step context to Ask Bob. Browsing never changes the stored focus.
A failed drawing read can be retried beside the step while the plan stays usable.
Without a focus, the available steps can be opened from the list.

An exact linked drawing opens the full saved version. For a CAD sheet with
the worker’s labelled geometry, the guide fits that geometry to the phone.
Changed or unavailable sources retain an inline warning. Other saved drawings
use their sheet preview. The large frame precedes the instruction. Thumbnails
switch between the linked photos and exact drawings without leaving the step.
Whole-task photos are labelled separately. Opening a photo shows its zoomable
original. Project-wide media is one tap away under **Images & drawings**.
On phones, Ask Bob sits beside the bottom tabs, clear of the figure.
Returning restores the step. When a step has no linked media its guide stays
text-only.

Task detail opens the first unfinished instruction, or the specific instruction
in its URL. It keeps the full authored instruction, its linked image, required
check and recorded completion together. Paging is read-only and marking a
check is explicit. The shared task tools and recorded task-wide scope remain
reachable under Task details. The focused browser fixture runs with
`FOUNDATION_FOCUS=step-guide`.

Project documents open on demand and distinguish construction sources from
rendered drawings. Source-model links use the saved model revision. Open
drawing requests are grouped by relevance to the step, with completed
requests and run details disclosed separately. In the chat, the presented
view leads; other saved views and revision links remain accessible on demand.
Project notes, measurements, materials and lifecycle tools remain available.

Reference exposes direct, Area-preserving links between Measurements & parts,
Drawings, Material plan and Solutions & target. Area headers also expose Drawings;
the primary Step and Task show their linked drawings beside the work. The
[drawing access contract](artifacts.md#drawing-access-reader-and-return) owns the
reader, version history and return behavior. Count access from an explicit start:
choosing a Project/work context can be useful navigation; once that work is open,
its linked drawing should be one action away. Phase remains orientation, with no
new mandatory phase selection or phase route.

Ask bob gives the conversation the remaining viewport height. Page context,
suggestions and retry explanations scroll with the messages; a retry
keeps one compact action row above the composer. The composer grows within a
viewport-dependent limit and leaves room to read. Opening Bob on a touch device
focuses Close without opening the keyboard. The page behind the drawer cannot
scroll. Auto-follow handles message and composer resizing only while the reader
is at the end; reading older answers keeps their position and offers Latest.
The paperclip attaches project photos with upload status, a preview and retry/remove
actions. User photos and saved illustrations open their originals from the chat.
The [media contract](media-and-steps.md#chat-photos-and-reference-mockups) owns limits,
private persistence and reference-based mockup delivery.

The chat shows results, not sources (owner decision, 2026-11-06). Under an
answer it shows Bob's text, the images and drawings he delivered, a saved image
his reply is about, and links to saved records. Records consulted, page focus,
building references and images Bob only looked at are not rendered; they stay
in the stored answer evidence (`bob.bob_messages.evidence`) for debugging.
Server-written delivery notices show as one line (*Bob dropped the hammer…*);
the [notice contract](ask-bob-conversations.md#delivery-language-and-outcome-measurement--september-25)
owns the marker and wording.

Automatic work status stays above the composer even while reading older messages.
It shows server activity, confirmed saved changes and the last activity time;
connection loss and paused authorization remain explicit. Conversation loading
and cache checking also stay visible there. A stalled initial read offers Retry
conversation after 20 seconds, preserves the draft and ignores late results.

Fresh authorized transcript rows render before delegation notices and job status
finish loading. That preview never enables sending: the complete state read must
succeed first. Server history uses its Auth owner directly; a slow Sidebar crew
read does not delay the conversation. The shell badge and idle drawer share one
visible-tab inbox poller. Active work polls status only, pauses while hidden and
checks again on focus; closed drawers check less frequently.

Active owned background turns expose **Stop** in the existing conversation action
row. It cancels that exact job, preserves confirmed changes and leaves an honest
partial cancellation notice. Expired authorization remains paused work; reconnect
renews the same job with the user's ordinary session, without another send. Lost
send/cancel responses reconcile through the exact-turn status and transcript.

The owning browser flows are `check-project-work-browser.mjs`,
`check-project-browser.mjs`, `check-bob-reset-browser.mjs` and
`check-bob-images-browser.mjs`; fixture screenshots
and release evidence belong to the PR/CI, separately from real phone acceptance.

### Page frame

Current pages generally compose:

`Layout → .page → .page-head → shared cards/sections → domain content`

Use existing classes/primitives before inventing a local dialect.

### Account startup and recovery

`src/data/supabaseClient.ts` owns one persisted account Auth client, shared by
project data, phases and Bob. The volunteer client keeps its separate storage
key and non-persistent credentials; it never takes over the account session.

App startup checks the session before reading the selected Project. Session
errors are failures, not signed-out or empty-account results. The combined
startup read has a 20-second deadline and offers **Try again** and **Reload app**
when it cannot complete. Late results from a timed-out attempt cannot replace
its recovery screen or a newer retry. No session or saved project is cleared by
this recovery path. AI/background jobs do not use this startup deadline.

Same-owner token refresh and focus sign-in revalidate Project access in the
background without remounting the shell or discarding the conversation draft.
Account changes and sign-out still discard account-scoped UI. Concurrent reads
share only in-flight requests; completed Project/Task data is not cached as
authority. Phase fields travel in the original Project/Area selects.

Route modules load on demand. A page-loading boundary keeps the shell and Bob
mounted while navigating. Project Images fetches its list only when expanded;
individual image previews load near the viewport. The private preview memory
cache and original-read rules belong to [the media contract](media-and-steps.md).

The phase browser fixture checks a stalled read, late completion and retry at
320px, plus a persisted session close to expiry and one shared refresh at 390px.
Healthy fresh-session fixtures alone do not prove startup recovery.

### Shared compact density

`src/theme.css` owns the spacing scale and semantic density tokens:
`--panel-padding`, `--row-padding`, `--section-gap`, `--layout-gap`,
`--page-padding-*`, `--control-height`, `--control-padding`, `--field-padding`
and `--text-*`. Themes change colour; density and component meaning stay shared.
Mobile/coarse-pointer controls retain a 44px target and editable text is 16px.
Compact means removing repeated chrome and unnecessary space, not shrinking
instructions, warning text, drawings or interaction targets until unreadable.

`Panel`, `List`, `ListItem`, `SummaryRow` and `ChecklistRow` in
`src/components/ui.tsx` compose the common surfaces. Use one list surface with
row separators for repeated projects, Areas, people, events, meals and physical
records. Existing `.card` / `.foundation-section` and `.fact-list` consumers use
the same density tokens; do not restore independent inline padding/gap values.
`Field`, `SectionTitle`, `Loading`, `EmptyState`, pills and the shared Modal also
follow these owners. Shopping checklists use visible native checkboxes with a
whole-row label, including keyboard operation.

Account lists visible Buildings and expands their linked Projects from the
existing physical-scope projection. Reads do not switch the selected Project.
A Project linked to several Buildings may appear under each; counts of total
Projects remain unique. **Other projects** keeps Projects without a visible
Building link reachable without assuming their physical context is complete.
An unavailable grouping falls back to the project list with a visible error
and retry, rather than presenting a failed lookup as an empty Building.
Project phase, schedule and mixed Area phases remain distinct. Project details
and scheduling are reached through the row's labelled details action.

Long supporting descriptions and material calculations may expand on demand;
saved content, purchase quantities, uncertainty and stale-source warnings stay
available. Phase-specific build metrics remain separate from readiness.

`scripts/check-density-browser.mjs` verifies app-wide demo routes, narrow/desktop
overflow, row density, touch targets, search/edit flows, themes and keyboard
checklists. The connected phase/work/sharing/foundations/building fixtures own
real route/read/write/reload mechanics; browser fixtures are separate from
physical-phone and named-participant acceptance.

### Core work modes

| Surface | Primary user job | Important UI constraint |
|---|---|---|
| Project Plan (`/project`) | understand overall Project phase, mixed Area phases and what deserves attention next | scan quickly; Project focus must not pretend one global planning step applies to every Area |
| Areas / Area detail | understand each workstream's phase and act locally | Area phase + one primary next action first; Build-oriented progress only dominates when useful |
| Task detail (`/tasks/:taskId`) | follow instructions and illustrated steps | keep required checks visible; lightweight Area context only; do not turn into a phase dashboard |
| Project facts (`/facts`) | record lengths, unknowns and existing parts | reached from Project/Area; source labels and version history stay explicit; phase provides context, not truth promotion |
| Solutions (`/solutions`) | compare alternatives and select an exact target version for the relevant scope | Area-scoped decisions must not overwrite another Area's selected target; decision history remains explicit |
| Plans/drawings (`/artifacts`) | inspect/create target-linked build artifacts | selected target + stale lineage must be evaluated at the same Project/Area scope |
| Material plan (`/material-plan`) | understand requirements, stock/reuse and purchase need | Area/task scope stays visible; target/drawing lineage must not bleed across Areas |
| Construction **Saved outputs**; exact need and cut-plan links | reopen the version actually delivered, including after reload | [Source increment](artifacts.md#construction-delivery-discovery), [browser-verified and published](foundation-verification.md#form-saved-delivery-ui-2026-10-27); no fabrication or purchase approval |
| Building context (`/building`, `/account/buildings`) | maintain persistent physical truth | Building state stays separate from Project/Area lifecycle phase |
| People | understand crew skills/needs | skills and safety-relevant dietary info must be easy to scan |
| Events / Event detail | organise a build day | attendance and day plan must be obvious |
| Today | know what to do now | volunteer-facing, minimal, phone-first; no phase rail/setup controls; next build day's planned Tasks first, **Everyone / My tasks** (`?mine=1`) |
| Shopping | buy what the build needs | checkbox interaction and print cleanliness matter |
| Food | feed the crew safely | allergy/dietary information must never be buried |
| Announcements | share changes with the whole crew | pinned/current updates should dominate old noise |
| Ask bob | ask about the current build | honest working/failure states; phase/current view may guide prompts but must not become hidden authority |
| Home (`/`) | choose/manage projects | Project phase and schedule are distinct; mixed Area phase summary may appear on project cards |
| Account (`/account`) | manage household details, shared spaces, installation and session | use real household contact data; no duplicate project overview; usable with no active Project |
| Install Bob (`/#/install`) | put Bob on the phone's home screen | public before project/auth loading; reached from account settings and sign-in; English phone steps |

`Docs/project-phase-ui.md` owns the detailed page-by-page lifecycle composition and implementation impact map.

## Frontend invariants

- **Phone and field use are first-class.** Controls must remain usable one-handed and in outdoor conditions.
- **Today is a fast path, not another dashboard.** Do not bury a volunteer's immediate assignment under project-management detail. Phase-aware redesign should also make Today reachable in one tap on mobile.
- **Reuse before invention.** Shared buttons/cards/pills/form/modal machinery should be extended intentionally rather than cloned per page.
- **Tokens before repeated raw values.** If a visual value becomes reusable, add/use a token in `src/theme.css` rather than scattering copies.
- **State must be honest.** Loading, empty, error, permission-denied, not-configured, unclassified phase and saved states should be visibly distinct where relevant.
- **UI is not authorization.** Disabled/hidden controls are UX; backend/RLS/domain commands own permission truth.
- **AI output must show uncertainty when it matters.** A polished card or drawing must not turn an estimate/assessment into a verified fact.
- **Phase is not readiness.** `Design`, `Planning` or `Build` must not be styled as proof that required evidence/materials/checks are ready.
- **Responsive shell must survive feature work.** In particular, do not introduce fixed elements that collide with mobile nav or the Ask bob affordance.
- **Print surfaces stay print-clean.** Shopping/other printable views should not require background colors or interactive chrome to make sense.
- **Screens speak to people.** No raw database/runtime error text, internal codes, recipe paths or IDs on screen (see below).

### Errors, codes and IDs on screen

`src/lib/userErrors.ts` owns failure copy. The data layer throws `DataError`
(stable `code` + `kind`; raw `detail` kept for logs and tests only) or
`UserError` (a sentence written for people). Screens render
`userErrorMessage(error, fallback)`: authored copy, then a known rule or code,
then the failure's kind (permission, conflict, network…), then the screen's
own "what failed" fallback or **Something went wrong. Try again.** It never
returns raw text. Behaviour that depends on a code uses `hasErrorCode`, not
message matching. English rules the backend still raises as sentences are
matched exactly as codes in that module; backend codes should replace them.
Pure local validators may show their authored sentence via `validatorMessage`.

`src/lib/labels.ts` names codes for people (truth classes, Bob's record types,
material categories, drawing/request statuses, calculation methods and CAD
parameter terms), extending `TRUTH_LABELS` and `DOMAIN_TERMS`. Show a record's
own name; when none is loaded, use a neutral label such as **Saved project
measurement · revision 2**, never an ID. `tests/user-facing-errors.test.ts`
scans `.tsx` files for raw error rendering and the data layer for
`database: ${…}`; `tests/user-errors.test.ts` covers the mapping and labels.

## Stable shared ownership

- Phase-aware Project/Area composition: `Docs/project-phase-ui.md`
- Lifecycle/product meaning: `Docs/project-phases.md`
- Theme/tokens/global layout: `src/theme.css`
- App shell/navigation: `src/components/Layout.tsx`
- Shared UI primitives/hooks: `src/components/ui.tsx`
- Form primitives: `src/components/form.tsx`
- Modal frame: `src/components/Modal.tsx`
- Domain editors: `src/components/editors.tsx`
- Room measurement list and truth labels: `src/components/RoomMeasurements.tsx` + `src/lib/roomMeasurements.ts`
- Room size line: `src/components/RoomDimensions.tsx` + `src/lib/roomDimensions.ts`; property/side labels in `src/lib/labels.ts`
- Failure copy and code labels: `src/lib/userErrors.ts`, `src/lib/labels.ts`
- AI drawer: `src/components/AskBob.tsx`
- Page focus to Bob: `src/lib/bobSurface.ts` + `src/domain/bobScreen.ts`; [context contract](ask-bob-context.md#implemented-scope-and-remaining-target)
- Drawing source map, exact-version status and shared request complements: `src/components/CadSourceMap.tsx`, `DrawingRequests.tsx` + [artifact contract](artifacts.md#parameter-sources-changes-and-request-complements--p3-deployed)
- CAD line view and shell overview: `CadDrawingView.tsx` (per-view pinch/drag zoom via the shared `ZoomableImage.tsx` / `src/lib/useSheetZoom.ts`, also used for opened photos, [plain-language parts](cad-adapter.md#plain-language-drawing-sheets--2026-10-30)), `CadShellView.tsx`, lazy `CadWireframeView.tsx` / `CadWireframeCanvas.tsx` (three.js loads when 3D opens), `src/lib/wireframeObjects.ts`; `--ink` edges and `--clay` dashed bounds for changed pieces. [Mobile CAD contract](cad-adapter.md#mobile-cad-viewer--2026-10-10) owns detail loading, performance and honest overview states.
- Installation behavior, assets and verification: `README.md` → Install Bob on a phone; public guide in `src/pages/Install.tsx`, account entry in `src/components/InstallSettingsCard.tsx`

A page should compose these pieces and own domain-specific layout/meaning; it should not silently fork their generic behavior.

## Vera review order

For any material frontend change, review in this order:

1. **Honesty** — does UI truth match real state/data/permissions?
2. **User goal** — can the intended person complete the job without unnecessary navigation?
3. **Recovery** — what happens on empty, error, slow or denied states?
4. **Interaction drift** — did a new control duplicate an existing action or convention?
5. **Reuse** — are existing shared components/tokens used where they fit?
6. **Visual system** — hierarchy, typography, density, semantic color, spacing.
7. **Responsive/mobile** — phone layout, touch target, fixed-element collisions, overflow.
8. **Accessibility** — labels, keyboard behavior, contrast, focus and non-color state cues where needed.
9. **Verification** — build + browser flow from `.claude/skills/verify/SKILL.md`.

## UI definition of done

A UI change is not done because the screenshot looks good. For the promised user goal, trace:

`reachable UI → correct state/authority → real read/action → visible success/error/unknown → navigation/reload behavior → browser verification`

For phase-aware work, also prove the mixed-phase case:

`Project = Build + Area A = Complete + Area B = Build + Area C = Design`

without target/readiness/history bleeding between Areas.

If the change is docs-only or purely stylistic, state which parts of that chain do not apply rather than pretending they were tested.


### Multi-floor coordinate study — implementation branch after #85

`Plans & drawings` also renders chat-created multi-floor Concept studies, using
`BuildingPlanDrawing` and the same contained vector/zoom styles as storage-box
views. Floor tabs retain one shared datum and scale. A separate height comparison
is explicitly not a building section. Coordinate tables, unknowns, source warnings
and denied source states remain readable on phones. No manual coordinate editor
or new global navigation is introduced. The source/persistence contract belongs
in `Docs/artifacts.md`; production status and screenshot evidence belong to its PR.

### Stair-study viewer (implementation branch)

Saved chat receipts open the exact stair Artifact revision. The owning
Plans & drawings surface shows lower/upper plans and a developed walking section,
with labelled START/EXIT, numeric coordinates, source revision, contained zoom,
SVG and explicit conflict/unknown states. No manual stair drawing form is required.
The full-view preview fits phone width; readable numbers remain below it. Source
revocation hides geometry but retains the artifact and an honest unavailable state.
See the [stair contract](artifacts.md#stair-geometry-study--implementation-branch-2026-09-19).

## Unified work vocabulary (September 2026)

[Domain dictionary](domain-dictionary.md) owns **Project → optional Area → Step → Task**. In connected projects, `ProjectStepWorkspace` renders one Plan from `project_work_read`: root Steps, Areas with Steps, and saved Tasks still awaiting a primary Step. Task ownership controls counts; related-work links are separate. `TaskDetail` returns to its primary Step and calls its internal `task_steps` instructions/checkpoints. Step phase, execution state and Bob focus are distinct. Areas remain a management surface, not a second plan. Mock data retains its legacy Area view.

Browser coverage: `scripts/check-project-work-browser.mjs` and the existing foundations/phase checks. SQL/RLS and migration coverage: `tests/unified-project-work.test.ts`.

Project documents preview recently updated drawings and models on demand. The viewed step links directly to its exact drawing version. The drawing/work persistence contract is owned by [artifacts](artifacts.md#project-home-drawings-and-work-links--september-24-2026).


### Area history and participant drawings — September 24, deployed

[Release evidence](foundation-verification.md#september-24-work-and-drawing-release) records the hosted checks and remaining real-user acceptance.

Areas has explicit **Active Areas / Archived Areas** filters. Archive/restore lives in
Area editing and the archived Area notice; it preserves readable history. The Plan
has a collapsible Archived Areas group and exposes no Add Task action there. Exact
Task links keep their Area names. Archive is independent of phase and cannot finish
work implicitly; backend blockers surface in the same dialog.

The name-only participant Task panel embeds `VolunteerDrawings`, using the canonical
renderers with participant wording and no editor navigation. It keeps saved status,
source warnings and assumptions visible, and clears renders on refresh/failure.
Loading, empty, missing-server and revoked states remain in the participant flow.
[Artifacts](artifacts.md#volunteer-task-drawings--september-24-deployed) owns
render scope; [Data/auth](../db/README.md#area-archive-and-volunteer-drawing-reader--september-24-deployed)
owns permissions and deployment. Phone/desktop browser proof is in the implementing PR.

### Home identity and optional metadata

Home groups visible Projects under saved Buildings. Groups expand/collapse; opening
a Project chooses its existing scope and opens `/project`. A compact resume row
uses the saved active choice. Home never displays the project Bob composer.
`ProjectThumbnail`, `ProjectMetadata` and `ProjectWorkspaceNav` are shared components;
palette, hierarchy, rows, panels and controls remain owned by `src/theme.css`.
Participants and the first saved event with a day/time appear only when present.
Task duration is labelled **task estimate** and only appears when every saved Task
has a recognised positive authored hour value/range. This does not assert that all
Project work has been captured. Missing metadata renders no placeholder.
Overview images have no camera/edit control. Project images offers **Pin as
thumbnail** / **Unpin thumbnail**; private authorised image reads retain their
existing permissions. The default building illustration is decorative identity,
not evidence of the actual building. See `Docs/media-and-steps.md` for persistence.

### Early Solution concept viewer — source only, 2026-10-26

**Specified continuation, 2026-10-27:** [FORM's conversational alignment](bob-delivery-flow.md#form-dialogue)
owns the next 2D/3D interaction: normal feedback in Bob, no dedicated approval
button or "approve to continue" gate. [Technical checks](bob-delivery-flow.md#form-technical-checks)
remain outside the user's design confirmation. This is not implemented by the
viewer described below.

`SolutionConcept` renders the exact model of the opened/selected Solution version
inside its existing Design & choices panel. It reuses drawing viewport/zoom,
buttons, tables and semantic warnings. Plan and named principle sections share
one model; the coordinate plane and cut position are visible. Missing dimensions
omit affected shapes and explain why; conflicts/unsupported requirements remain
visible. The model is explicitly conceptual. Editing continues through Bob's
existing bound Solution tool and reload through `database.ts`. No new route,
manual CAD editor or build-ready action. `solution-concept-browser.mjs` is included
in the existing foundations flow; local browser execution remains unverified
because the implementation environment has no installed Chrome/Chromium.
