---
layout: post
title: "Why Your Speech Dictation Keeps Failing (And the AI Breakthrough That Fixes It)"
subtitle: "The best way to predict the future is to create it. The second best way is to grok the top papers"
date: 2025-12-14 14:38:38 +0000
permalink: /p/why-your-speech-dictation-keeps-failing/
description: "The best way to predict the future is to create it. The second best way is to grok the top papers"
image: "/assets/substack/images/0a6c03de-d715-4da1-9a77-1d2b07c3-a686933b62d1.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-14-why-your-speech-dictation-keeps-failing.mp3"
audio_duration: 905
audio_bytes: 10856209
original_url: "https://amicusai.substack.com/p/why-your-speech-dictation-keeps-failing"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<p>ICLR 2026 in review, and according to papercopilot, it is one of the top-ranked papers by peer review scores:</p>

<figure class="post-figure">
  <img src="/assets/substack/images/4a5f6e59-179f-4dfa-a698-b8289748-4ec2fff3859b.png" alt="" loading="lazy" decoding="async">
</figure>

<p>But it’s probably similar to the guys that did the USR 1.0:</p>

<figure class="post-figure">
  <img src="/assets/substack/images/6e8b287b-1ee1-4b73-a567-85aefa70-c108fd5f8ae8.png" alt="" loading="lazy" decoding="async">
</figure>

<p>Oops did I break the double-blind review? Leave a comment. I’m not a peer reviewer here anyways, but yes, searching is verboten.</p>

<h2>Commentary</h2>

<p>This paper draws from a long history of speech recognition to CTC models which date back to at least 2014 where Baidu was really leaning into them. They never really fully delivered on their promise of usable speech recognition for most people. It still required super annoying word correction in every sentence. Nowadays, there are some systems that reach what we would normally think of  as “dictating to a transcriber” level of use. My unofficial ranking would be OpenAI as the best, then Google, then Apple, then Perplexity. I would say only Perplexity has one of those errors where it just starts repeating the same word over and over again, as mentioned in the transcript. Do you agree or disagree?</p>

