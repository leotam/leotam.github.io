---
layout: post
title: "AI's Blind Spot"
subtitle: "Models Can't Judge Their Own Images"
date: 2025-12-18 14:33:14 +0000
permalink: /p/ais-blind-spot/
description: "Models Can't Judge Their Own Images"
image: "/assets/substack/images/7a56236f-5734-4b75-9e7a-712d078f-2df641638e4e.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-18-ais-blind-spot.mp3"
audio_duration: 789
audio_bytes: 9469107
original_url: "https://amicusai.substack.com/p/ais-blind-spot"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<p>ICLR 2026 submission, currently a top paper by peer review scores</p>

<figure class="post-figure">
  <img src="/assets/substack/images/8eb6e971-3220-4e68-87dc-4da5f9f6-f9fda14e30cc.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>The highlight of this paper is a truly constructive task benchmark for visual self-correction. This just calls into question other so-called grand challenges like the ARC AGI-II challenge, which, although I’ve expressed being a fan of in the past, is really not a constructive benchmark. The reason it’s not a constructive benchmark is it exploits common sense visual reasoning deficiencies in language models without trying to get to the root cause. This paper and benchmark really seeks to isolate the root cause. An aside – while I fully appreciate this benchmark, as a research scientist, I previously worked on visual grounding in object detection for medical imaging. In this task, we wanted to improve object detection when a radiology text report is given along with a radiograph. Given that this is a rather well-known task, it’s surprising that with the datasets and benchmarks, one that I even created, haven’t been more used for training large language models and improving their vision capabilities. </p>

