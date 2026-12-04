---
layout: post
title: "1024-Layer Network Achieved 1000X Gains"
subtitle: "Breaking RL's Scaling Wall"
date: 2026-01-15 14:39:19 +0000
permalink: /p/1024-layer-network-achieved-1000x/
description: "Breaking RL's Scaling Wall"
image: "/assets/substack/images/9ca9b886-d600-41ce-b925-cd01f42b-2043f85a59e9.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-15-1024-layer-network-achieved-1000x.mp3"
audio_duration: 1027
audio_bytes: 12328889
original_url: "https://amicusai.substack.com/p/1024-layer-network-achieved-1000x"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/9ca9b886-d600-41ce-b925-cd01f42b-2043f85a59e9.png" alt="" loading="lazy" decoding="async">
</figure>

<p>NeurIPS 2025 Oral</p>

<h2>Commentary</h2>

<p>There’s an interesting connection between this paper and the <a href="/p/journal-club-agnostic-active-learning/">Active Learning paper</a>, meaning that there is importance in being able to select data and the ability to explore. That makes you a good learner.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">17:07</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-15-1024-layer-network-achieved-1000x.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-15-1024-layer-network-achieved-1000x.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">17:07 listen · 179 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome to the deep dive. Our mission today is to unpack uh a really major potential breakthrough. It’s about one of the most stubborn challenges in AI</p>
    <p>reinforcement learning</p>
    <p>or you know RL</p>
    <p>specifically the scaling crisis in RL.</p>
    <p>It’s an issue that has really plagued the field for years. I mean if you just look at the landscape of modern AI scale is everything.</p>
    <p>Everything. Large language models, vision transformers.</p>
    <p>We’re talking about networks with hundreds of layers. Yeah.</p>
    <p>They process these vast amounts of data to achieve what we call emergent intelligence.</p>
    <p>And yet RL models have just remained stubbornly small. The conventional wisdom was always that RL networks should be shallow,</p>
    <p>right? Two to five hidden layers. Maybe that was the standard.</p>
    <p>And anytime researchers tried to push that boundary, they just they hit a wall</p>
    <p>always. You’d get these marginal gains or worse catastrophic instability. The results just wouldn’t transfer. It created this um this profound asymmetry in AI.</p>
    <p>Exactly. So the core question just hung there in the air. Is RL fundamentally different.</p>
    <p>Yeah. Is it even possible for these networks to get those massive qualitative jumps in performance? You know, the emerging capabilities we see when we scale up a GPT4 or a stable diffusion 3.</p>
    <p>Well, our sources today show that the answer under some very specific conditions is a resounding yes,</p>
    <p>a very loud yes.</p>
    <p>We’re looking at research showing that by increasing network depth dramatically, not to 50, but up to a,024 layers</p>
    <p>in a self-supervised RL setting, which is key,</p>
    <p>right? And in that setting, they unlocked performance gains from doubling all the way up to over 50 times the baseline.</p>
    <p>And it wasn’t just numbers. It led to fundamentally new advanced behaviors.</p>
    <p>This suggests RL might finally have found its path to deep emergent scale.</p>
    <p>And that path is defined by going deep, not just wide.</p>
    <p>Okay, let’s unpack this. Let’s start with the foundational problem. Why was scaling RL so notoriously difficult in the first place?</p>
    <p>What really boils down to the scarcity of useful feedback?</p>
    <p>Okay. Okay, so in supervised learning, every single pixel or word provides this massive amount of information you can use to calculate the gradient. In RL, you often get a single sparse reward signal after you know maybe thousands of time steps.</p>
    <p>So you have a huge network, millions of parameters,</p>
    <p>and that network is relying on maybe one single successful outcome to adjust all of those weights. It’s</p>
    <p>it’s an incredibly low ratio of feedback to parameters.</p>
    <p>It’s like trying to tune a sprawling orchestra by just giving the conductor a thumb up or thumbs down once per song.</p>
    <p>Exactly. That scarcity of signal made the deep networks just impossible to stabilize.</p>
    <p>They just couldn’t get a stable value estimation.</p>
    <p>Precisely. So to overcome this, the researchers had to integrate three uh really crucial enabling technologies.</p>
    <p>The first one, the big foundational piece for stability was shifting the entire learning paradigm.</p>
    <p>It really was. They moved away from traditional temporal difference learning TD learning which relies on value function regression</p>
    <p>and instead they used a form of self supervision</p>
    <p>specifically the contrastive RL algorithm or CRL.</p>
    <p>Okay. So the crucial piece here is the inf objective that CRL uses.</p>
    <p>You said it’s basically a generalization of cross entropy loss.</p>
    <p>That’s right.</p>
    <p>That sounds almost too simple to be the key. What exactly did classifying trajectories do that traditional value function regression just couldn’t handle when you tried to go deep?</p>
    <p>That shift from regression to classification is it’s the core breakthrough for stability. So traditional value function regression forces the network to predict a precise numerical value, the Q value.</p>
    <p>Okay,</p>
    <p>when the network is deep and the signal is sparse, any tiny error in that prediction just propagates and explodes up the stack, destabilizes the whole thing.</p>
    <p>The famous instability of deep Q-learning.</p>
    <p>Exactly that. CRL just school.</p>
    <p>It skirts this problem entirely. It uses infenc to turn the critic’s job into a really robust classification problem.</p>
    <p>So it’s not asking how good is this state.</p>
    <p>No. It’s asking do these two things belong to the same successful trajectory. It’s comparing positive and negative samples</p>
    <p>which is just an inherently more stable question to ask a network</p>
    <p>much more robust to noise and sparse signals and that provides the stability for gradients to flow meaningfully through you know a thousand layers.</p>
    <p>So that robust algorithm provides the foundation but stability is useless without massive data flow. It sounds like they needed a corresponding industrial strength engine to actually to stress test those thousand layers. Absolutely. Which brings us to component two.</p>
    <p>Yeah.</p>
    <p>Computation,</p>
    <p>right?</p>
    <p>The need for massive throughput meant they had to use GPU accelerated RL frameworks. They needed to sample just huge volumes of data very very quickly</p>
    <p>to allow the deep networks to actually explore and learn.</p>
    <p>Yes. Efficiently high volume online experimentation was just it was non-negotiable.</p>
    <p>And component 3 gets to the network structure itself. You mentioned networks up to 1024 layers deep which is just it’s 100 times is deeper than standard work.</p>
    <p>That’s a huge leap.</p>
    <p>But you can’t just stack layers infinitely. That’s a recipe for gradient death.</p>
    <p>And that’s where architectural stabilization came in. They found that three specific techniques were, this is key, jointly essential for stabilizing training when going that deep.</p>
    <p>What were they?</p>
    <p>Residual connections, layer normalization, and the switch activation function.</p>
    <p>A required tripod for depth. So if you take any one of those three out, the whole thing fails to scale.</p>
    <p>That’s what the ablation studies showed. The residual connections are vital. They provide had these direct pathways for gradients to flow backward which mitigates the vanishing gradient problem.</p>
    <p>Right, that makes sense. And layer norm</p>
    <p>that helps maintain stability by you know regulating the mean and variance of the activations within each layer. It keeps things from spiraling out of control.</p>
    <p>But why swish specifically? I mean realu is the standard workhorse of deep learning. Why was swish the non-negotiable piece here?</p>
    <p>It’s because swish is a smooth non-monotonic function unlike realu which is discontinuous at zero and just hard zero outs negative inputs</p>
    <p>right it just kills them</p>
    <p>swish allows small negative weights to flow through and that can be critical in preventing dead neurons and maintaining that rich gradient flow you need for stable optimization in these extremely deep networks</p>
    <p>especially with the kind of messy non-stationary data that RL generates</p>
    <p>precisely it was the final stabilizing ingredient that outperformed everything else they tested in this deep configuration</p>
    <p>so It’s this unique synergy of the robust CRL objective, high data throughput, and this very specific threepart architectural stack.</p>
    <p>That’s what allowed them to finally move past that stability wall.</p>
    <p>And once they crossed it, the results are they’re genuinely staggering.</p>
    <p>They absolutely are. Quantitatively, the difference is just huge.</p>
    <p>On simpler robotic manipulation tasks, they saw performance gains of maybe two to five times.</p>
    <p>Okay, which is good, but not revolutionary,</p>
    <p>right? But as they moved to long horizon navig ation the gains became exponential</p>
    <p>like in those antaz environments where the agent has to navigate these really complex multi-stage mazes</p>
    <p>exactly in those environments performance jumped over 20x but the real benchmark tasks the humanoid environments that’s where the emergence really took hold</p>
    <p>what kind of numbers are we talking about</p>
    <p>on the humanoid tasks they reporting gains over 50x and it reached this monumental 951 times improvement in the humanoid big maze</p>
    <p>wait a thousand times</p>
    <p>a 151 times better than the shadow baseline.</p>
    <p>That’s that’s an anomaly in modern AI research. And this wasn’t just compared to a shidle version of their own algorithm, right?</p>
    <p>No, they tested it against all the leading goal condition baselines, a TD3 plus HR, GCSL, you name it.</p>
    <p>And this scaled CRL just outperformed all of them in eight out of 10 tasks, often by margins the baselines couldn’t even get close to. It confirms this is a real competitive breakthrough.</p>
    <p>So, that’s the quantitative data, but let’s talk about the HA moment, the qualitative emergence. We know from other fields that performance doesn’t just climb smoothly.</p>
    <p>No, it jumps.</p>
    <p>It jumps once a critical threshold of capacity is reached. Did they see that here?</p>
    <p>They did. The performance curves show these clear nonlinear jumps once a critical depth was reached. For the ant big maze, that jump happened at eight layers.</p>
    <p>And for the much more complex humanoid,</p>
    <p>for the humanoid um the critical threshold was 64 layers.</p>
    <p>Wow.</p>
    <p>And once those capacities were unlocked, the policies learned became profound. different. They move from clumsy to highly strategic.</p>
    <p>You can see this so dramatically in the humanoid visualization. It’s really worth pausing on. A shallow depth 4 agent has these really rudimentary policies.</p>
    <p>It basically just collapses and throws itself vaguely toward the goal.</p>
    <p>But a depth 16 agent,</p>
    <p>that agent finally learns the fundamental skill of walking upright into the goal.</p>
    <p>But the real emerging capabilities, the stuff that makes you go, “Wow, that appears much deeper.”</p>
    <p>Much deeper. When you get to a deaf 256 agent in the humanoid uaze. It develops these unique, highly acrobatic, multi-stage skills that are specifically tailored to the maze itself.</p>
    <p>Can you describe one of those skills? I mean, what does a 256 layer agent do that a 16 layer agent just cannot even conceive of?</p>
    <p>It learns these sophisticated leverage maneuvers. So, for instance, to get itself over a high wall, the agent would fold its body forward into this almost fetal leveraged position.</p>
    <p>Okay?</p>
    <p>And it would use its own weight and arms to generate momentum to flip over instead of just running and jumping.</p>
    <p>That’s incredible.</p>
    <p>In other areas, when the path was really low, it would shift into this precise seated posture to just worm and squeeze its way along the ground to the goal.</p>
    <p>That’s not just a skill upgrade. That is complex multimodal planning. It’s a solution that is entirely novel and driven solely by the expressivity that scale gives it.</p>
    <p>Absolutely. The capacity seems necessary to encode those long horizon complex inter internal world models. The ability to abstract and plan over long time horizons requires massive representational capacity</p>
    <p>which depth provides efficiently,</p>
    <p>very efficiently.</p>
    <p>And speaking of efficiency, in scaling other models, there’s always that debate. Depth versus width. Should the network be taller or fatter?</p>
    <p>Well, the comparison here was pretty definitive. While scaling network width does improve performance, scaling depth is unequivocally the more effective approach.</p>
    <p>And that was most visible in the more complex environments.</p>
    <p>Yes, especially in environments with high observation dimensionality like the humanoid which has 268 dimensions depth is just better at handling richer state spaces</p>
    <p>and here’s the kicker which I think fundamentally changes the scaling economics for RL scaling depth can actually be far more computationally efficient</p>
    <p>that’s the crucial insight we often think more capacity equals more money but not always</p>
    <p>right</p>
    <p>so the researchers calculated the parameter counts a network that’s depths four but very wide say with 2048 hidden units has roughly 35 million parameters.</p>
    <p>Okay, that’s a big network.</p>
    <p>But you contrast that with a DEF32 network with only 256 hidden units and it only has around 2 million parameters.</p>
    <p>So you get drastically better performance with a deep relatively narrow network but at a fraction of the computational and memory cost.</p>
    <p>Exactly. Depth offers you more performance per parameter per FLP.</p>
    <p>And it also seems to act as a gatekeeper for other scaling benefits specifically using large batch sizes.</p>
    <p>That’s right. Scaling batch size in RL has historically been really tricky for shallow models. You often get marginal or even negative returns.</p>
    <p>But the study showed that deep networks they unlock the benefits of a larger batch size.</p>
    <p>Yes, as the network depth increased from say 4 to 64, larger batch sizes became highly effective. It suggests the model just it needs that sufficient capacity to fully process and utilize all the data in a large batch.</p>
    <p>And what about the synergy between the actor and the critic? Previous work often found that scaling the actor, the part that chooses the action, actually hurt performance.</p>
    <p>Well, in this robust CRL setting, they found that while scaling the critic is generally more impactful,</p>
    <p>especially for complex locomotion,</p>
    <p>right? But scaling the actor network jointly with the critic is complimentary. The combined capacity benefits both parts and in some environments like the ant big maze, scaling the actor actually proved even more impactful.</p>
    <p>So, we get the how the combination of CRL computation and that stabilization tripod. Now let’s dive into the why. Why do these deep networks suddenly become such drastically better learners?</p>
    <p>It all comes down to learning superior internal representations. They visualize the Q function, the learn to value landscape in the maze environments. In the shallow depth 4 model, the Q function just naively relied on the uklidian distance to the goal.</p>
    <p>Meaning the model thought, I’m physically close to the goal, so this is a good state even if there’s a brick wall in the way.</p>
    <p>Exactly. It was blind to the obstacles, had no topological awareness.</p>
    <p>But the deepness network.</p>
    <p>The deep network, the Dev64 critic learned these significantly richer representations. Its Q function effectively captured the maze topology.</p>
    <p>So, it clustered the high Q values along the actual navigable path around the wall.</p>
    <p>Precisely. Deeper networks learn a sophisticated global understanding of the environment’s true structure.</p>
    <p>And they also handle the state space differently. Right.</p>
    <p>Yeah.</p>
    <p>Especially near the goal.</p>
    <p>That’s related to how they allocate capacity. The shallow network tended to cluster all the goal relevant states, the successful approaches</p>
    <p>very tightly together in its embedding space.</p>
    <p>Okay.</p>
    <p>The deep network did the opposite. It produced far more spread out representations for these near goal states.</p>
    <p>So it’s allocating more representational capacity to those critical regions.</p>
    <p>Exactly. Which allows for much finer distinctions and therefore more robust and specific policy control right near the finish line.</p>
    <p>And that richness translates directly to better generalization which they showed with that partial experience stitching. experiment.</p>
    <p>That’s a remarkable demonstration. It’s all about combinatorial generalization. So, they modified the maze so the agent was only ever trained on start goal pairs that were very close together,</p>
    <p>like three units apart,</p>
    <p>right? Then they tested it on much longer unseen tasks, a sixunit span. And the deeper networks were far better at this. They could effectively stitch together these small learned subtrajectories to solve the long unseen task.</p>
    <p>It’s demonstrating real abstract planning. It is.</p>
    <p>So ultimately, the breakthrough relies on this synergistic relationship. It seems to confirm a long-held suspicion in RL research. Capacity alone isn’t enough.</p>
    <p>No, but capacity enables better exploration.</p>
    <p>That’s the ultimate summary. Scaling depth works because it simultaneously improves both expressivity, the model’s ability to learn complex things, and exploration</p>
    <p>because a stronger, more accurate model capacity drives better data collection, gets more curious in a sense.</p>
    <p>And the proof was that a deep learner when it was intentionally fed poor data collected by a shallow network,</p>
    <p>it performed just as poorly as the shallow network itself. You need high-capacity leveraging highquality self-driven data for the full benefits of depth to really materialize.</p>
    <p>So what does this all mean? We’ve seen that thousand layer RL isn’t just possible, but it’s potentially the key to emergent policies.</p>
    <p>It’s an enormous step. It really provides a blueprint for the next generation of RL architectures</p>
    <p>by integrating self-supervised contrast of RL high throughput and a stable deep architecture they’ve broken that conventional scaling wall</p>
    <p>but it’s so essential to reiterate the role of that CRL algorithm I mean traditional TD methods your the SAC’s your TD3s they showed zero or even negative performance gains when their depth was scaled</p>
    <p>so the self-supervised approach is truly foundational</p>
    <p>it is and we also have to acknowledge you know the computational cost it is efficient compared to width but it still increases approximately linearly with every layer you add.</p>
    <p>Absolutely. So, as we wrap up, we’ll leave you with a fascinating finding from the source material that suggests the next frontier here.</p>
    <p>All this massive success we’ve discussed, the 50x improvements, the thousand layer stability, the acrobatic policies, it all occurred strictly in the online RL setting,</p>
    <p>right? Where the agent is actively controlling its own data collection process through exploration.</p>
    <p>But they also ran some preliminary experiments in the offline setting</p>
    <p>where the agent only trains on a fixed non-explor data set.</p>
    <p>Yeah.</p>
    <p>And in that setting, this exact method showed little or even negative benefit from scaling depth,</p>
    <p>which raises this critical question. Does this mean the truly indispensable ingredient for achieving emergent large-scale RL models isn’t just network depth,</p>
    <p>but the ability of that depth to facilitate and leverage real time highquality self-driven exploration.</p>
    <p>That deep capacity needs the freedom to explore its environment to truly realize its potential. Something to consider. as you dive into your own learning.</p>
    <p>A truly profound implication for the future of robotic learning.</p>
    <p>That’s all for this deep dive. We’ll see you next time.”</p>
  </div>
</details>
