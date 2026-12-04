---
layout: post
title: "What Does Tennis Have To Do With Computer Vision?"
subtitle: "The best way to predict the future is to create it. The second best way is to grok the top papers"
date: 2025-12-09 17:17:49 +0000
permalink: /p/what-does-tennis-have-to-do-with/
description: "The best way to predict the future is to create it. The second best way is to grok the top papers"
image: "/assets/substack/images/9efeb155-17de-459d-b766-e0a93eb4-df9d2c191f54.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-09-what-does-tennis-have-to-do-with.mp3"
audio_duration: 919
audio_bytes: 11026110
original_url: "https://amicusai.substack.com/p/what-does-tennis-have-to-do-with"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper: <strong>π3: Permutation-Equivariant Visual Geometry Learning</strong></h4>

<figure class="post-figure">
  <img src="/assets/substack/images/349cfa93-7b84-48d8-a1df-474b89a7-56720eb3314b.png" alt="" loading="lazy" decoding="async">
</figure>

<p>ICLR 2026: Currently one of the top papers by peer review scores. </p>

<h2>Commentary</h2>

<p>The amazing thing about 3D scene reconstruction papers are that humans face the very same issues. I recently reignited my passion for computer vision based on the challenge of playing tennis. For those that know me, I’ve increased my ability and appreciation for the sport, augmenting by watching and understanding what professionals do. The whole story merits another post (or book). For instance, Roger Federer has been quoted as saying, maybe I’m doing something very simple or maybe it’s actually something much more complicated than you would imagine. Based on this very mysterious quote and papers like these, I’m leaning towards that it’s actually much more sophisticated than you would imagine. For instance, I can give one practical tip that I’ve been experimenting with that is directly related to this paper. </p>

<p>When you play on the tennis court, it’s somehow easy to get into a bad registration, a bad mode where you feel like you’re off for that day. This is something that can afflict even tennis professionals. To address this issue, I came up with a tactic of looking at something very far away and focussing on it, for instance, trees that are maybe half a mile away, and really adapting your eyeballs to that focal length (eye muscle contraction) and then you do that right before a point starts. You’ll find that you, in the lingo of this paper, reinitialize your anchor image. </p>

