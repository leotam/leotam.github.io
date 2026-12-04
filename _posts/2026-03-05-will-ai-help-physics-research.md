---
layout: post
title: "Will AI Help Physics Research?"
subtitle: "Foundation Models for Science"
date: 2026-03-05 18:38:32 +0000
permalink: /p/will-ai-help-physics-research/
description: "Foundation Models for Science"
image: "/assets/substack/images/3fb0af71-db39-4f8c-bb58-dc1e87d7-68618c557c3d.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-03-05-will-ai-help-physics-research.mp3"
audio_duration: 615
audio_bytes: 7385790
original_url: "https://amicusai.substack.com/p/will-ai-help-physics-research"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/3fb0af71-db39-4f8c-bb58-dc1e87d7-68618c557c3d.png" alt="" loading="lazy" decoding="async">
</figure>

<p>This is my ICLR 2026 Foundation Models for Science Workshop paper, to be presented April 2026.</p>

<h2>Commentary</h2>

<p>This is our follow-up paper to our previous paper: </p>

<a class="related-embed-card" href="/p/black-holes-and-quantum-gravity/">
  <span class="related-embed-label">Related Post</span>
  <span class="related-embed-title">Simulating Quantum Gravity</span>
  
</a>

<p>The last paper has more physical simulations, whereas this one is leaning more into AI-based tools to address engineering challenges in emulating quantized gravity on quantum computers. First, listening to the NotebookLM podcast, it just does a fantastic job highlighting the relevant challenges and contributions of the work. Second, the OpenReview reviews were a little amusing. I’ll leave the reader to make their own determinations. </p>

