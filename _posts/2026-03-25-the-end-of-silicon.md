---
layout: post
title: "The End of Silicon?"
subtitle: "Training Neural Networks in Light, Glass, and Matter"
date: 2026-03-25 18:10:50 +0000
permalink: /p/the-end-of-silicon/
description: "Training Neural Networks in Light, Glass, and Matter"
image: "/assets/substack/images/2ae8bd73-0681-48eb-b3e2-55c200ab-482673cf05bf.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-03-25-the-end-of-silicon.mp3"
audio_duration: 1415
audio_bytes: 28306423
original_url: "https://amicusai.substack.com/p/the-end-of-silicon"
---

<p>In this series, we review AI papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/2ae8bd73-0681-48eb-b3e2-55c200ab-482673cf05bf.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>I had such low expectations for this paper with my previous experience in reading on isomorphic chips, then this was a complete reversal where you touch the minds that are driving the far future of humanity. </p>

<p>In this paper, by focusing on non-isomorphic chips, they use that one weird trick of superposition that quantum computing and quantum mechanics relies on. They use light diffusing through opaque matter to train neural networks in what is called in-place learning. </p>

<p>One of my friends critiqued NotebookLM for not being sufficiently critical of the papers. This podcast immediately points out that in-place learning has not yet reached the accuracy of standard backpropagation. Further, they correctly hit on a key limitation of backpropagation, which is that the high energy is due to data flow, not necessarily computation. </p>

<p>This was something that the chief scientist at NVIDIA, Bill Daly, always emphasized as a bottleneck, ops moving from one type of memory. For instance, moving data from L1 to the L2 cache, costs energy, and this is something they track rigorously. Nevertheless, the energy requirement in data center GPUs has ballooned massively.</p>

<p> The paradigm in this paper is a complete reimagining of data flow, even suggesting a 1/N in energy per parameter, which is incredibly efficient. They’re not even content to stick at this level. They push further to using biological forms of matter, such as an octopus’s arm, to train a neural network. </p>

<p>Matter is the substrate of computation in quantum computing. It’s refreshing when you’ve read material that has taken this realization to a far extrapolation. </p>

