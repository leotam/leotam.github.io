---
layout: post
title: "AI Mistakes Your Eye Socket for a Brain Tumor"
subtitle: "Why Medical AI Fails at the Unknown"
date: 2026-01-06 16:04:59 +0000
permalink: /p/ai-mistakes-your-eye-socket-for-a/
description: "Medical AI Fails at the Unknown"
image: "/assets/substack/images/a2f8d99c-ad79-4a2b-9d3b-b51cde8a-49b25a2c5d4d.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-06-ai-mistakes-your-eye-socket-for-a.mp3"
audio_duration: 734
audio_bytes: 8805493
original_url: "https://amicusai.substack.com/p/ai-mistakes-your-eye-socket-for-a"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/ed3f8c8f-a872-4cae-8229-ea0b21b8-d0d34695ded6.png" alt="" loading="lazy" decoding="async">
</figure>

<p>NeurIPS 2025 </p>

<h2>Commentary</h2>

<p>I’m a little confused how the NOVA benchmark even got created. Everybody in the medical field (my nominal field) is well aware that out-of-domain shifts are incredibly difficult to deal with. There are several companies, such as my friend’s company, <a href="https://www.whiterabbit.ai/" target="_blank" rel="noopener noreferrer">White Rabbit</a>, that is concentrating on working on a specific application and improving to reduce a metric like false positive rate to 1/3 of human expert raters. So it’s really confusing. </p>

<p>This is a nightmare problem. It’s eval only. It’s long tail, not trained on, and it requires some sort of above general intelligence, specialist diagnostic general intelligence. It’s just way beyond the capability of any language model right now. So it’s perplexing and there’s no financial incentive to put an AI on it because cases are so rare that you would just get a human expert radiologist to work on it. </p>

