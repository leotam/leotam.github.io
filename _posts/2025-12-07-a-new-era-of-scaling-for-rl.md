---
layout: post
title: "A New Era of Scaling for RL?"
subtitle: "The best way to predict the future is to create it. The second best way is to grok the top papers"
date: 2025-12-07 17:27:15 +0000
permalink: /p/a-new-era-of-scaling-for-rl/
description: "The best way to predict the future is to create it. The second best way is to grok the top papers"
image: "/assets/substack/images/1d1f9d87-15bf-4634-b0fc-784c123e-7eb0f52d1826.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-07-a-new-era-of-scaling-for-rl.mp3"
audio_duration: 697
audio_bytes: 8361620
original_url: "https://amicusai.substack.com/p/a-new-era-of-scaling-for-rl"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<p>The Art of Scaling Reinforcement Learning for LLMs, ICLR 2026 in submission. <strong>Devvrit Khatri²*†, Lovish Madaan¹*³, Rishabh Tiwari⁴†, Rachit Bansal⁵†, Sai Surya Duvvuri²†, Manzil Zaheer¹†, Inderjit S. Dhillon², David Brandfonbrener¹, Rishabh Agarwal⁶†</strong></p>

<p>¹Meta, ²UT Austin, ³UCL, ⁴UC Berkeley, ⁵Harvard University, ⁶Periodic Labs<br>*Equal contribution, †Work done at Meta</p>

<h2>Commentary</h2>

<p>This paper comes to us courtesy of the Dwarkesh podcast, specifically the episode with Ilya Sutskever. Dwarkesh flashes this paper as one of the new things coming. Luckily, our time to grok is rapid with the power of NotebookLM. The continuation here is building on the original Chinchilla scaling laws paper that kicked off all of this scaling madness creating GPT-3 in the first place. This time Meta wants to do something similar for reinforcement learning. However, there is a disconnect here because if Meta has really distilled the recipe for scaling reinforcement learning, which they call ScaleRL, then how come they are not leading any of the benchmarks? </p>

