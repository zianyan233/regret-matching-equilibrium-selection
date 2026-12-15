# Locked problem • Lane 16 • 15 December 2026

Qi Ju, Thomas Tellier, Meng Sun, Zhemei Fang and Yunfeng Luo,
[*Preference-CFR: Beyond Nash Equilibrium for Better Game Strategies*](https://proceedings.mlr.press/v267/ju25b.html),
42nd International Conference on Machine Learning (ICML 2025), PMLR 267,
28463–28480, entry `pmlr-v267-ju25b`. The [ICML program](https://icml.cc/virtual/2025/poster/44734)
also records acceptance. The PMLR citation lists no DOI. The preprint
is [arXiv:2411.01217](https://arxiv.org/abs/2411.01217),
[DOI 10.48550/arXiv.2411.01217](https://doi.org/10.48550/arXiv.2411.01217).

## Conjecture 3.1

Section 3.2, “Controlling the Convergence of RM Iteration”, [proceedings PDF, p. 4](https://raw.githubusercontent.com/mlresearch/v267/main/assets/ju25b/ju25b.pdf#page=4)
(volume page 28466). The hypothesis and conclusion also agree with the
[authors' version, p. 4](https://arxiv.org/pdf/2411.01217#page=4).
Verbatim, with the formulas typeset in Markdown,

> In a two-player zero-sum game, if the set of Nash equilibrium $\Sigma_{\mathrm{NE}}$ forms a convex polyhedron, then for any initial strategy $\sigma_{t=0}$, the RM iteration converges to a unique fixed point $\sigma_{\mathrm{RM}}\in\Sigma_{\mathrm{NE}}$.

The [published PDF](https://raw.githubusercontent.com/mlresearch/v267/main/assets/ju25b/ju25b.pdf)
controls. Its SHA-256 is `b19907887afc4cac8ec3e4385c1d43c6ce95458cca17304b9e8cf19e8d377eea`.
Use normal-form regret matching (RM) in §2.2, equations (4)–(5).
The paragraph following the conjecture and §5.1 on p. 6 both
specify that the limit is to be independent of initialization.
The question covers the average strategy discussed after equation (5).
Check current play as well. The strategy supplied at time zero is the
first profile played, indexed 1 in the sum in (4).

## Prior work and exclusions

- Searched on 2026-12-15 using the title and author names, “Preference-CFR”
  with “Conjecture 3.1”, “counterexample”, “unique fixed point” and “regret
  matching” with “initialization”, “different equilibria” and “equilibrium
  selection”. Checked the official proceedings, the arXiv version, web results
  including GitHub and Zenodo, and title/citation records in
  [OpenAlex](https://openalex.org/W4404351335) and
  [Semantic Scholar](https://www.semanticscholar.org/paper/548481122339a162bf1bba36f878536380003061).
  No earlier proof or counterexample was located. This is a search result
  bounded by the date and indexing coverage. The live OpenReview page
  required browser verification. I checked all four original review records
  in the [PRISM data archive](https://huggingface.co/datasets/thanhkt/prism-data/blob/24418063b8d614a47e0713fffd4edafc2238adad/ICML_2025.zip)
  at `ICML_2025/json/beBNOZP5Tk.json`. The decision is “Accept (poster)”.
  Review `aPA3BCdtWC` asks about automatic convexity of the equilibrium set.
  None of the four supplies a resolution. This archive does not establish
  completeness of subsequent discussion.
- In particular, Luis Leal, [*Which Nash Equilibrium?*](https://arxiv.org/pdf/2606.28308#page=9),
  §§4.8–4.9, uses a fixed uniform start for the seed comparison and varies
  the reference for R-NaD. That experiment leaves the question for ordinary
  RM open. The [authors' code](https://github.com/Zealoter/PrefCFR)
  concerns the modified algorithm in §4.
- Compared the supplied 122-entry `existing_repos.txt` and the visible sibling
  briefs and target files. Lanes 07–10 target graph inversions, metric
  representation, smooth-function learning and q-super Catalan numbers.
  The targets in lanes 13–15 concern discretization of the uniform norm, sumsets and 3-matroid intersection. No match. Lanes 01–06 and 11–12 have no directories in this workspace.