<p>So it’s completely confusing. Furthermore, I think some of the work that I did in the past, for instance, working with NIH physicians to annotate disease localization is much more practical and useful. So it befuddles me that there are such good medical problems, but instead they have this very, very, very forward looking benchmark instead. Perhaps there is tie-in to rare disease pharma, but someone has to tell us.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">12:14</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-06-ai-mistakes-your-eye-socket-for-a.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-06-ai-mistakes-your-eye-socket-for-a.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">12:14 listen · 95 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome to the deep dive. Today we’re talking about a a really big leap that AI needs to make.</p>
    <p>Right. A leap from its comfort zone.</p>
    <p>Exactly. From the comfortable known world of say telling a cat from a dog into the well, the truly unknown.</p>
    <p>And nowhere is that leap more important or more dangerous than in high stakes clinical medicine.</p>
    <p>And that’s our deep dive today. We’re looking at a huge new study that puts the best vision language models, we’re talking GPT4 Gemini through an absolutely brutal stress test.</p>
    <p>That’s right. The test is basically can these models detect and diagnose extremely rare, totally new diseases from brain MRIs,</p>
    <p>things they have fundamentally never seen before.</p>
    <p>Exactly. These are what we call out of distribution inputs. And in this field, you know, a mistake isn’t just getting the answer wrong. It can be a catastrophic diagnostic failure for a patient.</p>
    <p>So why is neuroimaging the perfect place or maybe the worst case scenario to test this?</p>
    <p>It’s I mean it’s really the perfect storm of data chaos. You have these inherent challenges like uh extreme heterogeneity, no two brain diseases look identical, then you have the sheer rarity of some of these conditions and on top of that non-standardized equipment and protocols across different hospitals.</p>
    <p>So if a model can’t handle this kind of constant shift in the data,</p>
    <p>it can’t generalize, not in a way that matters for the real world.</p>
    <p>And to really test this, the researchers couldn’t just use an old data set. They had to build something completely new, a benchmark they call nova.</p>
    <p>And it’s It’s designed specifically to test that performance to see how models handle true novelty with no prior training examples of these specific rare diseases.</p>
    <p>Which brings us to a really important point. Why did they need a new benchmark? What was wrong with the old ones?</p>
    <p>That’s the core bottleneck. It’s the difference between simple anomaly detection and what we call true open set detection.</p>
    <p>Okay, let’s unpack that. I mean, we’ve seen some impressive results from AI using older medical data sets. What was their built-in limitation?</p>
    <p>Well, most of those esoteric data sets like BRATS or ATLAS, they were built to find canonical disease patterns, you know, common tumors, well understood lesions.</p>
    <p>So, they were great for segmentation, for drawing a circle around a known problem.</p>
    <p>Exactly. But that focus on known things. It forced developers into what we call the closed set optimization trap. You’re training your model to be really, really good at telling the difference between, say, A, B, and C.</p>
    <p>So, the model basically learns that the whole universe is just A, B, and C. Anything else This is just noise.</p>
    <p>Precisely. The test data is different from the training data, sure, but it still follows the same general rules. It’s still made of known types of abnormalities.</p>
    <p>So, finding a slightly bruised apple in a barrel of perfect apples.</p>
    <p>That’s a great analogy. That’s anomaly detection. What Nova demands is finding a papaya in that barrel of apples and not just saying that’s not an apple, but correctly identifying it as a papaya.</p>
    <p>And people have tried to simulate this before, right, with things like synthetic anomalies. Why didn’t that work?</p>
    <p>Because clinical reality is just too weird, too complex to be synthesized. You need real, messy, human anomalies from actual rare diseases. A synthetic lesion, no matter how clever, just doesn’t have the same subtle context.</p>
    <p>And you mentioned it’s about more than just finding the spot. The whole workflow is different.</p>
    <p>That’s the other big failure of old benchmarks. A radiologist doesn’t just circle something. They localize it. They assess it. They look at the patient’s history. And then they formulate a differential diagnosis. list of possibilities.</p>
    <p>The old benchmarks just stopped at the circle.</p>
    <p>They stopped at the circle. Nova forces the model to go through that entire reasoning process.</p>
    <p>Okay, so let’s get into Nova itself. Building a data set with this many rare diseases sounds like a monumental task.</p>
    <p>Oh, it’s genuinely remarkable. We are talking about 96 brain MRI scans that cover 281 different wear pathologies.</p>
    <p>281?</p>
    <p>Yeah. The researchers say that’s an order of magnitude more diversity than any previous benchmark. It’s a complete paradigm shift in the scale of novelty.</p>
    <p>Where do you even find that kind of data?</p>
    <p>They sourced it from Eurorad, which is a peer-reviewed educational platform. It’s known for having these really high quality, complex, and diagnostically confirmed cases.</p>
    <p>And they kept it realistic, right? They didn’t clean it up too much.</p>
    <p>Not at all. Yeah. And that’s crucial. They kept the raw native images. So, the models have to deal with all the real world messiness, different anatomical planes, different MRI sequences like T1 T2 L.</p>
    <p>What really stood out to me was the human element in the labeling. This wasn’t just one person’s opinion.</p>
    <p>No. And this is maybe the most important part. Every single case was independently labeled by two different neuroradiology residents.</p>
    <p>And they measured how much those residents agreed on where the problem was,</p>
    <p>right? Using a metric called intersection over union or IOU. And if the two residents disagreed significantly, if their IOU was below.3, they brought in an expert,</p>
    <p>a tiebreaker. serious tiebreaker. A senior board certified neuroradiologist with over 15 years of experience made the final call which just shows you how ambiguous and difficult this task is even for human experts.</p>
    <p>And as we said, Nova is evaluation only. You can’t train on it, which forces that true zeroshot scenario, testing both visual and semantic understanding.</p>
    <p>Exactly. So to mirror that complex clinical process, Nova is broken down into three sequential tasks.</p>
    <p>Let’s walk through them. Task one seems like the foundation. It is task one is anomaly localization. The simplest way to put it is find the thing. The model has to detect the abnormality and draw a really precise box around it.</p>
    <p>And that’s critical because most errors in medicine start with just not seeing the problem in the first place.</p>
    <p>A huge percentage. Yes. It’s about perceptual error. This task is designed to minimize false negatives. And the metrics they use are tough like map at 50.95.</p>
    <p>For anyone listening, what does that actually mean? Ma P at 95.</p>
    <p>It means your box has to overlap the real lesion almost perfectly. It’s not enough to be in the right neighborhood. If your box is sloppy, if it includes healthy tissue, your score just tanks. It demands extreme precision.</p>
    <p>Makes sense. Okay. So, task two goes from just seeing it to actually describing it.</p>
    <p>Right. Task two is image description or you could call it visual captioning. The model has to generate a clinically meaningful description of what it sees in the MRI.</p>
    <p>So, it’s translating pixels into professional technical language.</p>
    <p>Exactly. And they measure that by seeing if it uses the right keywords and if the sentences are fluent and make sense.</p>
    <p>And then there’s task three, the final boss.</p>
    <p>The supreme discipline as the study calls it. This is diagnostic reasoning. The model has to take the visual information, combine it with the patients clinical history, that’s the multimodal part, and then spit out the final free text diagnosis.</p>
    <p>And you measure that with top one and top five accuracy.</p>
    <p>Yes. But with semantic matching because the free text answers can be phrased differently but mean the same thing. It’s a test of pure synthesis and reasoning.</p>
    <p>So we have the ultimate stress test. Let’s get to the results. How did these cutting edge billion parameter models actually do against the unknown?</p>
    <p>I don’t think catastrophic is too strong a word. I mean you look at these models on standard image benchmarks like for natural photos and they’re incredible. They score upwards of 73% sometimes close to 90%.</p>
    <p>But on Nova’s localization task with these rare brain diseases</p>
    <p>performance just collapsed. It fell into a range of 8.3% to 28.5% on that strict map. That’s almost an 80% drop in reliability just by changing the domain.</p>
    <p>That kind of collapse makes you question the whole architecture. Why does it fail so completely? Is deep learning just not built for this kind of domain shift?</p>
    <p>Well, it suggests the models are really good at interpolating at filling in the blanks within a space they already understand. But they are terrible at extrapolating to totally new concepts. Their confidence calibration just shatters. And the ways they failed are from a clinical perspective just terrifying.</p>
    <p>Yes, they’d often miss the real problem entirely or just make up boxes. But the most revealing failure was how they consistently flagged normal anatomy.</p>
    <p>You’re kidding.</p>
    <p>Not at all. The Quinn model, for instance, repeatedly identified the patients orbital cavity, the eye socket, as a lesion.</p>
    <p>So, let me get this straight. The model is missing a life-threatening brain anomaly, and instead it’s confidently pointing at a perfectly normal eye socket and saying, That’s the problem.</p>
    <p>Exactly. It shows a profound lack of foundational anatomical understanding. It seems like if the model can’t find the true subtle novelty, it just defaults to finding any strong visual contrast like the boundary of an eye socket.</p>
    <p>Unbelievable. Even with a relaxed standard, they barely found half the problems.</p>
    <p>Fewer than half. Yeah.</p>
    <p>Okay. What about task two? Describing the image as they called it severe vocabulary collapse.</p>
    <p>They did. And the numbers back it up. The human expert used over 1500 unique specialized medical terms in their reports. GBC40, the best model, only managed about 647.</p>
    <p>So, it literally doesn’t have the words to describe what it’s seeing.</p>
    <p>Precisely. It has low lexical precision. And so, the models tried to compensate. They just wrote longer, wordier, more redundant sentences.</p>
    <p>The opposite of what a radiologist does.</p>
    <p>The complete opposite. Radiologists are concise and information dense. The models were verbose and often just obscured the meaning. The best F1 score for using the correct clinical terms was under 20%.</p>
    <p>And finally, that supreme discipline diagnostic reasoning. Did adding the patient history help them at all?</p>
    <p>It helped a little bit. GBT40 got the highest score, a top one accuracy of 24.2%. But the really telling thing is how they failed. And that’s where we see this reduction in what’s called Shannon entropy.</p>
    <p>Shannon entropy. Okay. Translate that for us. What does lower entropy mean for the model’s diagnosis?</p>
    <p>It means the model’s world of possible answers got much, much smaller. It tells us the model’s just over relied on the common diseases they were comfortable with. They completely ignored the long tale of all those rare conditions in the data set.</p>
    <p>So instead of actually considering all 281 rare possibilities, it just defaults to the 10 most common brain lesions it knows.</p>
    <p>That’s exactly it. They collapsed their predictions onto only about 30% of the possible answers. Instead of reasoning about novelty, they just retreated to their comfort zone, confidently guessing something common, even when the visual evidence screamed rare.</p>
    <p>So what’s the big takeaway here? What does Nova really mean for AI and medicine? It sounds like a pretty cold dose of reality.</p>
    <p>It’s a profound reality check. Nova is this critical rigorous test bed that just exposes the urgent need for models that can actually reason about the unknown, not just recognize patterns of the known.</p>
    <p>Making it evaluation only is key because you can’t just go out and collect thousands of examples of these super rare diseases.</p>
    <p>You often can’t. No. So true zero shot performance is a requirement, not a feature. Now, we should acknowledge the benchmark’s limits. It’s mostly from a European source, and it uses 2D slices, not full 3D volumes.</p>
    <p>But that 2D decision was a practical one, right? To make it more accessible for researchers.</p>
    <p>It was, but the goal is the same. Nova is here to catalyze the next generation of AI, one that is robust and trustworthy enough for real clinical reasoning when the stakes are highest.</p>
    <p>And that’s really the powerful takeaway for you listening. Current AI is fantastic at recognizing patterns it seen before. But the second you Face it with true real world uncertainty to genuinely unknown. Especially in a field like neuroiming, the performance doesn’t just dip, it falls off a cliff.</p>
    <p>It moves from near expert to completely unusable.</p>
    <p>It really makes you think, if knowledge is only valuable when it’s understood and applied, what fundamental shift do we need in AI architecture? How do you build a model that doesn’t just retreat to familiar answers?</p>
    <p>And not only that, how do we build one that can not only detect something new, but actually articulate ate the novel concepts involved with precise language instead of just shrinking its vocabulary and making the safest, most common guess.</p>
    <p>A challenge that changes the entire game for medical AI.</p>
    <p>Thank you for joining us for this deep dive. We’ll see you next time.”</p>
  </div>
</details>
