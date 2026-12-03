# Codio Work Ready Labs: example labs

Three complete Work Ready Labs ready to import into a Codio course, plus the badge set they
use. They show the lab tools working together: Mail, Browser, Notes, Sheet, Assistant and
Workbench, with rubric grading, badges and event traces.

| Lab folder | Title | Apps | Badge |
|---|---|---|---|
| `lumio-positioning-lab` | The Lumio Positioning Brief | Mail, Browser, Notes, Workbench | `brand-positioning` |
| `aura-positioning-lab` | Fix Aura's positioning | Mail, Browser, Notes, Assistant, Workbench | none |
| `meridian-ratio-analysis` | The Outdoor & Apparel Screen | Mail, Browser, Notes, Sheet, Workbench, Assistant | none |

`badges/brand-strategy.json` holds the badge group *WorkReady Certified: AI Augmented Brand
Strategy* (`brand-strategy`) with three badges: `brand-positioning` (earned in the Lumio
lab), `brand-messaging` and `brand-launch`. No lab here awards the last two.

## Use them in a course

1. Course → **Admin → Badges → Import** → `badges/brand-strategy.json` (dry run, then import).
   Import the badges first: publishing a lab fails if it names a badge the course does not have.
2. Labs with the **Assistant** (aura, meridian) need an LLM provider enabled in the course
   **LLMs** tab, otherwise the Assistant window says that no LLM providers are specified.
3. Create one assignment per lab. Each lab folder is the root of one assignment project: its
   `.guides/labs/<lab>/` must end up at the project root. Import from Source **Git** does not
   fit this repo, since it would put all three folders into one assignment. Pick one of:

   **a) Clone one lab into an empty assignment.** Course → **Edit Assignments** →
   **Add Assignment** → new empty assignment, open its terminal and copy the lab folder's
   contents (not the folder itself, and not the repo's `.git`) into the project root:

   ```bash
   git clone --depth 1 https://github.com/iyashtykov/wrl-labs-examples /tmp/wrl
   cp -a /tmp/wrl/lumio-positioning-lab/. ~/workspace/   # or aura-positioning-lab, meridian-ratio-analysis
   rm -rf /tmp/wrl
   ```

   **b) Import a zip.** Build the zips: `./make-zips.sh` → `dist/<lab>.zip` (it also checks
   that every badge a lab names is in `badges/*.json`). Course → **Edit Assignments** →
   **Add Assignment** → **Import** → Source **Zip File** → one zip per lab; keep the name that
   is filled in from the zip name. To zip one lab by hand, zip the folder's contents so that
   `.guides/` is at the zip root: `cd lumio-positioning-lab && zip -qr ../lumio.zip .`
4. Optional author check in the assignment's terminal:
   `codio-tools lab compile $(ls .guides/labs)` → `ok: true`. It also runs the traces in
   `traces/`.
5. **Publish** each assignment. Students start a lab from the course page.

## Layout of a lab

```
<lab>/.guides/labs/<lab>/
  scenario.yaml   apps, steps, tasks, effects, rubric, badges, traces
  sites/          pages for the lab's Browser
  templates/      Workbench forms
  text/           mail, messages and other texts
  traces/         event traces that `lab compile` replays (happy path, traps, early submit)
```

## Source

The labs are copies of the fixtures in Codio's holodeck repository (develop branch,
December 2026). The badge file is the fixture badge set from the same repository.

For a smaller example that uses the WebApp tool, see
[iyashtykov/wrl-lab-webapp](https://github.com/iyashtykov/wrl-lab-webapp).
