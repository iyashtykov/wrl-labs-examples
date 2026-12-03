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
3. Build the zips: `./make-zips.sh` → `dist/<lab>.zip`. It also checks that every badge a lab
   names is in `badges/*.json`.
4. Course → **Edit Assignments** → **Add Assignment** → **Import** → Source **Zip File** →
   one zip per lab. Keep the name that is filled in from the zip name.
5. Optional author check in the assignment's terminal:
   `codio-tools lab compile $(ls .guides/labs)` → `ok: true`. It also runs the traces in
   `traces/`.
6. **Publish** each assignment. Students start a lab from the course page.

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
