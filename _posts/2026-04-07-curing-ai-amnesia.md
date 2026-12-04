---
layout: post
title: "Curing AI Amnesia"
subtitle: "A Foreign Intelligence"
date: 2026-04-07 16:58:19 +0000
permalink: /p/curing-ai-amnesia/
description: "A Foreign Intelligence"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-04-07-curing-ai-amnesia.mp3"
audio_duration: 1330
audio_bytes: 15966387
original_url: "https://amicusai.substack.com/p/curing-ai-amnesia"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/c56e5e32-63cc-4af7-b672-5b3d8b04-7d38a81479f7.png" alt="" loading="lazy" decoding="async">
</figure>

<p>NeurIPS 2025 Poster </p>

<h2>Commentary</h2>

<p>This paper is the second in the two papers that have hit the news recently on Google advancements. As mentioned about the first paper, I met the author at a Stanford conference, oddly, a conference on AI and markets. This paper, rather, is tilted towards fundamental architecture and learning, a sort of high-impact ICLR-style paper (though misfit to NeuRIPS?). </p>

<p>The thrust of this paper converges with the direction that the training recipe, including the optimizers, is really what makes the model. It phrases the model as memory and learning process, which is the acquisition of new memories. And, of course, that must include the optimizer. It frames the transformer architecture as an instantly learning module and the standard feedforward network with frozen weights as a module with an update frequency of infinity, meaning it never updates. </p>

<p>Using this sort of holistic view, they suggest a new design for a learning module that can automatically and smoothly transform fast frequency learning to propagate deeper into the slower updating memory modules. </p>

<p>One gripe about this paper is it seems to handwave over all the neural engineering that has worked so well in architecture. And this deep dive, at least, did not go into many of the metrics I would suggest that their optimizer or learning scheme clearly surpasses. </p>

<p>It appears to be a vital contribution, however, without more clear disclosure, it’s difficult to say and judge its impact. Scanning the paper for figures, it seems like they have one on the hope gradient learning module that they propose for the needle in the haystack benchmark, which is, in my experience, a sort of artificial type of benchmark, but then they also have some common sense reasoning, where they show some sort of like more variable results. </p>

