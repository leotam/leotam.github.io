---
layout: post
title: "Why AI Scaling Laws Work"
subtitle: "The Geometry of Representation"
date: 2026-01-13 17:20:00 +0000
permalink: /p/why-ai-scaling-laws-work/
description: "The Geometry of Representation"
image: "/assets/substack/images/be0b4b85-85b8-409b-82e8-ec9ea2a8-fefc6cc48c6b.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-13-why-ai-scaling-laws-work.mp3"
audio_duration: 866
audio_bytes: 10394469
original_url: "https://amicusai.substack.com/p/why-ai-scaling-laws-work"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/be0b4b85-85b8-409b-82e8-ec9ea2a8-fefc6cc48c6b.png" alt="" loading="lazy" decoding="async">
</figure>

<p>NeurIPS 2025 Best Paper Runner-up</p>

<h2>Commentary</h2>

<p>This is an excellent follow-up on <a href="/p/a-new-era-of-scaling-for-rl/">the Scaling Laws paper</a>, which kicked off all the massive infrastructure spending. This paper presents a connection from the scaling law behavior connected to the learning representation. This is a tremendous result, controversial even, that could make it fall short of best paper.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">14:26</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-13-why-ai-scaling-laws-work.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-13-why-ai-scaling-laws-work.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">14:26 listen · 110 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“If you’ve been watching the AI space at all, you know there’s this uh almost unspoken rule of the game.</p>
    <p>Oh, it’s definitely spoken.</p>
    <p>Okay, fair enough. The very spoken rule is simple. You scale up, performance gets better. We see it with GPT4, with Qwen, Pythia, all of them.</p>
    <p>It’s the core principle. The more parameters you throw at a problem, the more predictably the model improves.</p>
    <p>And that predictability is what we’re here to talk about. It’s what researchers call the neural scaling law,</p>
    <p>right? It’s not just a vague trend. It’s a a real empirical observation. that the model’s error, its cross entropy loss drops consistently. It follows a predictable power law as you add more compute, more data or and this is the key for us today as you make the model itself wider and deeper.</p>
    <p>It’s this observation that has driven I mean billions in investment but the question that has kind of lingered in the background is just why why this specific mathematical relationship why does the loss just drop so predictably when you make a model bigger?</p>
    <p>Exactly. For a long time, the actual origin of these scaling laws was well, it was inconclusive. People had theories about statistics, about noise reduction. But the deep dive we’re taking today is into some new research that points to a very concrete uh a mechanical driver.</p>
    <p>And that driver is a concept called representation superposition.</p>
    <p>That’s the one.</p>
    <p>Okay. So, let’s unpack that because superposition sounds I mean it sounds impossible on its face. It’s like you’re representing more features, more tokens, more ideas. you actually have dimensions or you know space for</p>
    <p>it’s a kind of forced compression. Think about the basic numbers in a large language model. You might have a vocabulary let’s say a dollar knowers is 50,000 unique tokens right but the model’s hidden layer it’s with the knowers might only be say 4,96. So dollars is way way bigger than sometimes big</p>
    <p>easily. So when the model is training it has to figure out some way to encode all 50,000 of those concepts into that much smaller 4096 dimensional space. And the only way to do that is with a massive amount of geometric overlap. That’s superposition.</p>
    <p>So the way the model handles that forced overlap, that interference between concepts, that’s what actually dictates how the performance scales.</p>
    <p>That is precisely the mission of this research to find the fundamental mathematical link between the uh degree of that compression and how fast the model’s loss goes down as it’s with dollars goes up.</p>
    <p>So to really isolate this mechanism, the researchers didn’t start with a you know a multi-billion parameter model. They went smaller. They built a sandbox environment.</p>
    <p>They did. They used an autoenccoder architecture which is really uh it’s perfect for this kind of work.</p>
    <p>Why an autoenccoder?</p>
    <p>Because its entire job is to learn the most efficient way to represent input data and then reconstruct it. The hidden layer, the knowledge dimension is a deliberate bottleneck.</p>
    <p>So if you have say a thousand features coming in, so null equals a thousand and they have to pass through a hidden space of just 10 dimensions,</p>
    <p>you’ve got extreme superposition right there. It’s like having, I don’t know, a thousand people trying to describe themselves using only 10 unique words. There’s going to be a lot of overlap,</p>
    <p>a lot of ambiguity.</p>
    <p>Yeah. And they added two really important ingredients to make this toy model reflect reality. First, they gave the features different frequencies.</p>
    <p>So, feature frequencies, meaning some things are more important than others.</p>
    <p>Exactly. In language, the word ‘the’ is way more common than, you know, archopterics. The model needs to learn to prioritize.</p>
    <p>Okay. And the second ingredient, this is where it gets really clever. I think</p>
    <p>it is they found a way to precisely control how compressed the model would be. They did this using a specialized weight decay term during training.</p>
    <p>And weight decay is basically like a penalty or a cost for using resources.</p>
    <p>That’s a great way to put it. So if you apply a huge positive weight decay, you’re heavily punishing the model for using its weights. It forces most of the feature representations to just uh stain near zero. It encourages sparity.</p>
    <p>So what happens when you starve the model of resources like that? it enters what they call the weak superposition regime. It basically gives up on compression and acts like a more traditional model. It says, “Okay, I only have 10 dimensions, so I’m only going to represent the top 10 most common features and I’m just going to ignore everything else.”</p>
    <p>So very little overlap, but you lose all the nuance,</p>
    <p>all of it. Now, on the other hand, what if you turn that weight decay way down or even make it slightly negative?</p>
    <p>You’re encouraging it to use everything.</p>
    <p>You’re forcing it into the strong superposition regime. Now, almost every feature has to have a meaning. full nonzero representation. You’re maximizing the geometric overlap. The model is forced to say, I will represent all 50,000 features. Even in this tiny space, I’ll just have to share that space as efficiently as I possibly can.</p>
    <p>And that you’re saying is where all the big successful LLMs live.</p>
    <p>That’s where they live.</p>
    <p>All right. So, let’s look at those weak superposition results first. When the model is just ignoring most of the features, what does the scaling law look like?</p>
    <p>This was their result one. What they found was that the scaling of the loss was well it was unstable. It was completely dependent on the structure of the data itself.</p>
    <p>A power law in power law out situation.</p>
    <p>Precisely. If the data’s feature frequencies, how often rare things appear versus common things. If that followed a perfect mathematical power law, then okay, the models loss scaled predictably. But if the data was messy or had a weird distribution, the scaling law just fell apart.</p>
    <p>Why does the data get to be the boss in this regime? because the loss is almost entirely coming from the features that are being ignored.</p>
    <p>Okay,</p>
    <p>so if your feature frequencies drop off very slowly, if you have lots of semicommon features, the model has to ignore a ton of important stuff and the loss just stays high and doesn’t scale well.</p>
    <p>Can you just maybe walk us through the math of that simply?</p>
    <p>Sure. So we know feature frequencies in say language they follow a power law. We can write it as pyro law is proportional to one all off a wall. And in this weak regime, the research shows that the model’s own loss exp component which we’ll call alpham scales is about alpha lama.</p>
    <p>So the data’s exponent directly controls the model’s exponent</p>
    <p>directly. So if your data is really steep lots of very rare things a few super common ones maybe alpha 33 then your model exponent alpham dollar would be about two. The scaling is a direct reflection of the data</p>
    <p>which means the scaling law is basically held hostage by the structure of language. If the data isn’t perfectly neat our ability to predict performance just vanishes.</p>
    <p>Exactly. It’s an interesting finding, but it’s not stable enough for building general purpose models. And that’s why the real breakthrough, the thing that explains LLMs is what they found next.</p>
    <p>And that brings us to strong superposition. This is the regime where LM actually operate highly compressed maximum overlap. When you force the model into that state, how does it stabilize?</p>
    <p>This is their core finding result two. When superposition is strong, the scaling laws suddenly becomes robust. It becomes universal. The loss scales as the inverse of the model dimension.</p>
    <p>So, dollars proportional to $1.</p>
    <p>That’s it. Which means the model exponent alpha is just one. And the amazing part is that it’s one no matter what the underlying feature frequency distribution looks like. The dependence completely shifts away from the data and onto the geometry of the space.</p>
    <p>Wait, hold on. That’s a huge deal. The scaling laws stops being about the words and the concepts and it becomes about the the physics of packing vectors into a box.</p>
    <p>That’s exactly it.</p>
    <p>So why why does the geometry automatically force this specific one all scaling</p>
    <p>because the source of the loss changes. It’s no longer about ignored features. Now it’s about geometric interference. Every single time one of those representation vectors overlaps with another, it creates a tiny bit of error. The model’s entire job becomes arranging thousands of these vectors to minimize the total gamage from all that overlap.</p>
    <p>So it’s just finding the most mathematically efficient way to share the space.</p>
    <p>It is. And it turns out there is an optimal way to do that. The representation vectors, the true walls. They arrange themselves into a very specific structure. It’s something that behaves like an equal angle tight frame or an ETF. Yeah. Think of it like this. If you had a thousand pins and you wanted to stick them into a tiny pin cushion so they are all as far apart from each other as possible, you wouldn’t do it randomly. You’d find a symmetric highly structured pattern. That’s what an ETF like structure does. It minimizes the maximum overlap.</p>
    <p>Okay. So, what’s the mathematical penalty for that arrangement?</p>
    <p>The penalty, the mean squared overlap between any two of those representation vectors, it robustly scales as $1 is dollars. It has to as long as the number of features that dollar is much bigger than the dimension dollar.</p>
    <p>It’s an unavoidable geometric constraint.</p>
    <p>It is. And since the total loss is directly tied to the sum of all the squared overlaps, the scaling law has to be a laws is proportional to $1. The geometry of the space dictates the power law. Full stop.</p>
    <p>That’s incredible. It means that once a model is complex enough to get into this strong compression mode, its scaling performance isn’t really a choice. anymore. It’s a law of representation physics.</p>
    <p>It is. But of course, you know, the real test is whether this theory from a toy model actually holds up in the real world with the huge LLMs we use every day.</p>
    <p>Right. So they took this theory and tested it against what? Four different model families. OPT, Quinn, GPT2, and Pythia.</p>
    <p>Yep. Across all the big data sets, Wikite, C4, you name it. And the first thing they had to do was just confirm that these models were in fact operating in the strong superp position regime.</p>
    <p>And were they?</p>
    <p>Absolutely. Absolutely. Their token representations were highly compressed. Pretty much every token had a significant nonzero representation which confirmed they were doing this efficient packing of features into a tight space.</p>
    <p>Okay. So the condition is met. But did the geometry the actual measurements from the models match the theory’s prediction?</p>
    <p>It did. They measured the key metric the mean squared overlap of the token representations in the language model head and it followed that predicted $1 scaling curve almost perfectly. The geometry was behaving exactly as the theory said it should.</p>
    <p>But the real check, the smoking gun has to be the final loss exponent. If the theory is right, the empirical exponent alpha and dollar should be about one.</p>
    <p>That’s the whole ball game because we know that token frequencies and natural language follows ZIP’s law, which means the data exponent alpha is already close to one,</p>
    <p>right?</p>
    <p>So if LLMs were in that weak regime we talked about, the exponent would be alpha to level. So close to zero. You’d get almost no scaling benefit from adding width.</p>
    <p>But because are in the strong regime.</p>
    <p>The geometry takes over. It should push alpha toward one.</p>
    <p>And what did the data actually show?</p>
    <p>When they fitted the measured evaluation losses from all these models and they were careful to factor out the parts of the loss that don’t depend on model size, the empirical model exponent they found was alpham equal.91.044.</p>
    <p>Wow.</p>
    <p>Yeah,</p>
    <p>that is that’s incredibly close to the theoretical prediction of a line.</p>
    <p>It’s basically a perfect confirmation of the geometric theory.</p>
    <p>And this also lines up with older, you know, very famous results, right? Sure,</p>
    <p>I’m thinking about the chinchilla scaling laws. They focused on total model size, non- dollarer, not just width, dollar.</p>
    <p>It ties it all together beautifully. We know that in most of these architectures, the total parameters non-aller scale roughly as the width dollars to the power of about 2.5.</p>
    <p>Okay,</p>
    <p>so you can actually just do the math and back calculate the width based exponent alpham dollars from the chinchilla results. And when you do that, you get alpham opal.8mm 066.</p>
    <p>So again, right around one</p>
    <p>again. All the real world data from toy models to GPT2 to chinchilla, it all clusters tightly around that theoretical value of one. It really confirms that this geometric constraint from superposition is the core mechanism driving how these models scale.</p>
    <p>Okay, so let’s just let’s synthesize this for a second. The big takeaway here is that this simple robust scaling law that we see in all LLMs isn’t some kind of magic. It’s fundamental.</p>
    <p>It’s fundamental. It’s driven by the geometric need to compress information efficiently. When you force a huge number of concepts into a much smaller space, the uh the unavoidable penalty from that interference just universally scales as one over the size of that space, one over dollars.</p>
    <p>And knowing that gives you a completely new way to think about designing these models,</p>
    <p>it immediately gives you guidance for architecture design. I mean, if strong superposition is the thing that gives us this great predictable scaling, then maybe we should be looking for ways to encourage it directly</p>
    <p>instead of just waiting for the model to get big enough to discover it on its own. Exactly. Why not build it in from the start?</p>
    <p>Which could mean getting the same performance from smaller but maybe architecturally smarter models.</p>
    <p>I think so. And we’re already starting to see models that do this like NGPT which forces its representations onto a unit sphere. That’s a direct way of promoting the kind of dense efficient packing that you see in the strong superposition regime. It’s a move away from pure brute force and toward you know more elegant geometry.</p>
    <p>It also tells you where this free lunch might end.</p>
    <p>Yeah,</p>
    <p>we should expect this dollar proportional to $1 scaling to keep going as long as the number of concepts way bigger than the model’s width,</p>
    <p>right? Once the model gets wide enough to represent most things without having to overlap them so much, that specific scaling benefit should start to disappear.</p>
    <p>Although the real number of concepts in language might be way higher than just the vocabulary size.</p>
    <p>It could be. But here’s a more uh a more provocative thought to end on. The research shows this robust scaling exponent of alpham dollar seems to be locked in by geometry for any task like natural language which follows ZIP’s law. So it raises the question, are we just fundamentally stuck with $1 performance gains for general AI?</p>
    <p>Can we actually break that speed limit?</p>
    <p>Maybe not for general language. The research suggests the only way you might change the scaling law is by changing the task itself. If you are working on some, I don’t know, hyperspecialized domain, a data set of rare protein structures where the feature frequencies are totally different from language, You might be able to push the model into a different scaling regime. Maybe one where alpham dollars is greater than one.</p>
    <p>But for the dream of a general model that understands all of human language and knowledge,</p>
    <p>for that we might be hitting a geometric constant, a fundamental limit dictated not by how much silicon we can afford, but by the unavoidable mathematics of packing meaning into space.</p>
    <p>And that means you’re no longer just fighting engineering challenges. You’re following the physics of representation itself.”</p>
    <p>Want more? Read on: </p>
    <a class="related-embed-card" href="/p/a-new-era-of-scaling-for-rl/">
  <span class="related-embed-label">Related Post</span>
  <span class="related-embed-title">A New Era of Scaling for RL?</span>
  <span class="related-embed-desc">In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</span>
</a>
  </div>
</details>
