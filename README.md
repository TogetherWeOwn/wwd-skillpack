# WW*D advisory skillpack

Ask [wwd](skills/wwd/SKILL.md) to choose an advisor or call one directly.

| Decision | Advisor |
| --- | --- |
| Should we keep this process or automate it? | [wwed](skills/wwed/SKILL.md) |
| How do we build this, and how do we know it works? | [wwpd](skills/wwpd/SKILL.md) |
| Can we trust this result? | [wwdd](skills/wwdd/SKILL.md) |

Use wwed first when scope is open. Then use wwpd or wwdd for the remaining work. If both apply, resolve the question the other depends on first. The separate upstream skills analytics-verify and team are outside this pack.

## Install

Copy the four directories under `skills/` into your agent's skills directory. Keep the references beside each skill. Back up any existing skill with the same name first.

For example, ask `/wwd Should we automate this weekly report if sales and finance disagree on revenue?` Expect wwed to check whether the report earns its upkeep. If it does, wwdd reconciles revenue before wwpd builds the automation.

## Source

[GitHub Actions](https://github.com/TogetherWeOwn/wwd-skillpack/actions/workflows/sync.yml) checks bootstrap main at 17 minutes past each hour. It updates the three advisors, the wwpd notices, and the wwd guide together. Installed copies stay unchanged. Run the workflow manually to check now. Disable it in Actions to pause updates.

The three advisors and all their references are unchanged copies of `plugins/<name>/skills/<name>/` in [Dave Kim's bootstrap at 471b10b](https://github.com/davekim917/bootstrap/tree/471b10b5919c4af0691797d67b0cdd7ee5cca8c4/plugins). The wwd body reproduces the [family guide](https://github.com/davekim917/bootstrap/blob/471b10b5919c4af0691797d67b0cdd7ee5cca8c4/README.md#wwd-advisory-family) verbatim except for the clause about analytics-verify, which this pack omits.

See the [MIT license](LICENSE), [upstream notice](NOTICE.md), and [pstack license](LICENSE-PSTACK).