<p>Humans have some hybrid vision system. We have the same weaknesses related to an anchor image system, which is dissected in the paper. What I love about this paper is it shows you how hard it is to move to a reference-free vision system. They encountered numerous artifacts such as upsampling errors and scaling errors that plague even their final system.  Even with the extensive sequence (GPU) memory that they have compared to human visual memory, it’s not easy. With vision persistence, the human system is some sort of reference image system and probably some sort of time-smoothed sequence system layered on top. Practical challenges show that with increasing computational power, we may deliver visual systems that are superior in the niche ways necessary for a tennis match. It’s incredible that humans can even play tennis. It’s a challenging movement and vision problem that is yet to be tackled by autonomous robots.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">15:19</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-09-what-does-tennis-have-to-do-with.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-09-what-does-tennis-have-to-do-with.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">15:19 listen · 65 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. Today we are focusing on something pretty fundamental to well the future of spatial computing. I’m talking about 3D visual geometry reconstruction. If you’re building anything for augmented reality or engineering robotics or even designing autonomous cars, this is this is the core of how your systems see the world. And we’ve seen some incredible speed and accuracy jumps recently. A lot of that is thanks to deep learning models, specifically these feed forward neural networks like DST3R and the previous state-of-the-art VGGGT. These models really prove that deep learning could just blow past traditional techniques for building dense geometry from a bunch of images. But and this is a big but, our source material today points out this this deep historical flaw that these new systems just kind of inherited. It’s a design choice really that goes all the way back to old school methods like structure for motion or SFM. And that flaw is its total reliance on picking one single fixed reference view. That first image becomes this I guess arbitrary anchor for the entire 3D scene. Researchers behind this new paper argue that this creates an unnecessary inductive bias that just fundamentally holds back performance and more importantly robustness.</p>
    <p>It’s the systems Achilles heel. That fixed anchor point is what made everything so fragile even in these really powerful new models. And that’s where the work we’re digging into today comes in. It introduces a new network called Pi3 . Its whole mission is pretty singular. Just get rid of that reference view bias completely and does this with what they call a fully permutation equivariant architecture.</p>
    <p>Okay, so that’s where it gets really interesting for our deep dive today. We’re going to unpack the nuts and bolts of PI 3, how it manages to get state-of-the-art results by, you know, cutting the cord on that reference view and what that really means for building 3D vision that you can actually rely on in the messy real world. So, let’s start with why that anchor view was such a big problem to begin with.</p>
    <p>Yeah, to really get it, you have to look at the history. Structure for motion, the old method, it needed that anchor because it all comes down to triangulation. I mean, To figure out where a point is in 3D space, you need a baseline, right? A known distance between two cameras. So by fixing that first view, you can then figure out where the second view is and then the third and everything else just gets defined relative to that one starting point,</p>
    <p>right? So when these new deep learning models like VGGT came along, they were trained on all this SFM data and they just they copied the architecture. They assumed they needed that anchor too. But the data in the sources we’re looking at shows this isn’t just some minor detail. creates this huge practical instability.</p>
    <p>Oh, absolutely. The second you have an arbitrary anchor, the whole system becomes, as they say, highly sensitive to that choice.</p>
    <p>If you happen to pick a bad anchor image, maybe it’s a little blurry or it doesn’t have a lot of good features.</p>
    <p>That one bad choice can just cascade. It leads to a a dramatic degradation in reconstruction quality for the whole scene.</p>
    <p>And this isn’t just a theory, right? They proved it. The data shows other state-of-the-art models just falling apart.</p>
    <p>Their performance metrics absolutely tank. Just from changing the reference view, I’m looking at a drop in accuracy and completion from around 0.95 and 0.97 which is great all the way down to what 0.12 and 0.11. I mean that’s a total failure.</p>
    <p>It is. And just to break down what those numbers mean for you, ACC is accuracy. COM is completion. So accuracy is basically how close your 3D points are to the real thing, the ground truth. And completion is about well did you actually build the whole object or are there giant holes in it? A drop to 0.11 in completion means the model all basically gave up that failed to build anything useful.</p>
    <p>Wow. And that’s just because the software picked the wrong starting photo. You can imagine an autonomous car or a robot AR its whole map of the world could just collapse because the camera started at a slightly different angle. That’s the real world impact we’re talking about.</p>
    <p>And that’s the inductive bias in a nutshell. The model is biased to see the world through the lens of one arbitrary starting point</p>
    <p>and that just limits everything. So PI 3 idea was realizing you know we don’t need this at all. Let’s just cut the cord. Okay, but if you get rid of that master reference view, how do you keep everything consistent? I mean, how do you stitch it all together? The answer is this core design feature, this fully permutation equivariant architecture. That’s a mouthful. Let’s break it down. What does that actually mean for someone just trying to get good 3D data?</p>
    <p>In plain English, it just means the model doesn’t care about the order of the images. So, if you feed it a sequence, say image A, then B, then C, you’ll get out a sequence of geometries and poses, you know, geometry A pose A, then B, and so on. Now, if you shuffle the input, let’s say you feed it C, then A, then B, the output is just identically shuffled. You get geometry C, pose C, then A, then B, the output always matches the input’s order. The key thing is that no matter which image comes first, the model’s fundamental math for that images geometry and pose doesn’t change. It treats every single input as an equal.</p>
    <p>That seems like a really tough constraint to build into a neural network. How did they actually do it? What did they have to like physically remove from the model’s design?</p>
    <p>They were pretty systematic. They just threw out everything they cared about order. The big ones were these things called frame index positional embeddings and also these specialized learnable tokens that were designed to flag the reference view.</p>
    <p>Okay. Can we define those? A positional embedding for instance. That’s just a little piece of data that tells the network, hey, I’m frame number five out of 10. Right.</p>
    <p>Exactly. And if the network doesn’t know where an image is in the sequence, it can’t give it any special treatment. And similarly, older models like VGGT use special camera tokens to literally tell the network, “This one is the reference view. Pay attention to it.” Right?</p>
    <p>Pi 3 just gets rid of them. It forces the network to look at every image without any of that metadata. So, it has to figure out the geometry and pose of each one relative to all the others with no bias towards any single anchor.</p>
    <p>It’s an elegant idea for sure, but does it work in practice?</p>
    <p>Oh, it really does. The robustness evaluation they did is the real proof. They tested it by changing the reference frame over and over again, the exact thing that crippled the older model. And PI 3 had what they call near zero standard deviation on all its metrics. For example, on the DTU data set, its standard deviation was like 0.003 while VGGTs was .033. That’s a ten-fold increase in stability. It’s the hard data that proves the model is consistent and order independent. It’s just radically more stable.</p>
    <p>So by getting rid of that absolute reference point, Pi3 has to define everything in relative terms, which I imagine creates some new puzzles, right? So specifically around geometry, scale and pose. Let’s start with the first output, the scale and variant local point map.</p>
    <p>Correct. So for every image that goes in, you get a local point map coming out. And it’s defined only in that image’s own little coordinate system.</p>
    <p>Yeah.</p>
    <p>And this brings up that classic problem in monocular vision, scale ambiguity.</p>
    <p>Right. If you only see something from one viewpoint, you can’t tell if it’s a small thing up close or a huge thing far away. The proportions are right, but the absolute size is a mystery.</p>
    <p>Exactly. So if every image has its own separate little world, how does the network stitch them all together and figure out the true scale of the scene?</p>
    <p>It takes this really holistic approach. It predicts all the point clouds for the whole sequence at once, but they’re all defined up to one single unknown but crucially shared scale factor.</p>
    <p>A shared scale factor.</p>
    <p>Yes. So the relative proportions are correct across the whole scene. And that shared scale factor is what locks it all together into one consistent size.</p>
    <p>Okay. But how does it find that scale factor? Let’s call it S. are does the model just guess?</p>
    <p>No, it’s calculated optimally during training for the entire sequence at the same time. The network’s job is to minimize the depth weighted L1 distance to the ground truth data across all the frames simultaneously. This makes sure the whole scene just kind of snaps into one consistent scale. It’s way more stable than trying to figure out scale one frame at a time.</p>
    <p>Okay, that handles the geometry. But now there’s the second puzzle, the fine and variant camera poses. So the camera movements, if they aren’t tied to a global coordinate system, they have to be defined only up to an arbitrary similarity transformation. Is that right?</p>
    <p>Precisely. And a similarity transformation just means the camera’s path is known relative to itself, all the rotations and translations, but it’s also affected by that same global scale factor. The model knows where the cameras are relative to each other, but not their absolute size or location in the real world.</p>
    <p>But hold on. Using just one scale factor for a whole scene, doesn’t that create new problems. What if you have a really big scene like a long street view in the KTI data set? The depths and scales there are all over the place.</p>
    <p>That’s a really sharp point and that’s kind of where the magic of the end to end learning comes in because the model is minimizing the error globally across the entire sequence. That SAR factor becomes the best possible compromise across all the different depths. You’re right. If you were trying to reconstruct say an entire city block and also a tiny object on a table in the same sequence, you’d have problems. But for most things like video, the scales are continuous enough that SAR works remarkably well.</p>
    <p>So, how does Pi 3 finally lock down the camera path?</p>
    <p>It does two things. First, it supervises the relative poses between views. But second, and this is the key for consistency, it takes that exact same optimal shared scale factor, SAR, that it found for the point maps, and it uses that to rectify the translations for the camera poses. So, geometry and motion are perfectly synced up.</p>
    <p>Nice.</p>
    <p>And this all ties back to a really key insight they had. Real world camera paths are not random. They’re highly structured. I mean, think about how a car drives or how you walk around an object to take pictures. The motion usually lies on what’s called a low dimensional manifold. You’re moving in a line or a circle or on a flat plane.</p>
    <p>That’s a fascinating idea. So, the model isn’t just crunching numbers. It’s actually learning the inherent physics of how things move.</p>
    <p>Exactly. And the eigenvalue analysis they did confirms it. The camera poses predicted by P3 show this clear low dimensional structure. The network is correctly figuring out that the camera is moving along a predictable track. Meanwhile, the older reference-based methods just produce these scattered noisy pose estimates. They weren’t learning the underlying structure of the scene at all.</p>
    <p>Okay, so the architecture is solid. The stability is clearly way better, but at the end of the day, what really matters is performance. Does all this technical elegance actually win benchmarks? Let’s run through some of the results.</p>
    <p>The results are pretty definitive. Pi 3 sets a new state-of-the-art across a lot of key metrics. It really leaves the old models in the dust.</p>
    <p>Okay, let’s start with camera pose estimation on a tough benchmark like what did we see?</p>
    <p>A huge improvement. It radically reduced the absolute trajectory error. It took the error down from VGGT’s .167 to just .074.</p>
    <p>Wow, that’s more than having the error. That’s basically doubling the precision of the camera path.</p>
    <p>It is. And it generalizes better, too. It said a new soda for zero shot generalization on the massive real estate 10K data set that shows the reference free approach is just better at handling new environments it’s never seen before.</p>
    <p>All right. What about video depth estimation? That’s super important for understanding moving scenes.</p>
    <p>It got SOTA results on Sintel. So for example on Sintel it improved the absolute relative error in depth from 299 for VGGT down to 233. Just shows it’s strong with dynamic scenes not just static ones.</p>
    <p>And finally the raw 3D geometry. The point map estimation. How did it do there?</p>
    <p>It either got soda or was highly competitive across all the major geometry data sets that includes object focused ones like DTU and big scenes like ETH 3D and it was robust whether it had had a lot of images to work with or just a few. The performance was just solid across the board.</p>
    <p>And one of the most critical things for any real world application is speed. What are we looking at for efficiency?</p>
    <p>This is a big deal. It’s actually a pretty lightweight model, just under a billion parameters. But more Importantly, it’s fast. On the TTI data set, pi 3 runs at 57.4 frames per second.</p>
    <p>Yeah. Which is way faster than VGGT at 43.2. And it just it completely dwarfs the older DOS3R model, which was chugging along at 1.25 FPS.</p>
    <p>That’s not even a comparison. The jump from 1.25 FPS to over 57 is I mean, that’s the difference between a science project and something you can actually deploy in a product.</p>
    <p>For sure. And we should also just acknowledge this was a massive training effort. They aggregated 15 different data sets, CO3D, scan it, KDI to get this thing trained. Though they did get a head start by using some pre-trained weights from VGGT.</p>
    <p>So if we zoom out, what we have is a system that’s faster, more accurate, and just vastly more robust than anything that came before it, but every new technology has its limits. We want to make sure you get the complete picture. What are the current weaknesses here? Where does PI3 still struggle?</p>
    <p>The authors are pretty upfront about it. They point to three main areas. The first is classic computer vision problem. It can’t handle transparent objects. Things like glass or water just confuse it because the model is built to see surfaces and it doesn’t really understand complex physics like light refraction or reflection.</p>
    <p>Okay, that’s a tough one for most models. What’s the second limitation?</p>
    <p>It’s about detail. While the geometry is super consistent and robust, it doesn’t have that that ultra fine grain detail you can sometimes get from the newer diffusion-based models.</p>
    <p>It’s a trade-off really. They prioritize speed and consistency over photo realism. And the last one is a technical artifact. Because they use a pretty simple method for upsampling the point cloud, they sometimes see these faint gridlike artifacts in the final output. It seems to have a most in areas where the model isn’t very certain about the geometry, which suggests that upsampling step could probably be improved in the future.</p>
    <p>So what’s the final verdict here? Despite some limitations with tricky materials and super fine detail, it seems like P3 really proves that reference free systems are not just possible, but they’re actually superior. This feels like the clear path forward for building more stable and more versatile 3D vision models.</p>
    <p>All right, let’s bring this all into a final focus. The deep instability we’ve seen in 3D reconstruction was tied to this this historical baggage, this reliance on a single fixed reference view and PI3 has now shown we can just eliminate that by using a fully permutation equivariant architecture. Yeah, this breakthrough really changes how we should think about building these systems by moving away from an absolute single point reference to a purely relative and consistent one. 3D models can finally get the kind of robustness you need for the real world. You’re no longer at the mercy of some arbitrary starting image. And this brings us back to that really powerful idea of the low dimensional manifold. The concept that camera movement isn’t random noise. It follows inherent structured patterns. Pi33 was able to exploit that structure because it was forced to learn the underlying physics instead of just memorizing an arbitrary reference point. So, this is the provocative thought I want to leave you with. What other hidden geometric or structural laws are out there in our world that AI could discover and exploit if we just keep questioning the need for these arbitrary fixed coordinate systems? In other fields of AI, what are the foundational biases that we’re still holding on to just because that’s how it’s always been done? That’s something to mull over until our next deep dive.”</p>
  </div>
</details>