<p>First though, they claim that their recipe ScaleRL is better than DPO or GRPO, which are Stanford and DeepSeek recipes for getting better results from the RL phase of training LLMs. Even with this distilled method (they add a few tricks on the training side in terms of data recipes), Meta hasn’t reached the performance of other private companies. Private companies haven’t disclosed the full span of their data recipes (according to private conversations with knowledgeable engineers). And that is the secret sauce. That is why there still exists a gap for Meta AI from some of the top frontier models. The second point is, we read other papers later where there are specific methods, for instance, to reduce sycophancy. And so it’s not enough just to have one good RL policy. This sharper spear needs to be pointed at the correct direction to improve the model in the long run. Without further ado, the paper is worth enjoying, if only as a benediction for the 400k GPU hours burned.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">11:37</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-07-a-new-era-of-scaling-for-rl.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-07-a-new-era-of-scaling-for-rl.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">11:37 listen · 95 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. Today we are on a critical mission really. We’re going to try and get a shortcut and understanding of what it actually takes to train our most advanced large language models. And we’re going to focus on uh what is probably the most expensive and least understood phase reinforcement learning or RL.</p>
    <p>It’s a topic we just have to cover. Yeah.</p>
    <p>Because RL is the process that takes a pre-trained model and turns it into something</p>
    <p>well</p>
    <p>something genuinely useful.</p>
    <p>So pre-training builds the foundation. Exactly. It builds the language understanding. But RL training, that’s what unlocks the abilities we see today. Things like agentic behaviors,</p>
    <p>complex reasoning,</p>
    <p>you know, really specialized performance,</p>
    <p>and the computational scale is just, it’s staggering. We’ve seen these numbers, but they’re worth repeating. Our sources point out models like DeepSeek R1 used 100,000 H800 GPU hours just for its RL phase.</p>
    <p>And an investment like that, it just demands efficiency. But that, well, that brings us to the core problem, doesn’t it?</p>
    <p>It does.</p>
    <p>Right now, Scaling RL is frankly more art than science.</p>
    <p>If you look at pre-training, there are established scaling laws. We sort of know what to expect,</p>
    <p>right? More data, more compute, you get predictably better results.</p>
    <p>But RL, it’s the wild west. It just lacks those predictive methodologies,</p>
    <p>which means you’re basically forced into this incredibly expensive trial and error. You have to run these massive experiments just to figure out which loss function or which data curriculum is actually going to work when you scale it up. Precisely. And this is why this study we’re looking at is so important. They just decided to stop flying blind.</p>
    <p>They invested 400,000 GPU hours. That’s four times the budget of that final DeepSeek run just to systematically figure this out.</p>
    <p>And what came out of it?</p>
    <p>The first open large compute predictive framework and a best practice recipe they’ve named scale RL.</p>
    <p>Okay, so let’s unpack that framework. If you want to make RL predictable, you need new metrics, right? You need a new way to measure this. How do they do it?</p>
    <p>They borrowed an idea from scaling loss modeling performance with a sigmoid like curve. Think of it as an S-curve. It predicts reward gain versus the total compute you put in.</p>
    <p>And the key idea is that performance doesn’t just go up forever.</p>
    <p>It always eventually saturates. It flattens out.</p>
    <p>So this curve, it’s defined by a couple of key numbers that become this new language for RL scalability. Tell us about them.</p>
    <p>The first one is the asymptotic reward gain. A is the hard ceiling. It’s the maximum possible performance your method can ever achieve no matter how much compute you throw at it.</p>
    <p>So that’s like the fundamental potential of the algorithm itself.</p>
    <p>That’s it. Then the second parameter is B, the scaling exponent. B is all about compute efficiency. It tells you how fast your method climbs the curve to reach that ceiling A.</p>
    <p>a high B means you get results quickly.</p>
    <p>You get a huge bang for your buck early on. Yes,</p>
    <p>I see the utility here immediately. If you can fit this curve using data from just the first part of a training run, you can predict the future.</p>
    <p>You can extrapolate the final ceiling A and the efficiency B without having to burn 100,000 hours just to find out your method hits a wall.</p>
    <p>It’s a total gamechanger for strategy. It turns this massive expensive physical process into a more cost-effective modeling problem.</p>
    <p>That’s the whole idea.</p>
    <p>So, let’s get to the findings from this huge 400,000 GPU hour study. What were the big revelations when they started applying these A and B parameters to existing methods, the aha moments.</p>
    <p>Well, the first big one was that the performance ceiling a is not universal that kind of contradicts an old hypothesis that any good RL method would eventually reach the same peak.</p>
    <p>They don’t</p>
    <p>they don’t they found that fundamental choices like which loss function you use or even your batch size set different hard limits on performance.</p>
    <p>That’s a huge insight. It means the algorithm you bet on isn’t just about speed. It’s about deciding if you’re building something that can reach the top floor or something that’s structurally limited to the ground. ground floor.</p>
    <p>Exactly. And that leads right into their second finding, which is a classic bitter lesson in action. Methods that look amazing at small scale,</p>
    <p>the ones with a really high B value,</p>
    <p>right? They shoot up the curve fast,</p>
    <p>right?</p>
    <p>But they can be ultimately worse in the long run because their performance ceiling, their A, is just fundamentally lower.</p>
    <p>So all this time optimizing for efficiency on small test beds might have been wasted on algorithms that were just destined to plateau early.</p>
    <p>It’s a profoundly expensive lesson. When they compared their new recipe Scale RL against popular ones like Deep Seeks GRPO or Qwen’s DPO. Scale RL had a much higher potential ceiling. It was fitted to reach an A of 61 which was significantly higher.</p>
    <p>And what about that third big observation? It challenged a lot of the common wisdom, didn’t it?</p>
    <p>It really did. You know how researchers often throw the kitchen sink at RL training? All sorts of tricks. Loss aggregation, data curricula, special normalization,</p>
    <p>right? Trying to squeeze out every last drop of performance.</p>
    <p>Well, the study showed most of those tricks only adjusted the compute efficiency, the B parameter. They made training faster, but they didn’t actually raise the ceiling. A</p>
    <p>so tons of effort spent on optimizing for speed when the real bottleneck was structural potential.</p>
    <p>That’s the vital distinction. It tells us where to focus our energy. First, make the decisions that raise A. Then you can optimize B to save on costs.</p>
    <p>Okay, let’s dive into the scale RL recipe itself. What were those critical A modulating decisions they made? To get that superior performance ceiling,</p>
    <p>there are three we really need to focus on. First is the architecture. They use an asynchronous RL setup called pipeliner RL-K specifically with K8 generators.</p>
    <p>Okay. Can you quickly break that down? DPO is usually asynchronous anyway, right?</p>
    <p>It is, but this is architecturally different. In standard setup, the generator that collects data and the trainer that computes the update, they often end up waiting for each other. There’s a lot of idle time</p>
    <p>and pipeline fixes that.</p>
    <p>It decouples them. It’s a streaming setup. The generators just continuously push samples which keeps the trainer busy and the whole process closer to true on policy training. This boosts both efficiency B and crucially lifts the asymptote A.</p>
    <p>Got it. A smarter architecture. What was the second critical choice? The loss function.</p>
    <p>That’s right. They chose something called CISPO which is a truncated important sampling RL loss. They tested it against the others DIPO and GRPO and found CISPO led to a substantial a higher asymptotic pass rate. A</p>
    <p>and why CISPO specifically?</p>
    <p>Stability. It came down to stability. DPO and GRPO were just incredibly sensitive to one of their hyperparameters. If you got it wrong, the old training could just fall apart.</p>
    <p>Not what you want when you’re 50,000 GPU hours in.</p>
    <p>Absolutely not. CISPO was robust. It was stable. That makes it the practical choice for these marathon training runs.</p>
    <p>Okay. So, a better architecture, a more stable loss function. What was the third and maybe most surprising decision that raised that performance ceiling? This one is really in the weeds, but it’s critical. Numerical precision. They found that using FP32 precision, but only for the LLM logits,</p>
    <p>the raw outputs at the very end of the model.</p>
    <p>Yes, just doing that dramatically improved the asymptotic performance. It jumped from an A of 52 to 61 in their key experiments.</p>
    <p>Wait, hold on. We’re in an era where everything is optimized for speed with FP16 or BFloat 16. And you’re telling me just switching the precision on that very last layer makes such an enormous difference? to the model’s ultimate potential. Why?</p>
    <p>It seems counterintuitive, I know, but it really speaks to how sensitive RL is. The important sampling ratio, which is core to these algorithms, compares probabilities. When you use lower precision, you get tiny numerical mismatches between what the generator calculates and what the trainer calculates. RL training is just exquisitely sensitive to that noise. Forcing FP32 right at that point cleans it up, stabilizes the whole process, and successfully lifts the ceiling.</p>
    <p>That is a detail I think most people would have missed entirely. Amazing. Okay, so those three decisions set the potential. What about the efficiency side? The B parameter,</p>
    <p>right? Scaler RL is a full recipe. They also integrated several components to boost efficiency. They use things like prompt level loss aggregation and batch level advantage normalization. But two data filtering steps were really key.</p>
    <p>Okay,</p>
    <p>the first is zero variance filtering. It just means you skip training on any prompt where all the answers get the same reward</p>
    <p>because there’s no learning signal. If all the answers are equally good or bad, the gradient is flat.</p>
    <p>You got it. Skip it.</p>
    <p>The second is called no positive resampling. This is a data curriculum where once the model masters a task, say it gets a pass rate of 90% or more, that task is permanently removed.</p>
    <p>So you’re constantly forcing the model to work on things it still finds difficult.</p>
    <p>Exactly. It keeps the compute focused, which dramatically boosts efficiency.</p>
    <p>So that’s the recipe. Structural decisions for A, efficiency decisions for B. Now for the big one, the rubber meets the road. Did the framework actually predict future performance in their final 100,000 GPU hour run.</p>
    <p>It did unequivocally. They fitted the scaling curve using only the data from the first half of the run up to 50,000 GPU hours. And that extrapolated curve almost perfectly predicted the final performance point at 100,000 hours.</p>
    <p>Wow. So it works. The predictive power is real.</p>
    <p>It’s real. And it held up when they scaled across other dimensions too.</p>
    <p>Like what?</p>
    <p>Like generation length. When they made the task hard by requiring much longer generated answers from 14,000 tokens up to 32,000</p>
    <p>progress would slow down. Right.</p>
    <p>Exactly. A lower B value. But the key insight was that the fitted asymtoic ceiling A reliably went up. It tells you that harder tasks are a trade-off. You pay more compute upfront, but your reward is a higher potential performance in the end.</p>
    <p>It’s training for a marathon, not a sprint. Great analogy. What about batch size?</p>
    <p>Same predictable story. Larger batch sizes like 2048 reliably improve the ceiling a and made training more stable. They saw that smaller batch runs which might look fine at the start would stagnate and hit a lower ceiling later on.</p>
    <p>And this recipe isn’t just for one type of model either.</p>
    <p>Correct. They applied it to a larger mixture of experts model and it showed the exact same predictable scaling and stability. The principles are robust.</p>
    <p>So what’s the big takeaway here? What does this all mean?</p>
    <p>It means we’re moving from art to engineering. This framework gives the whole field a principled way to move forward. The crucial finding is understanding that hierarchy of decisions, the architecture, the loss function, the numerical precision. Those are the real levers because they control the performance ceiling. A</p>
    <p>while everything else, the filtering, the curricula, that’s all important for managing costs, for modulating the speed to get to that ceiling.</p>
    <p>Precisely. They’ve built a recipe that’s not just efficient, but can scale to these massive compute budgets without breaking down, which is something that plagues so many other RL methods.</p>
    <p>An incredible synthesis of some very dense material. Thank you for walking us through this. It really gives us a map to understand what works and more importantly why it scales.</p>
    <p>My pleasure. And as you the listener think of the power of this predictive framework, let leave you with one final provocative thought. This whole study was about optimizing for accuracy on a held out data set from the same distribution in distribution and scalar arrow is fantastic at that. But the open frontier is this. How can we ever fully characterize and more importantly guarantee that these RL techniques will transfer their benefits to completely unseen far out of distribution tasks. That’s the real challenge for tomorrow.”</p>
  </div>
</details>
