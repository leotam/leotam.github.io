---
layout: post
title: "SOTA LLMs Are Surprisingly Bad At Chess Puzzles"
subtitle: "October 2025 and they still lag humans – an investigation into intuition"
date: 2025-10-16 18:39:56 +0000
permalink: /p/sota-llms-are-surprisingly-bad-at/
description: "October 2025 and they still lag humans – an investigation into intuition"
image: "/assets/substack/images/fccc321b-c6f4-45b7-a41e-51c45e21-71affb43a9cc.png"
series: ai-investing
categories: [ai-investing]
original_url: "https://amicusai.substack.com/p/sota-llms-are-surprisingly-bad-at"
---

<figure class="post-figure">
  <img src="/assets/substack/images/2eb2b0a5-920c-49e0-952f-07331c88-b3a34bfdd2ef.png" alt="" loading="lazy" decoding="async">
  <figcaption>Three pieces White to play and mate Black in 5 moves, easy right?</figcaption>
</figure>

<p>Here’s a dead simple three piece chess puzzle. Why can’t GPT-5 Thinking, OpenAI’s cutting-edge paid model solve it? </p>

<p>OpenAI has clearly put some effort into this. Even with thinking times of over ten minutes and a python chess engine to calculate, GPT-5 fails.</p>

<p>GPT gave numerous wrong answers. Even when corrected, it tries a working answer of 7 moves not the required 5 moves. </p>

<figure class="post-figure">
  <img src="/assets/substack/images/388323f9-c985-4dba-8f69-421a5813-c0dcae3e2771.png" alt="" loading="lazy" decoding="async">
  <figcaption>https://chatgpt.com/share/68eac6b6-2c94-800c-bfa1-369d54a7e8b2</figcaption>
</figure>

<p>I decided to help an AI out. It was able to determine the correct first move. And that’s the hard part (though no it didn’t go on to solve it).</p>

<p>The right first move is QH6. Why is it counterintuitive?</p>

<p>Checkmating with two pieces means squeezing the King into a limited space.</p>

<p>The open board is deceptive for a roving queen. Intuition combined with the paradox of choice forms a nasty combination.</p>

<p>A typical squeeze in the style of a rook mate is QF8. This fails the puzzle.</p>

<p>Instead, the right QH6 allows the black king to escape to open space (F5). </p>

<p>In the language of optimization, QH6 fails with the local maximum in search of the global maximum.</p>

<p>In plain English, it’s one step backward to go two steps forward.</p>

<p>This identifies an LLM failure mode. Intuition fails against non-standard optimization. </p>

<p>We identified this previously in our book on AI https://www.amazon.com/Truth-Engine-Applying-AI-Investing/dp/B0CMPQR2FH/ Chapter 3.8.</p>

<p>The Bayesian optimization (in-context learning) of LLMs fails.</p>

<p>That’s why humans have been right to study chess for millennia – it’s not just nerd indulgence.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/5952e932-8e76-4c2e-8a6e-21144a60-5303fc8b51ed.png" alt="" loading="lazy" decoding="async">
  <figcaption>https://www.kaggle.com/benchmarks/kaggle/chess-text/leaderboard</figcaption>
</figure>

<p>And chess continue to be a proving ground for AGI – perhaps as much as the ARC AGI 2 competition, which we touch upon here: </p>

<a class="related-embed-card" href="/p/speculation-and-sota/">
  <span class="related-embed-label">Related Post</span>
  <span class="related-embed-title">Speculation and SOTA</span>
  <span class="related-embed-desc">Your neighbor makes a BILLION dollars. What would you do?</span>
</a>

<p><em>NB: LLMs are somewhat better at vanilla chess playing. It’s possible to play chess well without calculation. Grandmaster Capablanca was reported to play in this intuitive style. He famously said, “I see only one move ahead, but it is always the correct one.” </em></p>