<p>Certainly it’s not the focus of this task, and models that they test do not perform well. This work shows scale isn’t going to capture necessarily everything. Even though a lot of emergent activity comes from scale, things that are common sense, that just don’t exist even in an internet scale dataset, will not be captured in the model unless there is some sort of reinforcement learning self-play. What I mean to say is an analogy is looking at history where there are common day practices that are lost to history because they were so well-known and common and considered beneath anybody even really teaching, that they never made it into the written record. So it’s those types of things, e.g. some of these things are visual common sense that, hey, if you jump off a cliff you’ll fall. Everybody learns that at a very young age (if not instinctual) and it doesn’t necessarily need to be reiterated. Except it’s not obvious to AI models. In any case, this is another solid entry in the benchmark and task progress. One note that with ICLR, it’s a slight misfit compared to a more computer vision oriented conference like CVPR.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">13:09</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-18-ais-blind-spot.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-18-ais-blind-spot.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">13:09 listen · 93 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Okay, so imagine you ask an AI model, one of the really advanced ones, to generate an image. You want something specific. Let’s say a red bicycle balancing on a stack of exactly five blue boxes and the shadow has to fall to the left. The model generates the image and it’s almost perfect except the bicycle is orange</p>
    <p>or there only four boxes or the shadow is just completely wrong.</p>
    <p>Exactly.</p>
    <p>And here’s the real paradox. The surprising problem isn’t that it made a mistake because, you know, generation is hard. The problem is that our best multimodal models, the MLMs, they are brilliant creators, but they are absolutely terrible critics of their own visual work. They just they fundamentally struggle to check their own homework.</p>
    <p>And that capability, that reliable self-reflection on what they’ve created visually, that’s been the huge missing piece. So, today we are doing a deep dive into something called the generative universal verifier or OmniVerifier. It’s a really novel concept. It’s designed to be a kind of intelligent plugin that provides that crucial critique and refinement for images</p>
    <p>for both vision language models, VLMs, and the bigger unified multimodal models, UM.</p>
    <p>So, our mission today is pretty clear. First, we’re going to unpack just how big the gap is between human and AI visual critique,</p>
    <p>right? Using a brand new benchmark that really puts them to the test.</p>
    <p>Second, we’ll look under the hood at the architecture of this Omni Verifier 7B model and how it was trained.</p>
    <p>And finally, we’ll get to the really exciting part, the application. How this verifier is actually used to iteratively fix and enhance complex images in real time, you know, to make AI outputs genuinely trustworthy.</p>
    <p>Okay, let’s jump right in because section one really establishes the stakes here. I find this part so fascinating because models are so good at checking text or code where the rules are, you know, discreet. Why is checking an image so profoundly difficult?</p>
    <p>Well, it really comes down to two things, dimensionality and ambiguity. Okay,</p>
    <p>text is a symbolic space. It’s low dimensional. You ask an AI to critique a paragraph It can check grammar, facts, syntax pretty easily. Yeah.</p>
    <p>But an image is incredibly high dimensional. When an AI generates a picture from a prompt, checking if it’s right requires this really intricate point to point alignment</p>
    <p>across what? Like color size, position,</p>
    <p>color size, texture, relative position, even implied physics.</p>
    <p>You can’t just check for keywords. You have to see the whole visual composition as a system.</p>
    <p>So to measure this gap in a real way, researchers needed a tougher test. And that’s where OmniVerifier comes in.</p>
    <p>Exactly. OmniVerifierbench is the first really comprehensive benchmark just for visual verification. And the crucial part is it was meticulously curated,</p>
    <p>not just scraped from the web.</p>
    <p>No, not at all. It was manually verified by 12 domain experts. It has 3,594 really challenging questions. They span 16 subtasks all grouped into six main categories.</p>
    <p>16 subtasks. That sounds pretty exhaustive. Can you give us a few examples?</p>
    <p>Sure. They range from the simple stuff like concept existence is Is there a cat in the image?</p>
    <p>Okay, easy enough,</p>
    <p>right? To object relationship. Is the cat under the table? But then they escalate really quickly into hard reasoning, things like world dynamics. Does this image violate the laws of physics or state value evaluation, which has things like robotics and maze solving paths.</p>
    <p>So when they ran the best-in-class models on this models like GPT4 0 and Gemini 2.5 Pro, the results were not great.</p>
    <p>Not great is putting it mildly. They confirmed a massive human AI gap. A really substantial one.</p>
    <p>How big are we talking?</p>
    <p>Human performance is near perfect. A score of 0.938. The best AI models, even the big closed source ones, are way below that. Gemini 2.5 Pro only gets to 745.</p>
    <p>Wow.</p>
    <p>And here’s the kicker. If you add a rule that the model also has to provide a correct explanation for its answer, the scores just plummet. It proves they’re often just getting lucky.</p>
    <p>So the benchmark didn’t just show the gap. It helped diagnose why they fail. What were the big limitations you found.</p>
    <p>We found three three critical failure modes. The first is a weakness in what we call fine grained alignment. MLMs get the big picture, bicycle is present, but they really struggle with the specifics. Small elements, overlapping attributes, complex compositional prompts.</p>
    <p>So if the prompt is something like a small blue sign for coffee is nailed to the redwood fence,</p>
    <p>the model might generate a large red sign or the sign might just be floating next to the fence. The general idea is there, but the precise alignment fails.</p>
    <p>It’s that double-checking that we humans do automatically.</p>
    <p>Precisely.</p>
    <p>Yeah. The second limitation is what we call the knowledge modality gap. And this one is truly fascinating. VLMs have all this knowledge about physics and the world from their language training. They know gravity exists from reading text, right?</p>
    <p>But that knowledge just fails to turn on when they’re looking at a picture. So in a physics task, the model might generate an image of a ball on a flat surface, but its shadow is cast in a way that’s physically impossible.</p>
    <p>So it’s like a student who can recite Newton’s laws, but can’t draw a diagram that actually follows them.</p>
    <p>That is the perfect analogy. The knowledge is in there, but it’s siloed. The modalities aren’t talking to each other properly.</p>
    <p>And the third failure,</p>
    <p>that’s underdeveloped critics for visual reasoning tasks. So, in tasks that need you to think through a sequence like navigating a maze or placing blocks in order, most VLMs perform at near chance level.</p>
    <p>Just guessing.</p>
    <p>Basically, the best model only got 580 on the maze task. Humans are nearly perfect. The models can’t use a simple rule like don’t walk through a wall to check their own work in a visual sequence.</p>
    <p>Which brings us to the solution. We’ve identified the problems. Now, how do you build the fix? A universal verifier. A critic that can handle any image related task.</p>
    <p>Right? And to build Omniverifier 7B, the first hurdle was data. You can’t just scrape this kind of data. You need extremely high quality, logically rigorous examples. So, the research team designed two automated but very clever pipelines. The focus was quality, not just volume.</p>
    <p>Okay, let’s break down how they actually engineered this data. What’s the first method?</p>
    <p>The first is called image fixed prompt modified. They start with a really complex, high quality image. They use a powerful model to generate a super detailed faithful true prompt that describes it perfectly. Then they systematically break that prompt.</p>
    <p>How so?</p>
    <p>They’ll change a number or an object’s color or its position to create a false prompt. And alongside that, they generate a detailed explanation of the error.</p>
    <p>So the image is the ground truth and The model learns to spot the mismatch between the image and that now false prompt.</p>
    <p>You got it. The second method flips that around. Prompt fixed image and painting. Here they start with a constrained prompt as the ground truth. Then they use tools like SAM 2.1 to generate very precise masks or bounding boxes on the image.</p>
    <p>Ah so they isolate a specific part of the image.</p>
    <p>Exactly. And then they use an inpainting generator to modify only what’s inside that box creating a false image. This forces the verifier to learn to focus on tiny and localized details</p>
    <p>and all that careful work paid off. What was the final result for OmniVerifier 7B?</p>
    <p>It was a huge success. Omniverifier 7B showed a significant 8.3 point overall enhancement on Verbench. And importantly, it didn’t just boost its own base model. It actually surpassed the performance of big closed source models like GBT40 on this very difficult critique benchmark</p>
    <p>which proves that this kind of targeted highquality training really works.</p>
    <p>Yeah, it absolutely does. It can give a base model powerful new verification skills very efficiently.</p>
    <p>Now, this is where the research gets, I think, really interesting from a structural level. It goes beyond just building a model and tries to find the sort of DNA of visual verification. What are these fundamental capabilities? They found</p>
    <p>they found three three fundamental atomic capabilities that seem to underpin all visual critique. The first is explicit alignment. This is just direct matching of concrete things, objects, attributes, text, and a chart. straightforward checking,</p>
    <p>right? The second is relational verification. So verifying positions, counting, spatial organization, that kind of light reasoning. And the third is integrative reasoning. This is the really high order stuff. Following complex rules or sequences like in the maze or robotics tasks.</p>
    <p>And the big insight here, the thing that could change how we train these models in the future is what you call the minimalist recipe.</p>
    <p>That’s right. This is the critical insight. The reinforcement learning they used promotes incredibly strong mutual generalization between the first two skills</p>
    <p>between explicit alignment and relational verification.</p>
    <p>Exactly. If you train a model on a good diverse data set that covers those two things, the model learns to generalize across a huge number of other similar tasks.</p>
    <p>So you don’t need a separate data set for every single little verification task.</p>
    <p>No, it’s a massive finding. It means you don’t have to meticulously build specialized data sets for every minor alignment or relational check. Training those two base skills gives you broad competence</p>
    <p>that saves an enormous amount of work and data collection. It’s like teaching a foundational skill instead of memorizing a million facts.</p>
    <p>Professor, they basically learned a generalized schema for critiquing.</p>
    <p>But there is one big exception</p>
    <p>and that is</p>
    <p>integrative reasoning tasks like the maze or robotics. They showed almost no transfer from the other two skill sets.</p>
    <p>Why not?</p>
    <p>It’s because of the large domain gap. The simple synthetic patterns in a maze are just too different from the rich complex textures of natural images used for general alignment. training. So for those highly structured sequence-based reasoning problems, you still need specific data sets.</p>
    <p>Okay, so let’s get to the main event, the application. How do you take this powerful verifier and actually use it to make image generation better? This is OmniVerifier, TTS or sequential test time scaling.</p>
    <p>The core idea here is to move from brute force to um surgical editing. When a model generates a complex image and makes a small mistake, wrong color object misplaced. You don’t want to throw the whole thing out and start over.</p>
    <p>You want to fix it.</p>
    <p>You want to fix it. Omni Verifier becomes a misalignment finder. It pinpoints the small targeted error.</p>
    <p>So, walk us through that feedback loop. It sounds like an editor making track changes on a document.</p>
    <p>That’s a great way to put it. First, the main model generates the image. Then, Omniverifier looks at it and gives a judgment. True or false? And if it’s false, it provides an explanation for why. But here’s the key step.</p>
    <p>The edit prompt.</p>
    <p>The edit prompt. It’s not just the explanation again. It’s a specific instruction. rephrased for the image editor on how to modify the image. The main model uses that precise instruction to make a fine grain correction and then the loop repeats until the verifier says, “Okay, this is correct.”</p>
    <p>That feedback loop has to be a gamechanger for reliability, especially for those really complex prompts. What do the numbers show?</p>
    <p>The numbers are really strong. This sequential method boosted the Quinn image model by 3.7 points on the T2i Reason bench and on the Genevol++ benchmark, which is full of of really tricky compositional challenges. It delivered an overall boost of 4.3 points. It really does close that gap between what you ask for and what you get.</p>
    <p>And it’s not just better, it’s faster. Faster than the old method of just generating say 10 images and picking the best one.</p>
    <p>Oh, way faster. That’s the best of end approach.</p>
    <p>Sequential TPS consistently outperforms that even within 10. And the efficiency is huge. It gets superior results in about 47% of the time. You’re not wasting compute throwing away flawed images. You’re using critique to guide optimization.</p>
    <p>And we also saw this can go beyond just generating pretty pictures and into correcting actual reasoning errors.</p>
    <p>Absolutely. When they tested it in tasks like the maze, the verifier can spot a wrong turn and literally stop the model from, as we said, walking through walls or in robotics, it can correct an out of sequence block placement. This is giving AI a foundational way to reflect on and debug its own visual reasoning process. That’s a major step.</p>
    <p>So to sum up, the whole deep dive. Omni Verifier isn’t just about cleaning up a few pixels. It’s a fundamental shift toward making the next generation of AI systems trustworthy and controllable because you’re embedding that essential skill of visual self-critique right into them.</p>
    <p>That is the core breakthrough. And I think the most surprising finding, the one that really matters for you listening is the sheer generalizability of it all. The fact that our best models fail so badly at basic physics, but that training, just those two core skills, explicit alignment and relational verification provides such massive widespread improvements.</p>
    <p>It gives developers a much simpler path forward, a blueprint for how to build inreliable judgment, which leaves us with this final provocative thought to chew on. The research concludes that scaling up this verifier opens the door to using it to improve overall multimodal post training. It’s pushing AI past simple generation toward true autonomous self-improvement. So, think about what a world looks like when these models can reliably correct their own visual errors in a complex simulation, a new architectural design, a scientific model, all without a human needing to step in and check the work. The arrival of a trustworthy critic really changes everything.”</p>
  </div>
</details>
