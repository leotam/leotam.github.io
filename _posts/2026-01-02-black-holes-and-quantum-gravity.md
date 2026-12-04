---
layout: post
title: "Simulating Quantum Gravity"
subtitle: "Spacetime in a Lab"
date: 2026-01-02 16:14:21 +0000
permalink: /p/black-holes-and-quantum-gravity/
description: "Spacetime in a Lab"
image: "/assets/substack/images/8c44a78e-d8cf-402a-ae70-b917257e-f2e3f9a81dbb.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-02-black-holes-and-quantum-gravity.mp3"
audio_duration: 741
audio_bytes: 8898280
original_url: "https://amicusai.substack.com/p/black-holes-and-quantum-gravity"
---

<p>A New Year! In this series, we review scientific papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s Surprise Paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/8c44a78e-d8cf-402a-ae70-b917257e-f2e3f9a81dbb.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>We have something special today. This is our article that we wrote on quantum gravity, specifically on testing the ER=ERP hypothesis of gravity emerging from quantum behavior. The reason this study came about was we were rereading Einstein’s papers, which are so illustrative of physical intuition combined with dexterous mathematical abstraction alignment for razor-sharp insight. There’s a thread from emergent gravity theories that the quantum state is the most fundamental component of gravity, and it connects the concept of reality to the most fundamental concept which is information. The quantum state, the qubit, is a unit of information that may give emergent spacetime properties. </p>

<p>After following along the research thread from two of his famous papers, the Einstein-Rosen (ER) paper, which essentially lays out the possibility of wormholes connecting different regions of space-time, and the Einstein-Rosen-Podolsky (ERP) paper, which was Einstein’s salvo against quantum mechanics. His paper showed that quantum mechanics would result in so-called spooky action at a distance, defying physical intuition. Quantum mechanics has survived Einstein’s attacks and remains one of the most successful theories. Yet, Einstein was not without merit in stating that his geometric general relativity and the described nature of quantum mechanics were at odds. In order to reconcile this, theorists surmise that these two phenomenon of ER and ERP are connected. That is, that the spooky action at a distance is a result of a traversable wormhole allowing information transmission between two regions in space-time.</p>

<p>However startling this insight (the podcast has a more general and detailed explication of our investigation), the crux that galvanized us is that it’s becoming possible in the very near term to test this theory on hardware, and not an experimental apparatus that requires billions of dollars like LIGO, but rather something that would fit in a single lab. In fact, experimenters have tried testing this in 2022 on the Google Sycamore quantum computer hardware using a quantum circuit as a dual analog to a model of spacetime. </p>

