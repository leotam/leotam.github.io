---
layout: post
title: "NeurIPS Says RLVR Can't Break Barriers. Opus 4.5 Already Did"
subtitle: "Thinking AI Is Harder Than It Looks"
date: 2026-01-22 14:29:56 +0000
permalink: /p/neurips-says-rlvr-cant-break-barriers/
description: "Thinking AI Is Harder Than It Looks"
image: "/assets/substack/images/6788dff7-1944-4306-b6d8-b3b2d298-86381bbd9770.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-22-neurips-says-rlvr-cant-break-barriers.mp3"
audio_duration: 888
audio_bytes: 10660918
original_url: "https://amicusai.substack.com/p/neurips-says-rlvr-cant-break-barriers"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<p>NeurIPS 2025 oral</p>

<figure class="post-figure">
  <img src="/assets/substack/images/6788dff7-1944-4306-b6d8-b3b2d298-86381bbd9770.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>Some people just want to see the world burn. That’s tongue-in-cheek. This RLVR critique paper seems to suggest that RL won’t actually lead to any gains, and that models like OpenAI’s o1 are just a sharpening of probability distributions for the average user. This may be true for o1 and o3 and might be the reason that OpenAI has experienced some frustration in reaching another level of performance. </p>

<p>Early reports suggest that Opus 4.5 has actually broken a capability barrier in terms of coding and self-correction. So it’s sort of like this paper already lags behind some of the cutting-edge RL techniques developed contemporaneously, eg. https://arxiv.org/abs/2409.12917. It is somewhat of an attack on reliance on this <a href="http://incompleteideas.net/papers/TheEraOfExperience.pdf" target="_blank" rel="noopener noreferrer">era of experience</a>, but if there weren’t already works in progress surpassing some of the difficulties outlined, it would be a stronger critique.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">14:48</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-22-neurips-says-rlvr-cant-break-barriers.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-22-neurips-says-rlvr-cant-break-barriers.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">14:48 listen · 74 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. Today we are undertaking a critical look at the architecture of large language models. Specifically, we’re challenging one of the biggest assumptions that seems to be fueling the frontier AI race, which is does reinforcement learning actually grant LLM’s fundamentally new intellectual capacity or is it just a phenomenal tool for polishing the capacity they already possess?</p>
    <p>That’s a great way to put it. It’s, you know, the difference between expanding the brain and simply speeding up the existing circuits. And it’s such a vital question because so many of the state-of-the-art LLMs, I mean, the ones getting headlines for excelling in math and complex coding, they attribute their big successes to a technique called reinforcement learning with verifiable rewards or uh RLVR.</p>
    <p>Okay, RLVR, let’s unpack that system. We hear the term all the time, but what’s actually going on under the hood?</p>
    <p>So RLVR is essentially a targeted post-training optimization. You take a huge pre-trained base model and you fine-tune it. You use standard reinforcement learning al algorithms, things you might have heard of like PO or GRPO. And these are basically just methods used to adjust the model’s, you know, its decision-making policy based on feedback,</p>
    <p>right? So, you’re shifting the weights based on rewards. And the reward structure itself is really key here, isn’t it?</p>
    <p>It’s absolutely key. The defining feature of RLVR is just how simple the reward signal is. It’s automatically computable, it’s fast, and it’s binary. A simple one if the model’s final output passes a test or, you know, matches the correct answer, and a zero if If it fails, that’s it. That’s what makes the reward verifiable.</p>
    <p>So, you don’t need expensive human annotators writing out detailed feedback or complex reasoning steps. The simplicity of just getting a definite right or wrong answer, that’s what makes it so incredibly scalable.</p>
    <p>Precisely. And that scale combined with, you know, the history of RL in things like gaming, think Alph Go or the classic Atari agents, it all led to this really strong common belief. The belief is that RLVR lets these LM explore, discover, gen uinely new reasoning strategies and just continuously self-improve</p>
    <p>and eventually surpass the fundamental reasoning capacity of their original base models. It’s seen as this engine for like autonomous intellectual expansion.</p>
    <p>It is that’s the powerful almost aspirational narrative. But our sources today are centered on a huge systematic study that put that exact assumption to the test. They looked across multiple LLM families Cune Llama some near frontier models and they analyzed performance on math coding and even visual reasoning benchmarks. And the core finding is what</p>
    <p>the core finding is genuinely disruptive. It turns out that current RLVR training using these standard methods. It rarely facilitates the discovery of fundamentally new reasoning patterns. It seems to operate within this hard capacity ceiling that’s just set by the base model.</p>
    <p>Wow. Okay. So that is the mission. Then let’s figure out why this capacity ceiling exists and what was the metric that finally exposed this limitation.</p>
    <p>So to test if an LLM is truly discovering new capabilities, you can’t really rely on the traditional metrics, things like simple greedy decoding or what we call pass at one, which is just single attempt accuracy. Those metrics only capture the average case performance. You know, how reliable is the model on any given try,</p>
    <p>which is what RLVR is optimized for, right, for reliability. But if you want to know the model’s absolute latent potential, its true reasoning boundary, you need something better.</p>
    <p>Exactly. And this is why the research relies so heavily on the pass at Kmetric.</p>
    <p>Okay. Define pass at K for us. But let’s maybe the technical notation and just focus on the core idea</p>
    <p>for sure. Passet K works like this. A problem is counted as solved if across a number of independent attempts, let’s call that number K, the model produces at least one correct answer.</p>
    <p>So if we sample the model say 100 times, so K equals 100, and it gets the answer right just once, maybe on the 98th try, that problem is still counted as solved.</p>
    <p>Correct? And this metric is so crucial because it reveals whether the internal structure of the model, you know, it’s not knowledge, it’s reasoning pathways,</p>
    <p>whether it contains the potential to solve the problem, even if that specific path is super rare or hard to access.</p>
    <p>I can see the utility. Now, if a really complex math problem needs a very niche formula, and the model only spits out that answer once in a thousand tries, the reasoning path was still there. The model was capable</p>
    <p>precisely. So, if RLVR were truly expanding the model’s capacity, if it were giving the model new knowledge, then the RLVR trained model should have a better pass at K curve than the base model across all values of K. It should be solving problems that the base model just couldn’t solve. Period. Even if you gave that base model a million chances.</p>
    <p>Okay, that sets a very clear benchmark. Either the RL model unlocks new ability or it doesn’t.</p>
    <p>And this is where the findings just get so counterintuitive. The research found this clear pattern across all the domains they tested, math, coding, visual reasoning. They called it the crossover effect.</p>
    <p>The crossover effect. Okay, tell me about this. What happens at the low end? of sampling and what happens when you really push it</p>
    <p>at the low end when K is small. So specifically at pass at one that single attempt accuracy the RLVR trained model showed huge expected gains. They consistently outperform their base models. No question.</p>
    <p>Okay. So that proves RLVR works for its intended purpose. It it improves sampling efficiency. It makes the model much more likely to pick the right answer on the first try.</p>
    <p>Exactly. It becomes reliable which is why we see these models doing so well on leaderboards. That optimization step is a huge success. But here’s the paradox, the crossover point. As the number of samples K goes up, when they push testing to say K equals 1028 or 256, the base model consistently started to catch up. And then crucially, it surpassed the performance of the RLVR model.</p>
    <p>Wait, wait, hold on. The untrained unoptimized base model, given enough tries, it’s ultimately more capable. It can solve a larger set of problems than the model we spent weeks fine-tuning with RL. That seems completely backward.</p>
    <p>It is. completely backward compared to the narrative, but the data is just so robust. On the challenging Manurva math benchmark, for example, the big 32 billion parameter base model ultimately outperformed the RL train version by almost 9 percentage points. That was when tested at K128.</p>
    <p>So, it could solve 9% more unique problems. The optimization actually caused a net loss in overall intellectual capacity. That’s stunning. How does this study explain that? How do you lose capability?</p>
    <p>They use this fantastic analogy thinking about the models reasoning like a big search tree. So imagine the universe of all possible reasoning paths for a problem. The base model from its huge pre-training has this incredibly wide diverse set of paths. It has the common sense ones, but it also has these really rare tricky correct paths you need for hard problems.</p>
    <p>The knowledge is in there, but it’s kind of buried in the statistical noise.</p>
    <p>Precisely. Now RLVR training comes in and it successfully addresses the efficiency problem. It increases the probability of those known good paths making the model really efficient for problems it already sort of knows how to solve. It successfully biases the distribution,</p>
    <p>sharpens the focus, makes the model reliable,</p>
    <p>right? But the sharpening comes at a cost and the cost is reduced scope. When the RL algorithm is just told maximize good outcomes, minimize bad ones, it naturally pushes down the probability of generating anything that looks exploratory or, you know, off the beaten path. So for problems that require that one rare novel reasoning path, the one that might only show up once in 200 examples, the RL training often just suppresses or eliminates that path entirely.</p>
    <p>So in simplifying the policy to be reliable, we’ve pruned away the rare high difficulty capabilities. We’ve traded deep, if maybe erratic, exploration for shallow, dependable exploitation.</p>
    <p>That is the core conclusion. And this trend holds not just for math. It holds across tasks like human evil plus for code generation and complex visual reasoning on Math Vista. This capacity narrowing seems to be a systemic feature of how we’re currently applying RLVR to language models.</p>
    <p>This brings us to the I guess the analytical heart of this. If the RLVR models are not inventing new reasoning paths and their set of solvable problems is actually smaller, where did their successful answers even come from?</p>
    <p>They provide two really strong pieces of evidence to show that the successful reasoning is drawn entirely from the base model’s prior knowledge. First, they did what’s called a coverage analysis.</p>
    <p>And what did that show them?</p>
    <p>Quantitatively, it showed that the set of unique problems the RLVR model could solve was almost always a subset of the problems the base model could solve. So if the RLVR model could solve it, the base model could too if you sampled it enough. But the reverse was not true.</p>
    <p>So the base model contains the universal set of solutions. That’s a powerful finding.</p>
    <p>It is. And the researchers backed this up with manual inspection. They found that for really tough problems like from the AM24 math competition, they could actually extract these complex multi-step chains of thought from the base models even when that meant sampling thousands of times to find one. The capability was fully latent. RLVR didn’t create it. It just made it more accessible.</p>
    <p>So, the base model is a genius, but a deeply unfocused one. And RLVR is just a very, very efficient internal editor.</p>
    <p>That’s a perfect way to think about it. And the second piece of evidence solidifies this perplexity analysis. Perplexity, just to put it simply, it measures how well a model predicts a sequence of tokens. Lower perplexity means the model thinks that sequence is highly probable. You know, very natural. And What did they find when they compared the perplexity of the answers from the two models?</p>
    <p>They found that the perplexity of the RLVR model’s successful answers. It closely matched the low perplexity portion of the base model’s own distribution.</p>
    <p>So the answers that RLVR learned to prefer were already the answers the base model was kind of leaning towards even they are still rare in a single shot.</p>
    <p>That’s the key takeaway. RLVR wasn’t generating high perplexity, surprising new reasoning. It was just sharpening the distribution around the answers the base model already knew how to produce. It didn’t expand the dictionary of knowledge. It just prioritized certain words that were already in it.</p>
    <p>This makes the contrast with something like distillation really fascinating. If current ROVR can’t expand capacity, what technique actually can?</p>
    <p>Distillation specifically using a powerful teacher model to generate highquality chain of thought answers and then training a student model on those examples. That showed a radically different effect. The study confirmed that the student model trained this way does consistently and significantly surpass the reasoning boundary of its original base model. It genuinely expands the set of problems it can solve.</p>
    <p>So capacity expansion is possible. It’s absolutely possible. But you need that external highquality knowledge injection like from distillation to get there.</p>
    <p>You can’t just rely on self-improvement through current RL methods.</p>
    <p>Which then brings us to the question why why does RL a process that let Alph Go discover chess moves no human ever thought of fail to generate novel reasoning in LLM.</p>
    <p>What’s so fundamentally different about language?</p>
    <p>The source material points to two huge differences. First, the incredibly vast action space. Go has a finite board. Atari has a finite number of pixels and actions. Language models operate in a practically infinite, exponentially larger space of possible token sequences. Traditional RL just wasn’t built to explore on that kind of scale.</p>
    <p>Right? Exploring random token sequences, like we said, just gives you gibberish, not a reward.</p>
    <p>Which brings us to the second difference. the pre-trained prior. The base model’s existing knowledge is a real double-edged sword. It’s necessary, right? It keeps the model from just producing nonsense when it’s exploring. It keeps it grounded.</p>
    <p>But because those RL algorithms are designed to maximize success within that prior knowledge, any exploration is inherently constrained. It stays within the comfortable boundaries of what the base model already knows. The whole system is basically designed for safe local optimization, not for radical exploration.</p>
    <p>Exactly. It’s efficiency at the expense of true innovation. So to fundamentally fix this exploration problem, the researchers propose we need a big shift in our RL paradigms for language.</p>
    <p>Okay. So what are those shifts? What do we need to do to finally break that capacity ceiling?</p>
    <p>Well, they argue we have to move away from this token by token exploration. The future probably lies in highle abstraction. So this means exploring at a program level, a conceptual space. Strategies like Alphaolve are sort of pointing in this direction. You search for the novel idea or method first, not just the next token.</p>
    <p>You search for the new strategy, not the new word order.</p>
    <p>What else? We need fine grain credit assignment. This binary reward, right or wrong at the very end, it’s just too blunt. For complex reasoning, you need intermediate signals or process rewards to guide the model along the right path. You know, if step one of a math problem is correct, that should get partial credit.</p>
    <p>It’s like grading the scratch pad work, not just the final answer in the box.</p>
    <p>That makes total sense for multi-step problems.</p>
    <p>And finally, a move toward what’s being called Agentic RL. Current RLVR is mostly a single turn optimization. But true complex reasoning, it often requires iterative refinement, the ability to search for tools, multi-turn interaction with an environment. This shift, which sort of moves LLM into a era of experience where they actively collect information, that’s seen as essential for genuinely pushing the intellectual boundary.</p>
    <p>This whole deep dives really forces us to rethink what we’re celebrating in LLM advancements. The core takeaway for you, the listener, is this. RLVR is an incredible tool for optimizing efficiency. It makes an LLM reliable, accurate, fast on known, solvable problems. It gets you those high pass at one scores.</p>
    <p>But if the goal is fundamental intellectual expansion, for the model to truly invent reasoning pathways that were impossible for the base model, then current RVR techniques are fundamentally bounded by that pre-trained prior. They are not capacity expanders.</p>
    <p>And while this study consistently proved that limitation on open source models The true frontier models, the ones trained with just astronomical amounts of data, they remain kind of shielded from this level of deep analysis,</p>
    <p>right? Which leaves us with the critical kind of milliondoll question. If this capacity ceiling is just an artifact of our current constrained exploration methods, will dedicating orders of magnitude more compute, more data, and more training scale to the RL process eventually force the model to break free of its prior and yield truly novel reason? Or is the solution fundamentally tied to creating these new abstract agentic RL paradigms we just talked about? That really remains the biggest mystery driving the next generation of AI research.</p>
    <p>A fascinating insight into the limits of optimization. Thank you for walking us through the data today.</p>
    <p>My pleasure.</p>
    <p>And thank you for listening. We’ll see you next time on the deep dive.”</p>
  </div>
</details>