<p>One critique is the advent of the GPU could only come through a killer app in consumer applications, which generated the revenue just barely enough to sustain development for AI applications. Without that, It’s hard to grasp the sustained investment needed to achieve a paradigm shift.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">23:35</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-03-25-the-end-of-silicon.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-03-25-the-end-of-silicon.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">23:35 listen · 179 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Whenever we uh anticipate the next big leap in consumer tech, I feel like the assumption is always that things are just going to get smaller.</p>
    <p>Oh, absolutely. I mean, we expect everything to shrink.</p>
    <p>Yeah. Like your smartphone is basically a supercomput that fits in your pocket. So, we’ve been conditioned to believe that progress equals miniaturization. We expect the future to be microscopic,</p>
    <p>invisible almost.</p>
    <p>Exactly. But, um, picture walking into a cutting edge laboratory today and instead of racks of standard tiny silicon chips, you just find yourself staring at an optical computer the size of a fully grown elephant,</p>
    <p>which is quite the visual. Just a massive sprawling array of, you know, lenses and mirrors and lasers,</p>
    <p>right? An elephantized laser computer that’s somehow processing information at like 10,000 times the efficiency of today’s absolute best digital tech.</p>
    <p>It completely shatters our preconceived notions of what hardware scaling actually looks like. I mean, we are looking at a fundamentally different paradigm for compute here.</p>
    <p>Well, welcome to the deep dive. Today, our mission is to explore this really dense, absolutely fascinating research paper titled Training of Physical Neural Networks.</p>
    <p>It’s a game changer. Really,</p>
    <p>it really is. We’re uncovering how transitioning AI from uh digital silicon chips to actual physical analog systems, things like lasers, acoustic sound waves, meristers, how that could allow us to train AI models a thousand times larger than the ones making headlines right now. do it efficiently.</p>
    <p>Yes, exactly. And the ultimate destination for this tech isn’t just, you know, massive server farms. Eventually, this analog revolution could be running locally and privately right on the device in your hand.</p>
    <p>The timing of this research is just so critical, too, because artificial intelligence right now relies almost entirely on digital graphics processing units or GPUs,</p>
    <p>which are great,</p>
    <p>but we are slamming into a massive silicon wall. We’re reaching the physical, the thermal, and the economic limits of traditional digital hardware. So physics itself might literally be the only viable path forward.</p>
    <p>So whether you’re someone who actively tracks the bleeding edge of AI trends or you just, you know, love a genuine aha moment about how the world works, this deep dive is completely for you. We’re pulling out the most critical nuggets of this tech frontier.</p>
    <p>Yeah. And to understand why we’re seriously discussing building computers out of light and sound, we really need to address why our current digital infrastructure is well kind of failing us,</p>
    <p>right? Because today is massive AI models like GPT4, Llama or even scientific reasoning models like MatterGen and AlphaFold. They are brilliant,</p>
    <p>but they are notorious energy hogs.</p>
    <p>Oh, massive energy hogs. And the fundamental bottleneck causing that drain is rooted in the architecture of digital computing itself.</p>
    <p>Okay, let’s unpack this because I like to think of it like a massive library.</p>
    <p>Okay, I a good analogy.</p>
    <p>So, in current digital AI, your processor is the librarian and the memory is the archives and the librarian has to constantly run back and forth to the archives just to read a single word, bring it back to the desk, process it, and then run back,</p>
    <p>which is exhausting just to think about. That’s the traditional Vonoyman architecture. Your processing unit and your memory are physically separated,</p>
    <p>right? So that constant back and forth that that’s the memory wall. It causes high latency and just huge energy consumption.</p>
    <p>Exactly. Moving the data, fetching the weights of a neural network from the memory banks, doing the math, and sending the results back, that commute costs orders of magnitude. more energy than the actual mathematical calculation itself.</p>
    <p>The cost is entirely in the commute, not the actual job.</p>
    <p>That is a perfect way to frame it. And if we connect this to the bigger picture, this is where physical neural networks or PNN’s offer a radical alternative.</p>
    <p>Okay, so how do they skip the commute?</p>
    <p>Well, instead of using digital logic, you know, millions of transistors flipping between abstract zeros and ones to simulate a neural network, PNN’s use continuous physical phenomena</p>
    <p>like the lasers we mentioned.</p>
    <p>Yes. light passing through lenses or electricity flowing through analog circuits. The physical action itself is the computation. There’s no separation between storing the data and processing it.</p>
    <p>Wait, I have to play devil’s advocate here for a second. Aren’t we just going backward? I mean, didn’t early computing and early AI in like the 1930s and50s start out as analog.</p>
    <p>Oh, you’re absolutely right.</p>
    <p>Like Rosenblatt 1957 hardware perceptron or the Hopfield networks in 1982, they were physical analog machines. We abandoned them because digital just scaled infinitely better.</p>
    <p>We did abandon them. Yeah. But we are returning to analog now with modern manufacturing capabilities and a totally new philosophy. The source material actually categorizes this return into two modern types of PNN.</p>
    <p>Okay. What are they?</p>
    <p>The first is isomorphic PNN’s and the second is broken isomorphism PNN.</p>
    <p>Isomorphic meaning same shape, same structure.</p>
    <p>Exactly. Isomorphic PNNs are basically what the early pioneers tried to do. It means building a physical system that strictly mimics digital math. Like you might build a grid of electrical components like meristster crossarss to do exact matrix multiplication.</p>
    <p>So you’re forcing the physics to act like a strict digital calculator,</p>
    <p>right? You’re putting nature in a very rigid box</p>
    <p>which sounds incredibly restrictive. Like if you want the benefits of physics, why chain it to the rigid rules of digital math?</p>
    <p>Which is exactly why the second category broken isomorphism PNN’s is where this field is truly exploding. Here researchers abandoned strict mathematical mappings entirely.</p>
    <p>They just let it break.</p>
    <p>They just let chaotic nonlinear physics do its natural thing. Think about wave scattering. You encode your data into a laser beam, pass that wave of light through a complex translucent medium like a piece of frosted glass and just let it scatter</p>
    <p>just naturally.</p>
    <p>Yeah. The infinite complexity of that natural scattering process actually becomes your mathematical transformation. It is wildly more efficient because you aren’t fighting nature. You are harnessing its inherent complexity.</p>
    <p>Okay, I follow the logic for running an AI, what we call the inference phase. The laser shines through the frosted glass, the wave scatters, and the resulting pattern gives you your answer.</p>
    <p>But here’s the massive dilemma that I keep getting stuck on. Getting an AI to that point requires training.</p>
    <p>Oh, the training dilemma. Yes.</p>
    <p>If your physical system is just relying on chaotic analog wave scattering, how on earth do you mathematically train a random piece of glass to give you the right answer?</p>
    <p>That tens is the central focus of the entire field right now. And the first most intuitive approach researchers tried is something called incilico training.</p>
    <p>Incilico. So meaning they retreat back to traditional silicon computers.</p>
    <p>You got it. You build a perfectly simulated digital twin of your laser and your glass setup inside a software program on a regular computer.</p>
    <p>Ah, okay. So you train that digital simulation using standard AI techniques and then you just copy those resulting settings over to the physical hardware.</p>
    <p>That’s the idea. But what’s fascinating here is that the application is deeply flawed. A digital model simply cannot capture true physical reality.</p>
    <p>Right. Because you’re training like a perfectly spherical cow in a vacuum and then trying to run it in a messy real world laboratory.</p>
    <p>Exactly. The digital twin totally misses the real world imperfections. It doesn’t account for uh tiny fabrication flaws in the glass, microscopic misalignments of the lenses, or even just the detection. noise in the room.</p>
    <p>So the moment you take that perfectly trained digital model and deploy it onto the imperfect physical hardware,</p>
    <p>it fails. The accuracy drops off a cliff. The experimental mismatch is just too large.</p>
    <p>Okay, so if the digital twin is too pristine, why not just let the physical hardware do the homework itself like train it in the real world so it naturally accounts for its own quirks?</p>
    <p>Which brings us to the hybrid solution physicsware training or PT.</p>
    <p>Physicsware. Okay, how does that work?</p>
    <p>In PT, the physical system does the forward pass, meaning the actual hardware makes the prediction, generating real world noisy data.</p>
    <p>So, it uses the real hardware quirks and all,</p>
    <p>right? But a digital model sitting on a standard computer is still used to calculate the backward pass. That’s how it calculates the errors and updates the weights. It mitigates the noise and the experimental mismatches. But</p>
    <p>wait, wait, I see an immediate flaw there. Yeah, if you still rely on a digital computer for the backward pass to calculate the errors, haven’t we just recreated the exact memory? all we were trying to escape.</p>
    <p>That’s a nail on the head.</p>
    <p>I mean, you still have to pause the physical system, measure the state of the light, send all that massive data to a GPU, calculate the error, and then physically adjust the hardware. That sounds agonizingly slow.</p>
    <p>It is incredibly slow. Relying on a digital computer to calculate errors brings us right back to the energy problem because the entire AI world relies on something called back propagation,</p>
    <p>right? Sending errors backward through the entire network to tweak the settings.</p>
    <p>Yes. And Back propagation is an absolute nightmare for physical systems because of what we call the weight transport problem.</p>
    <p>Okay, let’s visualize this weight transport problem. I think of standard back propagation like a really inefficient relay rate.</p>
    <p>Okay, let’s hear it.</p>
    <p>So, the final runner crosses the finish line, realizes they were a second too slow, and then has to run all the way back to the start line to tell every single previous runner how to adjust their grip on the baton. It just takes way too much time and energy.</p>
    <p>That is a brilliant analogy. And in a physical system, It’s even worse if I pass a chaotic wave of light through a complex physical medium. Trying to calculate the exact error gradients backwards is like well it’s like looking at a shattered window and trying to trace the exact trajectory and velocity of the baseball that broke it just by looking at the shards on the floor.</p>
    <p>Oh wow. Yeah. Reversing physical chaos to find exact parameters is practically impossible.</p>
    <p>Right. Extracting the exact state from a continuous analog wave to do digital math is just a monument. bottleneck. So researchers started asking a really provocative question. Can a physical network learn without back propagation at all?</p>
    <p>And can it?</p>
    <p>The answer comes in the form of physical local learning or fill</p>
    <p>local learning. So instead of the runner going all the way back to the start line, each individual runner just optimizes their own lap independently.</p>
    <p>Exactly. What if each distinct section or layer of the physical network just optimizes itself based on a local goal without needing to communicate with the rest? of the network.</p>
    <p>Here’s where it gets really interesting. The sources mentioned the forward forward algorithm for this.</p>
    <p>Yes, forward forward is a great example of fill. You don’t send any error signals backward. Instead, you send two forward passes through the physical hardware.</p>
    <p>Two forward passes. Okay. What’s the difference between them?</p>
    <p>One pass contains positive correct data. Say an image of a dog properly labeled as a dog. The second pass contains negative incorrect data. An image of a dog labeled as a cat. But wait, how does the physical hardware actually compare them if we aren’t using a digital GPU to do the math?</p>
    <p>The source paper talks about using cosine similarity. What does that actually look like in physical space?</p>
    <p>In physics, specifically with optical waves, you can calculate cosine similarity through actual physical interference,</p>
    <p>like waves overlapping in a pond.</p>
    <p>Exactly like that. You physically overlap the output waves of the positive and negative passes using a beam splitter. If the waves align, that’s constructive interference. The physical system reinforces that path.</p>
    <p>Oh, that is stunningly elegant.</p>
    <p>It really is. The hardware layer simply learns to physically separate the positive wave patterns from the negative ones. It optimizes itself locally, entirely, skipping the need to send a signal backward.</p>
    <p>And from a hardware perspective, if you divide a massive AI into multiple independent blocks that just learn locally,</p>
    <p>yeah,</p>
    <p>you drastically reduce the GPU memory you need, right? Like by a factor of the number of blocks,</p>
    <p>you save a massive amount of memory and energy. But I do have to temper the excitement a bit.</p>
    <p>There’s always a catch.</p>
    <p>There is. While local learning is highly efficient, it still hasn’t reliably matched the exact accuracy of standard back propagation, especially on a large commercial scale.</p>
    <p>So, it has a ceiling. Digital backrop is too energyintensive. And physical local learning just isn’t accurate enough yet for like a trillion parameter model,</p>
    <p>right? We need the accuracy of back propagation. But we need it to happen in the physical world without digital intervention.</p>
    <p>The holy grail. Let the physics comput the gradients entirely on its own.</p>
    <p>The holy grail. Yes. And this is where the underlying physics becomes truly magical. Researchers are exploring a mechanism called Hamiltonian echoback propagation or HEB.</p>
    <p>Hamiltonian echoback propagation. That sounds intense.</p>
    <p>I know I geek out over this part. It relies on time reversal invariant Hamiltonian system.</p>
    <p>Okay, for those of us who don’t have a PhD in quantum mechanics, we need to unpack time reversal invariant. How does a system actually reverse time? in a practical sense.</p>
    <p>Let’s break down the mechanics. In HB, you start by sending a signal wave like a beam of light forward through a nonlinear physical medium.</p>
    <p>Okay. Forward pass. Got it.</p>
    <p>As the light travels, it interacts with the material. When the wave reaches the end, you compare it to the desired output, generate an error signal, and here is where the time reversal happens.</p>
    <p>Reveal, please.</p>
    <p>You use a technique in optics called phase conjugation. You basically hit the light with a specialized mirror that effectively reverses the phase of every single photon. It sends the entire complex wave traveling backward through the exact same medium, retracing its exact path.</p>
    <p>Wait, really? The wave literally rewinds itself through the glass.</p>
    <p>Literally rewinds.</p>
    <p>But how does it update the network? Like how does a wave moving backward actually store in memory or change a physical parameter?</p>
    <p>This is the best part. It relies on the nonlinear nature of the medium itself. Materials like photorefractive crystals. In these crystals, the physical structure specifically The refractive index physically changes based on the intensity of the light passing through it.</p>
    <p>Oh wow.</p>
    <p>So as that backward traveling air wave overlaps with the lingering effects of the forward wave, the resulting light intensity physically alters the electron distribution inside the crystal.</p>
    <p>The light is literally carving the new weights directly into the glass. The physical material is being sculpted by the back propagation.</p>
    <p>Yes, the physics is the calculus. The material naturally updates its own weights based purely on physical dynamics. No digital math required, no massive GPU arrays. The physical universe just calculates the back propagation for you.</p>
    <p>That is mind-blowing. And if we can effectively train physical systems using Hamiltonian echo backrop, it totally removes the thermal and energy limits of silicon. So what does this all mean for the sheer size of the AI models we can build?</p>
    <p>We can scale to sizes that are just unprecedented. But we do have to address the elephant in the room, the physical footprint.</p>
    <p>Literally an elephant.</p>
    <p>Literally. The next Next frontier for AI is a 1 quadrillion parameter model. To build an optical model of that size, you would need about 16 square meters of spatial light modulators or SLMs.</p>
    <p>And for context, an SLM is sort of like a highly advanced transparent LCD screen, right? Instead of just blocking light, it alters the phase of the light passing through.</p>
    <p>Exactly. And 16 square meters of these modulators is roughly the cross-section of a fully grown elephant. It is a massive piece of machinery.</p>
    <p>Okay. So, we aren’t putting a quadrillion parameter optical computer on a desktop anytime soon. Definitely not. But for enterprise AI and data centers, physical size is rarely the limiting factor. The real constraint is energy consumption. And here’s the kicker. Optical computing has a monumental advantage when it comes to energy</p>
    <p>because the energy cost per operation scales differently. Right? In a digital system, it’s a fixed cost. If I want to do 10 mathematical operations, I paid 10 units of energy. If I want a million operations, I pay a million units. It’s a harsh linear tax.</p>
    <p>But in an optical system, the energy cost per operation scales as 1 / n, where n is the vector length or the matrix size.</p>
    <p>Wait, so as the math gets larger and more complex, the energy required per operation actually shrinks.</p>
    <p>Yes, think about it. Passing a wider beam of light through a physically larger piece of glass to perform a massive matrix multiplication doesn’t inherently require linearly more power. Once the laser is firing, the wave just propagates through the medium, regardless of how mathematically complex the encoding is</p>
    <p>that feels like cheating physics, but it’s just using physics.</p>
    <p>It really is. The source paper projects that for massive models, we’re talking 10 to the 19th power operations optical hardware could be 10,000 to 100,000 times more efficient than today’s best digital hardware.</p>
    <p>10,000 to 100,000 times. That level of efficiency fundamentally alters the trajectory of human technology.</p>
    <p>It completely solves the data center problem.</p>
    <p>But pulling this back to the individual user, you’re listening to this right now. If elephant size optical scaling is for enterprise server farms, how does this analog revolution change the technology you interact with daily? Like the tech sitting in your pocket?</p>
    <p>Well, the translation to consumer technology happens at the edge. Edge devices, smartphones, wearables, smart sensors. But to make PNN’s viable for daily consumer use, we have to solve a notorious issue in AI called catastrophic forgetting.</p>
    <p>Oh, catastrophic forgetting is incredibly frustrating. It happens when an AI learns something new. And the process of updating its weights inadvertently crushes the data for everything it already knew.</p>
    <p>It overwrites the old stuff,</p>
    <p>right? It’s like a tightly packed suitcase.</p>
    <p>Yeah.</p>
    <p>If you want to force a new pair of shoes inside, you have to unpack and completely reorganize the entire bag. Which is why we currently train models offline in massive batches rather than letting them just learn continuously on the fly.</p>
    <p>But physical neural networks offer a tangible hardwarebased solution for this, enabling true continual learning. Instead of me automatically overwriting data. PNN’s can physically grow or adapt.</p>
    <p>Wait, how does a solid state device physically grow a new memory?</p>
    <p>By utilizing specialized hardware components like memoristers or inglister is an electrical component that literally remembers the amount of charge that has flowed through it. And an ing machine uses a system of coupled physical oscillators that naturally settle into low energy states to solve problems.</p>
    <p>Okay,</p>
    <p>because these are physical components arranged in a physical network, you can physically isolate ate and reserve unused sections of the hardware.</p>
    <p>Oh, I see. So, if my smartphone’s AI needs to learn a new task, like recognizing my specific voice, instead of retraining the entire digital network, it just pulses a new electrical signal to a previously dark unused cluster of membr.</p>
    <p>Exactly. It molds a new piece of clay without smashing the existing sculpture.</p>
    <p>That makes so much sense.</p>
    <p>That physical isolation allows for what researchers call few shot class incremental to learning. You just pulse unused components to store new memories without wiping the old ones. The device learns instantly on the fly.</p>
    <p>And this physical adaptability leads us to what the sources highlight as the ultimate application for daily life.</p>
    <p>Smart sensors.</p>
    <p>Intelligent sensors. Yes.</p>
    <p>Because currently the way our devices acquire data is terribly inefficient. Your phone’s camera takes in physical light, converts it into massive amounts of digital data, pushes that data to a processor, runs the AI to recognize a face, and then and gives you an output.</p>
    <p>The bottleneck is converting analog reality into digital code before the computer even starts thinking,</p>
    <p>right? But what if a camera or a microphone processes data as light or sound before it ever becomes digital?</p>
    <p>That is exactly what PNN’s allow us to do. We are talking about implementing intelligent sensors using technologies like meta images or acoustic membranes.</p>
    <p>A meta imager is fascinating to me. It’s a camera lens with microscopic nanoructures etched directly into the glass itself. And those nanoructures physically sort, bend and categorize the light waves as they pass through.</p>
    <p>So by the time the light physically hits the camera sensor, the mathematical edge detection or the object recognition has already been computed by the glass itself.</p>
    <p>Imagine your phone doing complex AI inference without draining the battery because the camera lens itself is doing the math using light. Zero battery power is consumed for the computation. The ambient light performs the math</p>
    <p>or Consider an acoustic membrane in a smart speaker. A microphone that physically vibrates in a specific way to classify voice commands using the raw sound waves in the air.</p>
    <p>It completely eliminates the digital translation bottleneck at the very front end. It seamlessly integrates computing with the physical act of sensing.</p>
    <p>It changes everything about how our devices interact with the world.</p>
    <p>Let’s pull all of these threads together because the sheer scope of this paradigm shift is just immense. We started with the harsh reality of the silicon wall. The energy crisis caused by the digital Von Neumann architecture.</p>
    <p>The librarian running back and forth.</p>
    <p>Exactly. We unpacked the struggles of digital twin training and the near impossibility of reversing physical chaos to solve the weight transport problem.</p>
    <p>But then we saw how the field is aggressively innovating around those roadblocks. Using local interference patterns to bypass back propagation or leveraging the brilliant mechanics of time reversed optical waves to let the physics calculate its own complex gradients. entirely on its own,</p>
    <p>leading to a future defined by elephant-sized optical supercomputers, rendering traditional data centers obsolete and smartphone lenses that physically process intelligence using nothing but ambient light. It really forces you to rethink what a computer actually is.</p>
    <p>It really does.</p>
    <p>But before we wrap up, there is one final unexamined thread tucked away in this research that I think pushes this entire conversation over the edge.</p>
    <p>Ah, yes. The biological substrates.</p>
    <p>Yes. The paper briefly details how a specific type of PNN called reservoir of our computing is currently being tested on biological substrates. Specifically, researchers are experimenting with octopus inspired soft robotic arms,</p>
    <p>which is wild. Using the physical flesh of a robotic arm to perform mathematical computations,</p>
    <p>right? Because the fundamental rule of this new paradigm is that any sufficiently complex nonlinear physical system can be used as a reservoir for computation.</p>
    <p>Right? You input data by physically moving or stimulating the soft material and the chaotic physical dynamics of the synthetic muscle actually perform the mathematical transformation.</p>
    <p>So the thought we want to leave you with today is this. If physical neural networks can be built out of any complex physical system, what happens when we inevitably move from synthetic polymers to the biological dynamics of living cells?</p>
    <p>It’s a profound question. If we can train light and we can train sound waves and we can train synthetic muscle to do AI, what happens when we start training a biological neural culture in a petri dish to perform the exact same comp? computations. Where exactly do we draw the line between artificial intelligence and biological programming?</p>
    <p>That is a profoundly unsettling and thrilling concept to mull over. As we search for the absolute limits of computational efficiency, we might find that the ultimate hardware isn’t an elephant-sized array of lasers. The ultimate hardware might be biology itself. The blueprint for how we process information is being entirely rewritten, and the physics of the universe is doing the math.</p>
    <p>It’s an exciting time to be following this space. It truly is. Thank you for joining us on this deep dive. Stay insanely curious and we will catch you next time.”</p>
  </div>
</details>