<p>The current objective here would probably be to connect with someone like John Preskill or Daniel Harlow, who are leading theoretical considerations for these projects, with this subgoal of steering big tech initiatives towards, how shall we call this, positive externalities for this frontier of computing.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">10:15</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-03-05-will-ai-help-physics-research.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-03-05-will-ai-help-physics-research.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">10:15 listen · 119 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome to the deep dive. If you’re joining us today, you are in for an absolute treat.</p>
    <p>Yeah, we’ve got a really exciting one today.</p>
    <p>We really do. So today’s mission is unpacking a fascinating highly technical paper by Leo Tam from Amicus AI. Right.</p>
    <p>The title is a bit of a mouthful. It’s called symmetry aware entropy reinforcement learning for chaos accurate holographic duels in NISQ hardware.</p>
    <p>It is a lot, but stick with us here.</p>
    <p>Exactly. Because what’s inside is going to blow your mind. We’re talking about using artificial intelligence to unlock the secrets of quantum gravity</p>
    <p>and doing it in a way that actually works on the imperfect real world quantum computers we have sitting in labs right now,</p>
    <p>right? Which is huge. Okay, let’s unpack this. Scientists essentially want to simulate quantum gravity and holographic duality on near-term hardware,</p>
    <p>which we call NISQ or noisy intermediate scale quantum hardware.</p>
    <p>Yeah, NISQ. And they use something called the SYK model to do it.</p>
    <p>Exactly. It’s a theoretical model of interacting particles that essentially behaves like a black hole. It scrambles information in a chaotic way.</p>
    <p>But the standard SYK model is just it’s incredibly demanding. It’s like trying to pack a sprawling infinitely complex mansion into a tiny suitcase.</p>
    <p>It’s way too dense for current hardware,</p>
    <p>right? To simulate a system with N= 24 Majorana fermions, it requires a massive number of interaction terms.</p>
    <p>You’re dealing with an order of n to the 4th power. That mathematical space grows exponentially. which makes it a complete non-starter for the hardware we actually have today.</p>
    <p>It is exactly the barrier. To give you an idea of the stakes, earlier machine learning attempts to sparsify this model did work, but only for very small systems.</p>
    <p>Like how small?</p>
    <p>Like n equals 10 fermions. They took it from 210 interaction terms down to just five.</p>
    <p>Wow. I mean that sounds like a massive win. But why couldn’t they just scale that up to N= 24?</p>
    <p>Because the mathematical rules of the environment fundamentally shift. At N= 10, researchers were treating the interaction terms is continuous weights.</p>
    <p>It’s like a volume dial.</p>
    <p>Exactly. You just slowly turn the volume of certain terms down towards zero using a neural network. But at N= 24, that smooth dial gets ripped off the console.</p>
    <p>Oh wow.</p>
    <p>You’re dealing with a discrete subset of four body interaction terms. You have to physically add or remove specific terms in a combinatorial way,</p>
    <p>which is much harder,</p>
    <p>far harder. And you have to do it without losing the delicate signature of quantum chaos. us that makes the simulation valid,</p>
    <p>right? Which is where this new paper comes in. Tam introduces a framework called symmetry aware reinforcement learning or SARL.</p>
    <p>Yes, sir.</p>
    <p>And instead of just blindly pruning data, SARL treats the construction of this quantum system like navigating a discrete landscape.</p>
    <p>It’s like playing a highly advanced structural game,</p>
    <p>right? And what’s fascinating here is, well, wait, you’re the expert on the AI architecture part.</p>
    <p>What’s fascinating here is how a SARL is built as a Markov decision process. The AI uses an asynchronous advantage actor critic or A3C policy.</p>
    <p>Okay, A3C that sounds intense.</p>
    <p>It is. It explores the topology of the Hamiltonian by adding, removing, or modifying active four body interaction terms.</p>
    <p>So, it’s actively exploring this mathematical space. But how does it know if it’s making good choices?</p>
    <p>Through the reward architecture, the AI gets a scalar reward that forces it to balance two massive competing goals.</p>
    <p>Right. The physics versus the hardware.</p>
    <p>Exactly. First, It has to maintain spectral chaos. Without that, the physics simulation is useless.</p>
    <p>It stops acting like a black hole,</p>
    <p>right? And second, it has to ensure hardware feasibility on a system like the Google Willow quantum computer.</p>
    <p>And they gave the AI very specific constraints for that, right?</p>
    <p>Very specific. There are heavy penalties if the circuit operations exceed a depth of 40</p>
    <p>because the qubits lose their state if it takes too long.</p>
    <p>Exactly. But there are also rewards for minimizing the physical qubits needed.</p>
    <p>So the AI has to find this perfect balance. balance and the results they got from mapping this chaos landscape are just staggering.</p>
    <p>They really are.</p>
    <p>They found what they call a complexity floor at m= 25 for four body interaction terms,</p>
    <p>which is a 99.98% reduction from the dense Hamiltonian limit.</p>
    <p>That is insane. Almost the entire structure is gone, but it still works.</p>
    <p>And at this floor, there was a 100% success rate in finding chaotic models across independent runs.</p>
    <p>But here’s where it gets really interesting, because SARL didn’t stop there.</p>
    <p>No, it kept pushing. It found this strange anomaly, an ultra sparse regime at exactly m= 12.</p>
    <p>Right.</p>
    <p>And at m= 12, you occasionally get chaos, but it’s incredibly fragile. Like a 20% success rate.</p>
    <p>It’s a glass needle in a haststack.</p>
    <p>Exactly.</p>
    <p>So what is going on between m= 12 and m= 25?</p>
    <p>That is the integraable desert.</p>
    <p>The integrable desert. That sounds ominous.</p>
    <p>For configurations between m= 14 and 24, the AI found absolutely zero. chaotic models.</p>
    <p>Wait, really? None at all?</p>
    <p>None. Despite having more terms than the m= 12 models, everything in that band drifted toward non-chaotic integrable states.</p>
    <p>But that feels so counterintuitive. You’d think adding more terms from 12 to 14 would add more complexity.</p>
    <p>You would think so, but it actually pushed the system back to a predictable, orderly baseline.</p>
    <p>So, how did the AI even cross that desert to find the 25 floor?</p>
    <p>That was a huge technical hurdle. They found that standard decaying learning rates trapped the AI in local suboptimal basins in the desert</p>
    <p>because it settled down too early.</p>
    <p>Precisely. They had to use a constant learning rate with state entropy regularization</p>
    <p>to force it to stay restless.</p>
    <p>Exactly. It forced the AI to keep exploring and punch through that desert to reach the m= 25 floor.</p>
    <p>Okay. So, if you’re listening to this, you might be wondering why do some sparse configurations work while others right next to them fail,</p>
    <p>right? Why does 12 work but 14 fails?</p>
    <p>Yeah. And the researchers did a graph the analysis of the structures to figure that out.</p>
    <p>And the topology findings were highly surprising</p>
    <p>because they look the same, right?</p>
    <p>From a macroscopic view, yes. Both the chaotic M= 12 models and the failed M= 14 models look nearly identical.</p>
    <p>They both have hub spoke and core periphery structures.</p>
    <p>Exactly. So large scale structural motifs are necessary to stay connected, but they are completely insufficient to guarantee chaos.</p>
    <p>The devil is in the fine details of index connectivity and variance. This raises an important question. If macroscopic topology isn’t enough, what dictates true quantum chaos? And how do we measure it without being fooled?</p>
    <p>And this brings us to par sector masking. This blew my mind when I read it.</p>
    <p>It’s brilliant.</p>
    <p>So, at the m= 25 floor, the global spectrum actually looks non-chaotic. The global gap ratio drops to roughly 0.41,</p>
    <p>which is way below the chaos target,</p>
    <p>right? But SARL uses a parity sector audit</p>
    <p>because the system is symmetric. Exactly. So when you split the spectrum into two opposite parity sectors, an even and an odd sector, you realize each one is independently robustly chaotic.</p>
    <p>The gap ratio jumps to around 0.52 for each sector.</p>
    <p>They were just nearly degenerate and interleaved. So they were effectively hiding the chaos from a global view.</p>
    <p>Like shuffling two random decks of cards together in a way that creates an artificial pattern.</p>
    <p>That’s a perfect analogy. So what does this all mean? How do we know the AI didn’t just hallucinate a physics breaking shortcut to get a high score?</p>
    <p>The researchers couldn’t just trust the AI, so they used rigorous classical physics audits as guard rails.</p>
    <p>They made the AI show its work.</p>
    <p>Exactly. They used exact diagonalization. They check the spectral rigidity, specifically the delta 3 statistic,</p>
    <p>right? To ensure long range level correlations</p>
    <p>because in a true chaotic system, energy levels repel each other. They space themselves out in a highly correlated way.</p>
    <p>And they also check the normalized participation ratio or PR over dim to verify the iigen state thermalization hypothesis</p>
    <p>the ETH they had to rule out many body localization they needed to know the system was thoroughly exploring all its possible states</p>
    <p>and all of these audits proved the math was completely sound but they didn’t leave this in theoretical math land did they</p>
    <p>not at all they compiled these m= 12 and m= 25 winners into real cirq circuits</p>
    <p>modeled on the Google willow 5x5 grid topology so bringing it right back to the real world application for you the listener</p>
    <p>and the hard ware results were incredibly validating.</p>
    <p>What were the actual numbers on that?</p>
    <p>The M= 25 model resulted in an actual circuit depth of 335 and roughly 76% huristic fidelity.</p>
    <p>Okay. 76%. And what about the M= 12?</p>
    <p>The M= 12 gives a much higher fidelity about 89%.</p>
    <p>Because it has fewer terms and a lower circuit depth.</p>
    <p>Exactly. But it’s low reproducibility makes it a fragile foundation.</p>
    <p>Right. That 20% success rate we talked about.</p>
    <p>Yeah. So M equals 25 is really the concrete robust benchmark for the next generation of NISQ era simulations.</p>
    <p>It’s just an incredible journey. We explored how an AI forced to act like a tireless curious explorer managed to shrink a massive quantum gravity problem by 99.98%.</p>
    <p>Navigating a discrete landscape of Hamiltonian interactions.</p>
    <p>Exactly. It avoided the integrable traps, cross the desert, and unmasked hidden chaos.</p>
    <p>If we connect this to the bigger picture, this open source codebase isn’t just a win for this specific model.</p>
    <p>It’s a completely new tool.</p>
    <p>It’s a robust discovery engine. We can use it for mapping other complex physical landscapes in the future,</p>
    <p>which is just wild to think about. And it leaves us with something pretty profound to chew on. Think about that par sector masking.</p>
    <p>Yeah, the overlapping chaos,</p>
    <p>right? Where two perfectly chaotic systems overlap in a way that makes them look completely orderly and non-chaotic to the untrained eye. It really leaves you wondering if AI can find a hidden quantum chaos masked by by overlapping symmetries. What other fundamental laws of our universe are currently hiding in plain sight, just waiting for the right perspective to unmask them?</p>
    <p>It’s a great question. We might be completely blind to things right in front of us.</p>
    <p>Exactly. Well, thank you so much for joining us on this deep dive. We’ll catch you next time.”</p>
  </div>
</details>