<p>The thread of that experiment and how it was ultimately mostly rejected by theorists as a conclusive experiment is fascinating and probably worth going to in a future series of papers. Regardless, we had an amazing time contributing on this cutting-edge work that is now possibly pushing a field that nominally had onerous experimental demands. That is not to say that quantum computing hardware is not extremely difficult, but at least it’s supported by industrial use cases and promoted as a new avenue of accelerated computing. After this project, we’ve pondered the nature of our reality.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">12:21</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-02-black-holes-and-quantum-gravity.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-02-black-holes-and-quantum-gravity.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">12:21 listen · 108 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. Today we are taking a bit of a mental trip.</p>
    <p>Right to a black hole.</p>
    <p>Exactly. But without having to worry about, you know, the spaghettification, we are diving deep into what is probably the most mindbending idea in modern physics.</p>
    <p>The idea that gravity, that spacetime itself,</p>
    <p>might not be fundamental at all.</p>
    <p>That it all just emerges from this messy tangled web of quantum entanglement in some other simpler system.</p>
    <p>And that’s the core of the at ADS CFT correspondence, right?</p>
    <p>It is</p>
    <p>this holographic idea. It’s the notion that our 3D gravitational universe is mathematically the same as a 2D quantum system on its boundary. Yeah.</p>
    <p>Like a hologram.</p>
    <p>And for this deep dive, we’re really focusing in on the main theoretical lab for this stuff.</p>
    <p>The model, the SYK model. It’s the best toy model we have because it perfectly mimics a quantum black hole, especially its ability to create maximum quantum chaos, which is, you know, a key signature of gravity.</p>
    <p>Absolutely. The SYK model is our best shot, but there’s a huge practical problem, a bottleneck.</p>
    <p>The full model, it needs what’s called all to-all connectivity. Every single particle has to interact with every other particle</p>
    <p>and that just explodes. The number of connections becomes astronomical.</p>
    <p>It’s a complete computational nightmare, especially for the kind of quantum hardware we have today. The what they call NISQ machines,</p>
    <p>near-term intermediate scale quantum computers. Yeah. They just can’t handle it.</p>
    <p>So, that limitation has created this massive challenge and you know previous research tried to get around it using things like machine learning to find sparse versions of the model</p>
    <p>right trying to find ways to cut most of the connections but still have it behave like a black hole</p>
    <p>and that’s where the whole controversy started really because if you use machine learning to find a solution did you actually discover some fundamental rule of physics</p>
    <p>or did you just find a numerical trick a mathematical loophole</p>
    <p>was the machine just finding some rare perfectly optimized setup that looked like gravity but wasn’t actually the real deal.</p>
    <p>That ambiguity is a huge problem. If we want to build this stuff, we need to know the actual rules.</p>
    <p>Okay, let’s unpack this. The research we’re looking at today takes a completely different approach. No machine learning.</p>
    <p>No, nothing like that. Instead, they use a really simple deterministic strategy called magnitude pruning,</p>
    <p>which is just what it sounds like, right?</p>
    <p>Pretty much they just calculated the strength of every possible interaction, sorted them from strongest to weakest, and then just kept the top few %.</p>
    <p>So the mission was to find the absolute bare minimum. What’s the hard threshold for this holographic duality to even exist?</p>
    <p>And crucially, what happens to spacetime when you finally cross that line and it breaks?</p>
    <p>How are they measuring that? What are they looking for?</p>
    <p>They’re focused on two key things. First is teleportation fidelity, which measures how information gets transmitted. It’s basically a standin for a traversable wormhole.</p>
    <p>A wormhole. Okay. Okay. And the second</p>
    <p>the second is the spectral form factor, the SFF, and that’s the gold standard for measuring quantum chaos. It’s the signature of the black holes geometry itself.</p>
    <p>Let’s jump into that first big finding. Then this is all about resilience. They start with the full model and just start trimming away interactions.</p>
    <p>But what’s so fascinating here is just how tough that wormhole signal is. They’re doing this on tiny systems. Just n = 12 Majorana fermions.</p>
    <p>And n= 12 is like the smallest possible lab where you could even see this effect, right?</p>
    <p>It’s right on the edge. Yeah. And so they start deleting terms.</p>
    <p>What do they find?</p>
    <p>That the teleportation signal, that wormhole proxy, is incredibly robust. I mean, it barely degraded even when they cut out 95% of all the interactions.</p>
    <p>Wait, 95%? So you’re left with just 5% of the original connections and the wormhole still works.</p>
    <p>It still functions robustly. That’s a staggering finding. If you’re trying to actually build one of these things,</p>
    <p>it means a massive computational burden is just gone. The thinking must be that all those weaker connections were just background noise, right?</p>
    <p>That seems to be the idea. They were just obscuring the signal, but they weren’t essential. Keeping just that strong coupling network was enough to move the information.</p>
    <p>But, and this is the key thing, holography isn’t just about moving information.</p>
    <p>Correct. And this is where it gets really interesting because you need two things. You need the traversable wormhole and you need the emergent geometry. You need the quantum chaos. And I’m guessing these two things don’t stay together all the way down.</p>
    <p>They decouple. Absolutely. While that wormhole signal is still strong at 5%, the signature for quantum chaos, for gravity that dissolves.</p>
    <p>So walk us through that. What does chaos dissolving actually look like in the data?</p>
    <p>Well, they use the SFF, the spectral form factor. In a chaotic system like a black hole, the SFF has this very specific shape. It has what they call a ramp and a plateau.</p>
    <p>That’s the sign of a complex gravitational system.</p>
    <p>It is. It’s the signature. And below that 5% sparsity line, that ramp just vanishes. It’s gone. The system stops looking like a black hole.</p>
    <p>Wow. So, you hit a literal phase boundary. Above 5%, you have a wormhole inside a black hole, a gravitational bulk.</p>
    <p>But below 5%, the geometry is gone, but you can still somehow send information through.</p>
    <p>And that is the big controversial takeaway here. It suggests that information transfer can happen without the full complex geometry. of gravity being present.</p>
    <p>So if the geometry is gone, what’s actually doing the work? Does that mean wormholes aren’t purely a gravitational thing?</p>
    <p>It raises some very serious questions. It suggests that while gravity uses this teleportation mechanism, the mechanism itself might be more fundamental to just highly entangled systems.</p>
    <p>It’s a precursor to chaos maybe, but not fully dependent on it.</p>
    <p>Exactly.</p>
    <p>Okay, so this raises the next big question. Why was that all to-all model so tough? Was it because they kept the strongest connections, the magnitude, or was it the underlying structure, the topology?</p>
    <p>To figure that out, they had to run a control experiment. So, instead of the all to all graph, they forced the system into a local linear geometry. Imagine taking the 12 fermions and just lining them up like beads on a string.</p>
    <p>So, interactions can only happen with your immediate neighbors. You get rid of all the long-range connections.</p>
    <p>Exactly. And then they apply the same pruning rule keep only the strongest 5% of interactions.</p>
    <p>And the result</p>
    <p>it dramatic. It completely confirms that topology is king. The holographic phase in that linear chain was incredibly fragile. It collapsed almost immediately.</p>
    <p>Not down to 5% like the other one.</p>
    <p>No, it dropped straight to the classical noise floor with just a tiny bit of pruning.</p>
    <p>So, the lesson is clear. Topology wins. That long range non-local all to all connectivity is what’s essential. It’s much more important than the specific strength of any one connection.</p>
    <p>And if you think about building quantum hardware that really simplifies the goal. You have to focus your engineering on creating that high connectivity graph. Don’t worry so much about tuning every single little value perfectly.</p>
    <p>That makes a lot of sense. But let’s go back to that weird finding from before. Below 5% after the chaos is gone. The data showed the wormhole signal not only hangs on, but it actually gets stronger.</p>
    <p>Yes, it enhances.</p>
    <p>That feels completely backward. Why would the signal get better as the network falls apart? This is a classic aha moment in understanding these small quantum systems. The signal gets artificially stronger because of fragmentation.</p>
    <p>Fragmentation. Can you make that a bit more concrete?</p>
    <p>Sure. Think of it like this. Your full n=12 system is like a huge crowded stadium. To get information across the signal has to spread through that whole massive space.</p>
    <p>Okay. So the signal strength gets diluted by the size.</p>
    <p>Precisely. Now when you prune the system so much that it breaks the state walls fall down, you’re left with a bunch of tiny disconnected closets with just a few people in each.</p>
    <p>I see. So the N = 12 system becomes, say, three separate systems of four.</p>
    <p>Exactly. The information scrambles, but only inside that tiny closet. It’s trapped. And that confinement drastically raises the statistical signal you measure. You see high teleportation, but it’s an artifact.</p>
    <p>It’s not a real large scale wormhole. It’s an illusion caused by the system breaking into pieces.</p>
    <p>Correct. Which gives us a crucial lesson. A strong teleportation signal is necessary. Yes,</p>
    <p>but it’s not enough. You have to prove you have stable quantum chaos. That SFF ramp and a real geometric response.</p>
    <p>You need all three to say you’ve built a black hole in a box.</p>
    <p>And that geometric response part brings us to the final section, actually probing the geometry, kicking the wormhole, so to speak,</p>
    <p>right? They move beyond just looking at the systems energy levels and did a dynamic test. This is the Shapiro time delay,</p>
    <p>a classic prediction from general relativity. If you put a massive object near a wormhole, it should bend spacetime and delay any signal passing through.</p>
    <p>So they simulated this by injecting a quantum massive particle and measured the time shift of the teleportation signal. Okay, so classically if gravity is like a smooth elastic sheet, what would we expect to see?</p>
    <p>You’d expect a smooth continuous time delay. The more mass you add, the more spacetime bends and the slower the signal gets in a nice linear way.</p>
    <p>But that is not what they found in their little n= 12 of quantum systems.</p>
    <p>Not at all. And this is probably the most profound result of the whole study, they found something they call geometric stiffness.</p>
    <p>Stiffness. Yeah.</p>
    <p>When they plotted the time delay against the strength of the perturbation, the system just it refused to bend. The time delay was basically zero for small and medium perturbations. The geometry was stiff.</p>
    <p>It wouldn’t deform.</p>
    <p>It resisted until they hit a critical threshold. Only at the maximum possible perturbation did a huge coherent time delay suddenly appear. It jumped.</p>
    <p>So, it didn’t smoothly bend. It just switched configurations.</p>
    <p>It’s a quantum switch, not a classical deformation. And that’s the implication here. At this small finite size, the holographic geometry is quantized. It exists in discrete configurations.</p>
    <p>And it resists changing until you put in enough energy to kick it into the next available state.</p>
    <p>That’s the idea. Which means that the smooth continuous bending of spacetime that we see in general relativity, that must just be an average. The result of coarse graining over countless numbers of these stiff discrete geometric states.</p>
    <p>At our scale, it looks smooth, but at the n= 12 scale, you can see the lumpiness. You can see its quantum nature.</p>
    <p>It’s a dynamical smoking gun for how classical gravity emerges from the quantum world.</p>
    <p>So, let’s try to synthesize all this for the listener. What are the core messages we should take away?</p>
    <p>I think there are two big ones. First, for this kind of emergent geometry to work, especially on quantum hardware, topology is everything. You need that all to all structure. Connectivity is more important than tuning the specific interaction strengths.</p>
    <p>And second,</p>
    <p>second, at these small but workable system sizes like n= 12, the geometry you get isn’t a smooth elastic thing. It’s stiff. It’s quantized. It switches between states rather than bending.</p>
    <p>This really does change how you think about quantum gravity emerging. It’s not a gentle curve. It’s more like a staircase.</p>
    <p>And that stiffness suggests the geometry is fundamentally resilient as long as you give it the right topological playground to exist in.</p>
    <p>So, What does this all mean for us? We’ve learned you can have teleportation without true geometry. Connectivity is key and geometry itself is quantized and stiff at small scales.</p>
    <p>I think the study really shows that the emergence of smooth classical spacetime is well it’s an illusion of scale. If the universe’s geometry is really built on quantum mechanics, then the smooth reality we all experience. Yeah.</p>
    <p>It might just be this statistical average of a huge vast collection of these discrete stiff geometric states</p>
    <p>a staggering thought. The smoothness of reality is just a macroscopic average of quantum lumpiness.</p>
    <p>It is. And it leaves us with this really provocative question for the future. What other weird discrete geometric behaviors are we going to find as our quantum hardware gets better? If spacetime is fundamentally discreet, what are the actual geometric atoms it’s snapping between?”</p>
  </div>
</details>