<p>So it doesn’t seem to be necessarily a slam dunk. And so the NotebookLM podcast seems to completely miss on this or not be as detailed on the numerical results. This is a criticism of one of my Stanford professor friends, so it bears out in this page. And I responded that if I didn’t find results, I would just read the paper. So that is always the solution for this.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">22:10</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-04-07-curing-ai-amnesia.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-04-07-curing-ai-amnesia.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">22:10 listen · 184 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“So to start off this deep dive, I want you to think about a quote from Albert Einstein. He uh he supposedly said, “We cannot solve our problems with the same thinking we used when we created them.”</p>
    <p>Right. Yeah. That’s a classic one.</p>
    <p>Yeah. And it perfectly sets the stage for what we have for you today because imagine you’re having this like brilliantly deep conversation with a friend. They’re super insightful. They reference all these complex historical events. They solve a math problem for you.</p>
    <p>Maybe they even throw in a really great joke.</p>
    <p>Exactly. But then the second you blink, they just completely forget who you are. They forget what year it is and literally every single thing you just talked about.</p>
    <p>It’s just a total blank slate,</p>
    <p>right? A total wipe. And the crazy thing is that is exactly how the world’s most advanced artificial intelligence operates right now.</p>
    <p>Yeah, it really is.</p>
    <p>So our mission for you today as you join us on this deep dive is to unpack this massive, honestly paradigmshifting paper. It’s from Google research in Columbia University and it’s called Nest. learning the illusion of deep learning architectures.</p>
    <p>It’s quite a title.</p>
    <p>It is. And it basically suggests that everything we thought we knew about building AI is well fundamentally flawed.</p>
    <p>Yeah. The whole premise is definitely a shock to the system. I mean, despite the undeniable success of large language models or LLMs, they suffer from this fatal flaw that’s built right into their foundational design.</p>
    <p>They’re essentially frozen in time.</p>
    <p>Exactly. Frozen. So, what we’re really exploring today is how this nested learning framework or NL proposes an entirely new mathematical lens for neural networks</p>
    <p>which is desperately needed</p>
    <p>right it strips away all that rigid complexity we’ve built up over the last decade and what’s really cool is it draws inspiration directly from human brain waves to create AI that can continually learn without constantly forgetting everything you just experienced</p>
    <p>okay so to understand how they plan to fix this we need to first look at the specific neurological condition the researchers use to like diagnose current AI because it frames the whole problem perfectly.</p>
    <p>Yeah, it really does. So, the researchers compare current LLMs to human patients suffering from a condition called anterior amnesia,</p>
    <p>right? Which they connect back to that famous study, right?</p>
    <p>Yeah. The landmark 1957 medical study by William Beer Scoville. So, in cases of ant-grade amnesia, which is often caused by severe trauma to the hippocampus, a person basically loses the ability to form new long-term memories after the initial event.</p>
    <p>So, everything from before the trauma is fine.</p>
    <p>Exactly. Their past memories, everything leading up to the trauma remains perfectly intact. But their present experiences just fade almost the instant they happen. They are essentially permanently trapped in the immediate present.</p>
    <p>And when you look at how a modern LM operates, I mean, the moment it finishes its massive pre-training phase on those thousands of GPUs, it essentially under goes that exact same trauma.</p>
    <p>That’s the perfect way to look at it. The model is locked,</p>
    <p>right? The core weights, like the actual parameters that define what the AI fundamentally knows they cannot form new long-term memories anymore. From that point on, it relies entirely on its short-term memory,</p>
    <p>which in AI terms is just the context window.</p>
    <p>Exactly. So, current AI is like this brilliant friend who gets hit on the head every single night. They wake up only knowing everything up to the year, say 2023.</p>
    <p>Yeah. Their cuto off date,</p>
    <p>right? And they have to use this giant stack of sticky notes, their context window, just to figure out how to interact with you today. And the moment you clear the chat, the sticky notes go in the trash. The context window is wiped and the AI forgets you ever even existed.</p>
    <p>It’s kind of tragic when you put it like that.</p>
    <p>It is. And the paper argues that if we want artificial intelligence to reach that next level, we just cannot rely on this artificial split between static long-term memory and this fleeting short-term context. We have to look at the human brain’s blueprint,</p>
    <p>starting with neuroplasticity. But wait, let me push back a bit because the human brain is heavily specialized, isn’t it? Like we have the visual cortex for seeing, the motor cortex for movement. That sounds an awful lot like the specialized Frankenstein monster modules we build in AI.</p>
    <p>It does look heavily specialized on the macro level, sure, but at the micro level, the brain actually relies on a highly uniform and totally reusable structure.</p>
    <p>Okay, how so?</p>
    <p>Well, the researchers highlight these incredible realworld medical cases to prove this. Specifically, they point to a procedure called a Hemispherectomy.</p>
    <p>Oh wow. Yeah, that’s intense.</p>
    <p>It’s radical.</p>
    <p>It’s a surgery where children suffering from severe untreatable seizures literally have up to half of their physical brain removed.</p>
    <p>Half their brain just gone.</p>
    <p>Gone. But what happens next is just astounding. The remaining half of the brain will reorganize its own neural networks to take over the functions of the missing tissue.</p>
    <p>Wait, really?</p>
    <p>Yeah. The children can often grow up to function completely normally</p>
    <p>because the underlying biological hardware is uniform. enough that the surviving tissue can just be reprogrammed. It handles entirely different tasks.</p>
    <p>Exactly the point the paper makes. The brain doesn’t have these rigid unchangeable dedicated hardware modules. And the second biological feature they highlight is multi-time scale processing.</p>
    <p>Right. Brain waves.</p>
    <p>Yes. The brain doesn’t have one centralized clock ticking away updating every single neuron at the exact same speed. Yeah.</p>
    <p>It processes the world at different frequencies.</p>
    <p>So how does that work in practice?</p>
    <p>Well, you have extremely fast gamma waves running at about 30 to 150 hertz. These handle your immediate sensory processing, the quick transient calculations you need to say catch a falling glass.</p>
    <p>Okay, the fast stuff,</p>
    <p>right? But simultaneously, you have slow delta and theta waves running at just.5 to 8 hertz. And these govern deep foundational long-term memory consolidation</p>
    <p>which usually happens while you sleep. Right.</p>
    <p>Exactly.</p>
    <p>So if the human brain achieves continuous learning through this highly uniform structure that’s just operating at multiple frequencies. Why are modern AI architectures built like these Frankenstein monsters? I mean, we have Softmax attention heads dynamically weighing tokens. We have MLPS acting as static feed forward networks, recurrent modules doing their own thing.</p>
    <p>It’s a mess.</p>
    <p>Yeah, it seems like we took the exact opposite approach to nature.</p>
    <p>Well, if you look at the surface, we definitely did. But this leads directly to the core and honestly arguably the most controversial thesis of this Google and Colombia paper.</p>
    <p>Oh, this is the good part. Right. That heterogeneity you just described, the idea that we have stitched together all these different specialized modules. Yeah.</p>
    <p>It’s a complete mathematical illusion.</p>
    <p>An illusion. You’re saying these distinct components aren’t actually different at all.</p>
    <p>Under the nested learning perspective, no, they’re not. When you look at softmax attention or a modern recurrent neural network or a multi-layer perceptron and MLP, they appear completely different in code</p>
    <p>and in function.</p>
    <p>And in function. Yeah. But fundamentally, they are are uniform. The paper proves mathematically that they are all just simple feed forward networks. The only actual difference between them is the frequency at which their parameters update.</p>
    <p>Okay. I’m going to need you to walk us through the math on that because an attention mechanism which actively decides which words in a sentence are the most important on the fly. That does not seem remotely similar to a standard feed forward layer that just pushes numbers through frozen static weights.</p>
    <p>I know it sounds crazy, but the paper breaks this down by comparing a standard transformer block to what they call an ADO transformer blocker.</p>
    <p>Okay,</p>
    <p>in a standard transformer, the attention mechanism is highly dynamic, right? It generates new weights, essentially a new structural connection for every single token in your sequence.</p>
    <p>Yeah, that makes sense.</p>
    <p>Because it is generating these weights on the fly instantly for every single input, its update frequency is effectively infinity.</p>
    <p>Oh wow. So, it’s adapting at the maximum possible speed.</p>
    <p>Right? Now, look at the MLP, the standard feed forward layer in that exact same block. M</p>
    <p>during inference when you are actually chatting with the AI those weights do not change at all. They are completely frozen.</p>
    <p>So their update frequency is literally zero.</p>
    <p>Exactly. The researchers show that a linear attention mechanism and an MLP are the exact same underlying mathematical structure.</p>
    <p>Like really the exact same.</p>
    <p>Yes. The attention module is just a feed forward network updating infinitely fast and the MLP is a feed forward network updating at a speed of zero.</p>
    <p>Okay. Let’s unpack this. So the architecture isn’t a bunch of different specialized engines stitched together. It’s really just a series of identical processors,</p>
    <p>right?</p>
    <p>And some of them are overclocked to update instantly with every word I type, giving the illusion of dynamic attention, while others are frozen solid acting as static storage.</p>
    <p>You got it.</p>
    <p>It’s all just nested boxes of gradient flows operating at different speeds.</p>
    <p>That is the nested learning framework in a nutshell. And you know, once you accept the architecture is uniform like that,</p>
    <p>it forces us to completely redefine what pre-training actually is.</p>
    <p>Oh boy.</p>
    <p>Yeah, the paper drops a major aha moment here. Under nested learning, mathematically speaking, there is absolutely no boundary between training and testing.</p>
    <p>Wait, no, I have to push back on that. Practically speaking, there’s a massive boundary. I mean, AI companies spend hundreds of millions of dollars on compute clusters just to run the pre-training phase. And once that’s done, inference the testing phase where we actually use the model is cheap enough to run on a laptop. How can the paper claim those two phases are the same thing? Okay, economically yes, there is a boundary obviously, but mathematically from the perspective of the neural network itself, the boundary is totally artificial. We created it.</p>
    <p>We did.</p>
    <p>Yeah, we artificially decide to freeze the lowest frequency layers just to save on compute costs and to prevent the model from becoming unstable. The paper argues that pre-training is just a form of incontext learning with an ultra-large context length.</p>
    <p>So, we’re just feeding it the whole internet at once.</p>
    <p>Exactly. You’re running a giant sequence of data to update a very slow spinning memory block.</p>
    <p>Then humans arbitrarily decide to hit the pause button, lock the weights and we just call that inference.</p>
    <p>Mind blown. Okay. So if the architecture is just nested optimization problems spinning at different speeds and there is no distinct learning phase versus testing phase, what exactly is happening inside those networks when they learn?</p>
    <p>Well, the researchers actually turn to neurosychology literature here to rigidly redefine two concepts we use constantly. ly but frankly rarely defined well memory and learning.</p>
    <p>Okay,</p>
    <p>in this new framework memory is simply a neural update caused by an input period. Anytime a mathematical parameter changes because it observed data a memory is formed.</p>
    <p>And learning on the other hand is the process of acquiring effective memory meaning updates that actually help the system predict the future better.</p>
    <p>Okay. So if we accept that the architecture itself isn’t the problem and that learning is just the acquisition of effective memory then the amnesia of current AI, the reason it forgets must be coming from how we feed information into those parameters.</p>
    <p>Exactly.</p>
    <p>Which forces us to look at the optimizers.</p>
    <p>Yes. And this brings us to one of the most brilliant revelations in the whole paper because historically we have viewed optimizers algorithms like back propagation or atom or SGD with momentum as these purely external tools,</p>
    <p>right? Like they sit outside the model,</p>
    <p>right? We treat the neural network like an engine and the optimiz is like a mechanic standing outside the car with a wrench just tuning the bolts to make the engine run smoother based on its errors.</p>
    <p>But the researchers proved that optimizers are not external mechanics at all. They are actually associative memories embedded within the network itself.</p>
    <p>To understand why, you have to look at what training a neural network actually entails. It’s fundamentally a self-referential compression process.</p>
    <p>Self-reerential.</p>
    <p>Yeah. The network takes an input, it makes a prediction, and then it measures exactly how wrong it was. The paper defined this gap as the local surprise signal or LSS.</p>
    <p>The local surprise signal. I like that.</p>
    <p>It’s very descriptive. The network is essentially memorizing how surprising its own predictions are compared to reality. The optimizer’s entire job is to take the history of all those mistakes, the gradients, and compress them into its own internal parameters.</p>
    <p>Here’s where it gets really interesting for me, because we used to think of the optimizer as the mechanic fixing the engine. Right.</p>
    <p>Right.</p>
    <p>But in nested learning, The optimizer is actually more like a diary inside the car or like an advanced smart suspension system built right into the wheels.</p>
    <p>Oh, that’s a great analogy.</p>
    <p>Thanks. It’s like as you drive, the suspension is constantly logging the terrain. It’s keeping a memory of every single pothole the car hit and automatically adjusting the tension of the shocks in real time so the main engine doesn’t have to work as hard. The optimizer is a nested memory system whose sole job is to remember the landscape of mistakes.</p>
    <p>That is a much more accurate way to Visualize it. For example, the momentum term in an optimizer like Adam, it’s usually taught as just a clever math trick to speed up training, right?</p>
    <p>It pushes the weights in a consistent direction.</p>
    <p>Yeah, that’s how I learned it.</p>
    <p>But under the nested learning lens, momentum is a literal memory module. It is actively storing the recent history of the loss landscape to guide the network.</p>
    <p>But wait, if the optimizer is just a memory tracking the history of potholes, doesn’t it run out of space?</p>
    <p>Huh?</p>
    <p>I mean, if you’re driving for a thousand miles, If I want an AI model to continually learn from its users forever, won’t that smart suspension diary just fill up? How does it remember a pothole from a thousand miles ago without overwriting it?</p>
    <p>That is the fundamental roadblock of continuous AI. And you’ve just perfectly described the mechanics of catastrophic forgetting.</p>
    <p>Oh, right. Catastrophic forgetting.</p>
    <p>Yeah. The researchers point out that standard momentum in today’s optimizers acts as a very simple lowass filter. It only has the capacity to remember the very recent past.</p>
    <p>How recent?</p>
    <p>Well, the math in the paper shows that after about 43 update steps, 99% of the older gradient information is completely overwritten and gone.</p>
    <p>Wait, 43 steps? That’s nothing.</p>
    <p>I know. The optimizer itself gets amnesia.</p>
    <p>So, it forgets the global map. It only remembers the last 43 steps of the road, which means it might steer the car right into a cliff it actually learned to avoid a month ago.</p>
    <p>Exactly.</p>
    <p>The model suddenly forgets how to code in Python because it spent the last hour learning to write poetry.</p>
    <p>Precisely. It loses the global view. view of the loss landscape moves the core weights in a destructive direction and totally ruins the foundation.</p>
    <p>So how do we fix it?</p>
    <p>Well, to cure this amnesia, we can’t just unfreeze the model and let it train forever using standard tools. The researchers introduce highly expressive new structures to give the optimizer deep memory management.</p>
    <p>New tools like what?</p>
    <p>They proposed tools like delta gradient descent or DGD and a completely new optimizer called the multiscale momentum muon or m three for short.</p>
    <p>M3. Okay. So, how does M3 map the loss landscape safely without just overwriting the past every 43 steps?</p>
    <p>Instead of a simple moving average that slowly decays and forgets, the M3 optimizer dynamically manages its memory capacity using multiple scales and momentum. And he uses something called orthogonal mapping.</p>
    <p>Wait, orthogonal mapping? Just so everyone visualizing this can follow along, are we talking about plotting new memories on intersecting perpendicular axes in highdimensional geometry like So they physically don’t overlap and overwrite each other.</p>
    <p>That is exactly what they’re doing. It’s brilliant. In standard neural networks, you suffer from interference. If you learn task A and then try to learn task B using the exact same weights, the new math just overwrites the old math</p>
    <p>because they’re in the same space,</p>
    <p>right? Orthogonal mapping essentially finds a completely new geometric plane to write the new information on, ensuring that it is mathematically perpendicular to the old information.</p>
    <p>And because the paths don’t cross, The knowledge doesn’t interfere.</p>
    <p>Exactly. The M3 optimizer uses this technique to build a much deeper, vastly more intelligent map of the global lost landscape. It allows the network to navigate completely new data without erasing the safe paths it already discovered.</p>
    <p>Okay. So, if we give the optimizer this deeper orthogonal memory so it doesn’t get lost, how does that translate to the actual architecture of the AI?</p>
    <p>This is where it all comes together.</p>
    <p>Because if we want to cure the amnesia completely and never freeze the model and just let it chat with users all day. How do we structure the network so the immediate context doesn’t eventually wash away the deep foundational knowledge?</p>
    <p>This is where everything culminates in the ultimate architectural solution proposed by the paper. It’s called the continuum memory system or CMS.</p>
    <p>The continuum memory system. I’m not going to lie, it sounds like a piece of technology from a sci-fi novel.</p>
    <p>It totally does, but its mechanics are beautifully grounded in the biology we discussed earlier.</p>
    <p>The brain waves.</p>
    <p>Yes. Remember the fast gamma waves processing the immediate moment. and the slow delta waves consolidating long-term memory.</p>
    <p>Right?</p>
    <p>CMS implements that exact biological philosophy mathematically. Instead of a rigid binary where you have a short-term context window on one side and completely frozen long-term weights on the other, CMS creates a continuous chain of network blocks and each one updates at different frequencies.</p>
    <p>So, it’s breaking the illusion. It’s taking those nested feed forward networks we talked about and intentionally setting their speeds.</p>
    <p>Exactly. You designed a highfrequency block that updates rapidly. This block handles the immediate conversation, taking in your prompts and adjusting its weights instantly. It acts like your short-term context.</p>
    <p>Okay.</p>
    <p>Then you have medium frequency blocks that update maybe every few thousand steps. Finally, you have ultra low frequency blocks that update very rarely, consolidating the deep foundational knowledge of the entire system.</p>
    <p>But wait, if that high frequency layer is updating instantly, it’s going to run out of capacity really fast, right? When it has to learn something new from our immediate conversation and it overwrites a piece of knowledge it learned just 5 minutes ago, where does that old knowledge go?</p>
    <p>This is the absolute genius of the gradient flows in the continuum memory system because of how the levels are mathematically connected. Knowledge flows downwards like a waterfall.</p>
    <p>A water.</p>
    <p>Yeah. If a highfrequency fast updating layer learns a valuable piece of information but eventually needs to forget it to make room for newer context, that knowledge is not permanently lost. The systems architecture ensures that the forgotten knowledge has already been systematically transferred and stored in a lower frequency slower updating layer.</p>
    <p>Wow. So it’s like an automated self-backing up system. The fast layers catch the chaotic immediate conversation. They extract the signal from the noise and then they just pass the fundamental shifts in knowledge down to the slow layers for permanent consolidation.</p>
    <p>Exactly.</p>
    <p>It creates this beautiful loop where forgotten fast knowledge circles back as deep intuition over time.</p>
    <p>It really is. Beautiful. And this entire framework, the multi-frequency architecture of CMS combined with the deep orthogonal mapping of the M3 optimizer, it all culminates in what the researchers named hope.</p>
    <p>They actually named their module hope.</p>
    <p>They did. Hope is their proposed continual learning module. It represents a fully self-reerential learning system.</p>
    <p>Self-reerential meaning it looks at itself,</p>
    <p>right? The hope module doesn’t just passively ingest data and wait for a human engineer to trigger some update algorithm. By merging these technologies, Hope actually learns how to modify itself.</p>
    <p>Wait, really?</p>
    <p>Yes. It generates its own values. It computes its own local surprise signals and it triggers its own update algorithms right there in the context. It manages its own fast and slow memories dynamically. It continuously adapts without anyone ever having to hit stop on a training phase.</p>
    <p>So, what does this all mean for you listener navigating a world increasingly run by these LLMs? It means we are looking at the death of the static AI.</p>
    <p>We really are</p>
    <p>no more training. phase versus testing phase. The era of models locked in the year 2023, relying on a fragile stack of sticky notes to remember who you are is ending.</p>
    <p>Good riddance.</p>
    <p>Yeah. Because by giving the AI its own mathematical brain waves, fast updates for immediate chat, slow orthogonal updates for core foundational knowledge, we get an AI that actually experiences time. It learns continually, adapting every single second to new information just like we do.</p>
    <p>It’s a profound shift in computer science. Nested learning reduces what we previously thought was a chaotic unexplainable mess of different architectures into a single elegant system of multi-time scale memories. Everything is just an associative memory learning to compress its experience of the world at a different speed.</p>
    <p>I mean, I want to thank you for guiding us through the intricate mathematics and the biological inspirations behind this Google research in Colombia paper. Nested learning truly does shatter the illusion of complex architectures, reducing them to an elegant system.</p>
    <p>It has been a pleasure. It completely reframes our approach to machine learning, you know, moving us from static databases to living systems.</p>
    <p>Absolutely. And as we wrap up today’s deep dive, I want to leave you, the listener, with a final lingering thought to maul over, it’s essentially the ship of thesis problem, but applied to artificial intelligence.</p>
    <p>Oh, interesting.</p>
    <p>Yeah, think about it. If we truly start deploying these neural modules that never stop training, where there is no test time, only a continuous stream of memory consolidation flowing from fast layers to slow layers, At what point does the AI you interacted with yesterday become an entirely different entity tomorrow?</p>
    <p>That’s a great question,</p>
    <p>right? If the model is constantly selfmodifying its own core memories based on every single interaction, every single input and every surprise it encounters, how will we ever reliably test what it truly knows at any given second? We started by comparing our current AI to a friend with antoggrade amnesia, waking up every day trapped in the present. But if we cure that amnesia and that friend never stops changing, growing, and rewriting their own internal architecture. Who exactly are we talking to? Thank you for joining us on this deep dive. Keep questioning the systems being built around you, and we’ll see you next time.”</p>
  </div>
</details>