<p>This framework is even further than just speech recognition. It also connects to the audio visual component where if you’re having someone who has some sort of sound generation impairment, this can meet them halfway. It’s a very inclusive work for accessibility. It has some clever engineering and it merges connectionist, CTC, and autoregressive, the more transformer type of models, and mitigates the trade-offs for both of the models. It reaches an error rate of  0.9%, which any less is just going to be a cherry on top for users. It does raise the question, what sort of innovations are in private companies and not public since the quality across companies differs widely.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">15:05</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-14-why-your-speech-dictation-keeps-failing.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-14-why-your-speech-dictation-keeps-failing.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">15:05 listen · 114 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome to the Deep Dive, the show that’s well all about your needs. We take a complex pile of research and pull out the core insights you need fast.</p>
    <p>And today we are really getting into some deep engineering. It’s a breakthrough in multimodal AI.</p>
    <p>We’re talking about unified speech recognition or USR 2.0. The sources you sent over are fascinating. They tackle how researchers finally built one single super efficient model to handle what you might call the trinity of speech recognition tasks.</p>
    <p>That’s a good way to put it. The trinity of Absolutely key,</p>
    <p>right? Because you need a model that can handle audio only speech recognition. That’s AFR.</p>
    <p>Then you need to read lips, visual speech recognition or VSSR. And then the most powerful of all, combine them for audiovisual speech recognition, AVSR.</p>
    <p>Exactly. The whole goal is just one model that works perfectly whether you’re in a quiet room or trying to understand someone on a really noisy, muffled video call.</p>
    <p>So our mission today is to figure out how this new USR 2.0 architecture is such a huge leap from its predecessor USR 1.0.</p>
    <p>Well, USR 1.0 was a fantastic concept. I mean, a semi-supervised framework using tons of unlabeled data to teach itself. It even got state-of-the-art results. But, and this is the big butt, only in distribution.</p>
    <p>So, only in perfect lab conditions</p>
    <p>pretty much</p>
    <p>because the sources make it really clear, USR 1.0 just failed the stress test. It was way too slow to train and um it was just too fragile when it saw real world data. The stuff the paper falls out of distribution data.</p>
    <p>So yeah, those are the two bottlenecks we really need to get into the speed and the fragility.</p>
    <p>Let’s start with the slowness, the computational cost. The original USR 1.0 had two main prediction paths running at the same time. Right.</p>
    <p>That’s right. The first was the connectionist temporal classification branch. We can just call it CTC. And the second was an attention-based decoding branch.</p>
    <p>Okay. So for anyone listening who maybe hasn’t spent years in sequence modeling, let’s break that down. What’s the real difference between CTC and attention? because it feels like that’s the key to this whole thing.</p>
    <p>It is. That’s a great place to start. So, think of CTC as being built for speed and alignment. It’s incredibly efficient because it doesn’t need to know exactly where a word begins or ends in the audio.</p>
    <p>It just finds the sequence.</p>
    <p>It just finds the sequence. It predicts a stream of tokens, collapses them down, and you get your sentence. It’s fast, but maybe a little less sophisticated with the language itself.</p>
    <p>So, CDC is the workhorse. It’s fast and reliable.</p>
    <p>You got it. The attention branch on the other hand is the slow but smarter path. It uses what’s called auto regressive or AR decoding and AR is you know it’s vital for high-</p>
    <p>quality language modeling because it predicts the next word based on all the words that came before it. It builds the sentence piece by piece</p>
    <p>and that’s where the training bottleneck comes in.</p>
    <p>USR 1.0 was trying to teach itself using these pseudo labels and for quality it had to rely on that slow attention branch</p>
    <p>right and AR is sequential. You have to run on a full forward pass through the network for every single word you generate. So a 20-word sentence means 20 separate compute steps one after the other. And this has to happen at every single step of training.</p>
    <p>That sounds painful. Just astronomically inefficient.</p>
    <p>It is. The sources give a comparison that is just it’s really stunning. On a high-end GPU, the fast CTC decoding is about 40 times faster than the slow tokenby token AR decoding.</p>
    <p>40 times. Wow. Okay. So that explains why USR 1.0 was just impossible to scale up for the real world.</p>
    <p>Exactly.</p>
    <p>So that’s the slowness. But what about the fragility? Why did this model that did so well in ideal tests just completely fall apart when you give it a longer sentence or some background noise?</p>
    <p>Well, that brittleness came from two flaws that were really deeply connected. The first is just a general weakness of attention decoders when you use them greedily. It’s called cascading errors.</p>
    <p>Okay.</p>
    <p>If the model makes one little mistake early in the sentence, that wrong word gets fed back in and the next prediction is based on that mistake. the error just compounds.</p>
    <p>So, it’s like knocking over the first domino and the whole line just collapses.</p>
    <p>That’s a perfect analogy. And the second flaw, which was even worse, was the training method itself. USR 1.0 used what’s called decoupled supervision.</p>
    <p>Meaning the two branches CTC and attention were trained on their own.</p>
    <p>Yep. So, when the attention branch generated those noisy pseudo labels because of the cascading errors, those bad labels were used to train the student model.</p>
    <p>And the student and teacher models are linked,</p>
    <p>right? through a kind of running average.</p>
    <p>They are the teacher is an exponential moving average or EMA of the student’s weights. It’s like a more stable shadow version of the student. But if the student is constantly learning from the teacher’s mistakes,</p>
    <p>then it becomes a self-reinforcing problem.</p>
    <p>Exactly. A self-reinforcing error loop. The bad labels from the teacher make the student worse, which then makes the teacher worse through the EMA update.</p>
    <p>So, the model is basically just poisoning its own well.</p>
    <p>That’s a great way of putting it, and that’s what made USR 1.0 so vulnerable to longer sentences or unexpected noise, the performance just craters.</p>
    <p>So the design challenge is crystal clear. How do you get the speed and the stability of CTC but combine it with the language smarts of attention without falling back into that slow self-poisoning trap?</p>
    <p>And that is where the genius of USR 2.0 comes in. The whole innovation is this idea called CTC-driven teacher forcing. It’s the one change that basically halves the training time and cures the brittleness.</p>
    <p>Okay, let’s that CTC-driven teacher forcing. It sounds like they’re literally forcing the attention model to follow orders. How does the simple CTC alignment suddenly start guiding the sophisticated attention decoder?</p>
    <p>So instead of the teacher using its own slow sequential AR process, it does something really clever. First, it uses its lightning fast CTC branch to get a rough draft transcription.</p>
    <p>Okay, so it gets a quick aligned sequence of tokens,</p>
    <p>a robust aligned sequence, and then that sequence becomes the input for the attention to Ah, so it’s forced to use the CTC output as its starting point.</p>
    <p>Exactly. And since that whole input sequence is now fixed and known from the start, the attention decoder can generate the entire pseudo label in a single forward pass. No more waiting, no more token by token.</p>
    <p>Wow. Okay. So, it runs the attention decoder at CTC speed. It goes from 40 steps down to one. That solves the speed problem right there.</p>
    <p>It does. And crucially, since the attention pseudo labels now come directly from the CTC pseudo label, They have the same length, the same alignment. This forces the student to predict both at the same time, which tightly couples the two branches. You get integrated supervision, not decoupled.</p>
    <p>But wait, help me out with the quality control here. If the attention output is now just based on a simple greedy CTC output, doesn’t that mean the final sentence might not have great grammar or, you know, global coherence?</p>
    <p>That is such a good question. And yes, you’re right. The paper admits that if you looked at those forced pseudo labels in isolation, they might seem a little clunky or unnatural.</p>
    <p>So why doesn’t that just break everything?</p>
    <p>Because that coherence doesn’t actually matter for pseudo labeling. This is the core insight. The student model is being trained to predict the teacher’s output under the exact same forced conditions.</p>
    <p>Ah, so they’re on the same page. The environment is perfectly matched.</p>
    <p>Perfectly matched. The student just learns a stable mapping from the CTC prefix to the teacher’s prediction. They’ve eliminated the self-generated cascading errors that plagued us. SR 1.0. So you keep the attention model’s power, but you get rid of its fragility.</p>
    <p>So the stable CPC output acts like, I don’t know, like training wheels for the attention decoder. It lets it focus on the mapping without having to worry about its own past mistakes. That makes a lot of sense.</p>
    <p>It creates a really stable training signal. The error loop is finally broken.</p>
    <p>But forcing it like that must introduce that classic machine learning problem, exposure bias. The model trains on a perfect forced sequence. But in the real world, At inference time, it has to rely on its own predictions again. How do they deal with that mismatch?</p>
    <p>They use a really simple but elegant solution, a mixed sampling strategy. They know they can’t just train on the fast method all the time.</p>
    <p>So, they sort of ease the training wheels off every now and then.</p>
    <p>Exactly. During each training step with a 50% probability, they’ll randomly switch between the super-efficient CTC driven mode and the old slow standard AR mode.</p>
    <p>Ah, I see. So, that helps the model learn how to handle its own mistakes and generalize properly when it has to fly solo.</p>
    <p>It does. And the payoff you see from this integrated stable supervision is just enormous, especially in those real world robustness tests.</p>
    <p>Yeah, let’s talk about that. The failure modes of USR 1.0 on long sentences were pretty bad.</p>
    <p>That contrast is just it’s stark. The sources point out that the longest sentence USR 1.0 saw in its labeled training data was only about 155 frames. The second it saw anything longer than that. Performance just plummeted.</p>
    <p>But what happened when they gave it a 600 frame sequence, something four times longer than it was trained for?</p>
    <p>It failed catastrophically. The qualitative examples are really telling. USR 1.0 either just starts emitting huge chunks of what was said or it gets stuck in an infinite repetition loop.</p>
    <p>Right? I’ve seen that the transcript just starts repeating, Sherry says, or the meeting started over and over again. It makes the whole thing useless.</p>
    <p>Completely useless. It shows the decoder just can’t maintain its state over time. But USR2.0 because of its integrated supervision, it stays incredibly stable. It holds that low error rate all the way up to 600 frames</p>
    <p>and it produces complete fluent sentences in those exact same tests.</p>
    <p>Exactly.</p>
    <p>What about noise? I mean, that’s the ultimate real world test. Did they have to train USR 2.0 on a bunch of noisy data to get these results?</p>
    <p>This is the amazing part, right? The noise evaluation which went from 10 dB of signal to noise all the way down to zero. That was a zero shot evaluation.</p>
    <p>So, the models had never seen that kind of Noise augmentation in training?</p>
    <p>Never. It was pure generalization based entirely on the architectural stability. USR 2.0 just blew the old baseline away in those noisy conditions for both audio and audiovisual. It proves that transferring CTC stability to the attention decoder makes the whole model inherently more resilient.</p>
    <p>So tying this back to the speed issue, the whole point of CTC driven forcing was to make training fast. Did they end up sacrificing speed at inference time to get there?</p>
    <p>Nope. They actually improved inference efficiency, too. Because USR 2.0 is so much more stable. It performs way better than USR 1.0, even with a really small beam size during inference.</p>
    <p>And that’s a huge deal for real world use. Small beam sizes mean lower latency, less memory, less compute.</p>
    <p>Right. The sources note that USR 1.0 only starts to catch up to USR 2.0 when you give the old model a massive beam size, which just skyrockets your latency and cost. USR 2.0 is just good to go right out of the box.</p>
    <p>So, you get a model that’s robust, fast, at inference and most importantly fast to train. How much time do they actually save in total?</p>
    <p>Almost two times faster training time. It’s a dual speed up. First, the individual training steps are faster because of the CTC pseudo labels.</p>
    <p>And second,</p>
    <p>second, it converges faster. It just needs fewer training epoch.</p>
    <p>Faster steps and fewer of them. That kind of efficiency is what lets you really scale things up. So, what did that mean for the state-of-the-art results?</p>
    <p>It meant they could train a huge USR2 0 model on about 2500 hours of unlabeled data which would been you know computationally insane with USR 1.0 and that model set new state-of-the-art records across all the unified tasks.</p>
    <p>Okay, give us the numbers. What does SIOD look like with this unified approach?</p>
    <p>With that huge model on the LRS3 benchmark, they hit a word error rate of 17.6% for visual only.9% for audio only and incredible 8% for audio visual.</p>
    <p>And it’s all from one single integrated model. That’s really Impressive.</p>
    <p>It really is.</p>
    <p>All right, let’s shift gears a bit and talk about the societal implications. When these systems get this good and this scalable, what are some of the clear benefits?</p>
    <p>Well, the most obvious one is accessibility. Better ASR helps people with motor impairments or reading difficulties. But the really robust VSSR and AVSR, that’s a game changer for people with severe speech disabilities like aphonia, the inability to make sound.</p>
    <p>Because with good AVSR, you can communicate just by mouthing the words. And the model can figure it out even with a lot of background noise or no sound at all.</p>
    <p>Precisely. And beyond that, the paper also notes the potential for audiovisual forensics. If you can more accurately detect tiny mismatches between what you see and what you hear, it becomes much easier to spot deep fakes or other manipulated media.</p>
    <p>Of course, we have to look at the other side of the coin.</p>
    <p>With this much power, what are the risks that the research itself points out?</p>
    <p>They flag two major concerns. First is the potential for misuse in covert monitoring or mass surveillance. I mean, a model that can transcribe what you’re saying from a video feed, even if the audio is terrible, that’s powerful.</p>
    <p>And the second concern is something we see all the time with big data systems, bias,</p>
    <p>right? Algorithmic bias. The whole system relies on massive unlabeled data sets. If those data sets are imbalanced, if they don’t have enough examples of certain accents or genders or age groups, then the model won’t work as well for those people.</p>
    <p>So, the performance caps for marginalized groups could actually get worse. Even as the overall model gets better.</p>
    <p>That’s the risk. It requires very careful thought about your data sources and how you deploy it.</p>
    <p>It’s the essential trade-off, isn’t it? More power means more responsibility. But it’s clear USR 2.0 is a monumental success architecturally. It solves both the speed and the stability problem.</p>
    <p>It really is the best of both worlds. You’re using CTC’s raw speed and alignment to stabilize the rich, powerful modeling of the attention branch, all through one very clever technique.</p>
    <p>So, let’s leave our listener with a final thought. Something to chew on that goes beyond speech. We’ve established that the real genius here is using a fast, robust signal like CTC to foil a fragile but expressive model like attention into stable, efficient training. The sources hint this whole paradigm could apply to other fields entirely.</p>
    <p>Oh, absolutely. Any field where your input and output share that same kind of temporal order, but you don’t have perfect frame by frame alignment.</p>
    <p>Right? So, think about how complex speech is,</p>
    <p>the different inputs, the noise, the varied speeds. Now, think about other fields that deal with really long, messy sequences. The research paper specifically calls out DNA and protein sequencing and handwriting recognition.</p>
    <p>Yeah, if you could apply this CTC driven stability, imagine how much faster and more accurately we could analyze a DNA sequence where prediction is everything. Or how quickly you could transcribe huge archives of messy historical handwriting.</p>
    <p>That breakthrough in speech could totally redefine sequence analysis in biology. in history everywhere.</p>
    <p>It really could.</p>
    <p>We’ll leave you to chew on that one. Thanks for diving deep with us.”</p>
  </div>
</details>
