---
layout: post
title: "Self Improving AI: Quantum Bootstraps"
date: 2026-04-09 16:47:41 +0000
permalink: /p/self-improving-ai-quantum-bootstraps/
description: "In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way."
image: "/assets/substack/images/5af56ecf-3237-4879-9cdf-f8970255-6262d5a96673.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-04-09-self-improving-ai-quantum-bootstraps.mp3"
audio_duration: 1406
audio_bytes: 16871060
original_url: "https://amicusai.substack.com/p/self-improving-ai-quantum-bootstraps"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives. To supplement, I provide commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/5af56ecf-3237-4879-9cdf-f8970255-6262d5a96673.png" alt="" loading="lazy" decoding="async">
</figure>

<p>A 2018 PRX paper</p>

<h2>Commentary</h2>

<p>At first, I was very skeptical of the approach in this paper. It suggests an oracle-type approach as training data, which normally directly leads to generalization. However, this group specializes in putting physical guardrails on their machine learning, in this case, really actually targeting the 3-qubit guarantee, which is a theoretic guarantee on error correction. </p>

<p>The part where they designed the reward function resonates with me because it echoes the effort I had to spend in my paper on crafting a reward function. It boils to designing intermediate rewards while keeping physical guardrails for reality checks. </p>

<a class="related-embed-card" href="/p/will-ai-help-physics-research/">
  <span class="related-embed-label">Related Post</span>
  <span class="related-embed-title">Will AI Help Physics Research?</span>
  <span class="related-embed-desc">In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</span>
</a>

<p>The payoff in this paper, however, is quite impactful in that it almost mimics a Star Trek computer being able to adapt it to an enemy error correction on the fly, dynamically. This type of dynamic control to enable quantum computing seems like a regime breaker, however, I don’t know if I’ve seen it more widely adopted in the industry. </p>

<p>If there’s one part I would have liked more, it would have been the negative results they had in designing the reward function, as it really seems this reward function leads to a lot of emergent properties. it may be they didn’t motivate the reward function well, instead acting from intuition</p>

<h2>NotebookLM podcast and transcript (Google AI transcription)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">23:26</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-04-09-self-improving-ai-quantum-bootstraps.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-04-09-self-improving-ai-quantum-bootstraps.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">23:26 listen · 147 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Imagine building a machine that is so. I mean, so incredibly delicate, so unfathomably sensitive that just looking at it wrong causes it to completely break. Right. </p>
    <p>And we don’t mean dropping it. </p>
    <p>No, exactly. Not dropping it, not hitting it with a hammer, just measuring it, just looking at it. That is the actual everyday reality of quantum computing right now. </p>
    <p>It’s wild. It really is a profound engineering paradox. </p>
    <p>Welcome to the deep dive. Today we are exploring a scenario that honestly sounds like science fiction, but it’s happening right now and the most advanced physics labs in the world. </p>
    <p>Yeah, because we’re trying to harness these fundamental building blocks of the universe, right? To perform calculations that would take a normal computer millions of years. </p>
    <p>But the universe really does not want us to touch those building blocks. </p>
    <p>No, it actively fights back. </p>
    <p>It totally does. And our source material today takes us straight to the front lines of that fight. We are diving into a really groundbreaking paper from the Max Planck Institute. It’s titled reinforcement Learning with Neural Networks for quantum Feedback. </p>
    <p>That’s the. </p>
    <p>One. And our mission for this deep dive is to unpack how physicists are using artificial intelligence, specifically reinforcement learning, to autonomously discover ways to protect quantum information from destroying itself. </p>
    <p>The overarching theme here, I think, is a transition of power. You know, historically, humans have had to manually engineer every single defense mechanism for these quantum systems, right? But now the machines are inventing the strategies entirely on their own. They’re discovering solutions that human physicists simply could not see. </p>
    <p>Which is incredible. And for you listening, I want to establish our ground rules right up front. You do not need a PhD in quantum mechanics to grasp the magnitude of this. Definitely not. We’re going to bypass all the dense math today to reveal the underlying logic of how machines learn to invent their own science. But. But before we can appreciate the AI’s brilliant solution, we have to deeply understand the seemingly impossible physics problem it was actually built to solve. </p>
    <p>We have to start with the fragile qubit. </p>
    <p>Yes, let’s start there. </p>
    <p>So a classical computer bit the kind running the device you’re using to listen to this right now is binary. It’s definitively either a zero or a one. </p>
    <p>Like a coin sitting flat on a table. </p>
    <p>Exactly. It’s either heads up or tails up. But a quantum bit or qubit can hold an arbitrary state. It exists in what we call a superposition. </p>
    <p>Meaning it functions as a complex combination of zero and one simultaneously. </p>
    <p>Right? If the classical bit is that coin flat on the table, the qubit is a coin spinning rapidly in the air. </p>
    <p>I love that analogy. </p>
    <p>And this ability to hold multiple possibilities at once is where the massive computational power of a quantum computer comes from. </p>
    <p>But a spinning coin is incredibly easy to knock over. Which brings us to a little thing called decoherence. </p>
    <p>Decoherence is essentially the ambient noise of the universe. Heat. Electromagnetic fluctuations, stray cosmic rays. </p>
    <p>Or even just like the magnetic field from a piece of lab equipment nearby. </p>
    <p>Oh, absolutely anything. And when this environmental noise interacts with the qubit, that fragile spinning coin is bumped, the superposition collapses. </p>
    <p>And the quantum information you were trying to calculate is just irreversibly corrupted. It’s gone, it’s gone. So to prevent this, scientists use quantum error correction or qsc. Let’s contextualize what Qsc actually asks us to do. Trying to protect a qubit from decoherence is kind of like trying to carry a perfectly intact snowflake through a hurricane blindfolded. </p>
    <p>That is painfully accurate, right? </p>
    <p>You have to constantly adjust your hands to block the wind, but if you squeeze too hard, you melt it yourself. Qsc is the strategy physicists use to try and win that chaotic game. </p>
    <p>That captures the sheer scale of the problem perfectly. Because in practice, Qsc involves a highly choreographed dance. You can’t just measure your main qubit to see if an error occurred. </p>
    <p>Because measuring it collapses the superposition. You squeeze the snowflake. </p>
    <p>Exactly. You melt it. So instead you have to apply specific logic gates to tangle your main qubit with extra disposable helper qubits. Okay, you then measure those helper qubits to detect if an error occurred on the main one. And finally, you apply corrective gates based on what you found. </p>
    <p>And finding the perfect sequence of those gates and measurements from scratch is a literal combinatorial nightmare. </p>
    <p>Oh, it’s mind boggling. </p>
    <p>At every single microsecond, you have dozens of possible operations you could apply to dozens of different qubits. The branches of possibility just multiply exponentially. Okay. If you have, say, ten qubits and ten possible actions within a fraction of a second, the number of potential pathways outnumbers the atoms in the observable universe. </p>
    <p>Which means a brute force search like having a computer test. Every possible combination of gates to find the best defense is mathematically impossible. </p>
    <p>You just can’t do it. But wait, don’t physicists have traditional control methods. Like, uh. What is it, Jerry? </p>
    <p>Yeah. Great. Ray. It stands for gradient descent pulse engineering. It exists, but it optimizes the smooth analog shape of a single microwave pulse. It’s a continuous control method. </p>
    <p>Ah. </p>
    <p>So it completely fails when confronted with the discrete adapt on the fly branching decision trees you need. When a measurement suddenly reveals a localized error. </p>
    <p>You need a system that can react dynamically, something that can register a blip on detector three and instantly realize, oh, I need to flip qubit four, but only if detector one remains quiet. </p>
    <p>Exactly. It requires an agent capable of learning from feedback adapted to measurement outcomes, and that specific requirement led the researchers at the Max Planck Institute directly to reinforcement learning. </p>
    <p>The same underlying framework that famously mastered staggeringly complex games like Go and Chess. </p>
    <p>Yes, the AI interacts with an environment, takes an action, and receives a reward or a penalty, and it gradually learns the optimal strategy. </p>
    <p>So in a board game, the AI places a piece, observes the entire board, and calculates its next move to maximize the chance of winning. Applying that to quantum physics seems, I mean, incredibly logical on the surface. </p>
    <p>On the surface, yes. </p>
    <p>But reading through the methodology of this paper, we hit a massive paradox. Reinforcement learning inherently needs to see the environment to learn the rules. But as we just established in quantum mechanics, fully looking at the environment destroys the information. </p>
    <p>This is the core tension they had to resolve in a fully observed environment. Reinforcement learning thrives. The AI agent knows the exact coordinates of every piece, right? But a real quantum experiment is a strictly partially observed environment. Because of the laws of physics, you just cannot continuously monitor the full state of the system. </p>
    <p>You only get tiny, limited glimpses through those periodic measurements of the helper qubits. </p>
    <p>Exactly. </p>
    <p>So if you’re listening to this and wondering how on earth do you train a machine to master a game while blindfolded? You aren’t alone. </p>
    <p>It’s a huge problem. </p>
    <p>The researchers had to get incredibly creative here. They bypassed the paradox by inventing a two stage learning process a teacher student dynamic, right? </p>
    <p>So the first stage happens entirely inside a computer simulation. And because it’s a simulation, the researchers can temporarily suspend the restrictions of quantum mechanics. </p>
    <p>Oh that’s. </p>
    <p>Clever. Yeah. They build a state aware teacher network and grant it godlike knowledge of the simulated quantum evolution. </p>
    <p>Okay. Godlike knowledge. What does that actually look like? </p>
    <p>This teacher receives a complex mathematical matrix representing the exact uncollapsed probability map of the entire quantum state at every single microsecond. </p>
    <p>Wow. So the teacher gets the ultimate cheat code. It sees the whole board completely unhidden everything. And it uses standard reinforcement learning, playing millions of simulated games to figure out the perfect sequence of protective gates. But a teacher that relies on godlike data is completely useless in a real physical lab, right? Because a real lab can’t provide that hidden matrix. </p>
    <p>Exactly. The teacher’s only purpose is to act as an instructor for the second stage, which is the student network. Okay. And this student is built differently. It’s a recurrent neural network specifically utilizing long short term memory or Lstm neurons. Got it. The student is trained via supervised learning. Its goal is simply to mimic the actions the teacher takes, but the critical constraint is that the student is only allowed to see what a real physical experiment would output. </p>
    <p>Which is just the binary 0 or 1 results of the measurements. That’s it. Just tiny flashes of information, barely a fraction of the total picture. </p>
    <p>But the student’s Lstm architecture is the key here. Unlike a standard neural network that only looks at the present moment, an Lstm maintains an internal memory of the past. </p>
    <p>Oh, so it remembers the history of those tiny flashes. </p>
    <p>Exactly over millions of training cycles. It learns to correlate a specific sequence of flashes with the exact corrective move the teacher makes. It slowly builds a mathematical intuition for what the invisible quantum state must look like, entirely based on the sparse clues it gathers over time. </p>
    <p>Okay, I have to pause here because something fundamental about the setup felt, I don’t know, floored when I was reading the source material. </p>
    <p>Oh? How so? </p>
    <p>Well, if the teacher network has absolute godlike knowledge of the simulated state from the very beginning, why doesn’t it just cheat? I mean, we know AI always finds the laziest possible route to a reward. What is stopping the AI from just looking at the initial quantum state, committing it to memory, letting the noise completely destroy the simulated qubit, and then just completely rebuilding a fresh copy from its own memory right at the end to collect its points. </p>
    <p>That is a phenomenal observation. And it highlights a known trap in machine learning, right? Because if the AI can simply memorize and reconstruct, it learns absolutely nothing about quantum error correction. It’s just performing a digital magic trick. </p>
    <p>Yeah, exactly. So how did they stop that? </p>
    <p>The researchers actually anticipated this exact lazy behavior. And their workaround is honestly one of the most brilliant parts of the paper. They forced the AI to evolve all possible starting states simultaneously. </p>
    <p>Wait. All possible states. But conceptually, a qubit can hold an infinite number of superpositions. You can’t simulate infinity. </p>
    <p>You don’t have to. You only have to simulate four specific foundational states. Okay. Think of all possible qubit states as locations on a globe. The pure zero seat is the North Pole, the pure one state is the South Pole. </p>
    <p>And the other two. </p>
    <p>The other two states are specific points on the equator, representing maximum superpositions. The underlying mathematics of quantum mechanics dictate that if a sequence of defensive gates successfully protects those four extreme points simultaneously, that same sequence will automatically protect any other location on the globe. </p>
    <p>Oh, wow. So they trained the AI on all four extremes at once. </p>
    <p>Exactly. The AI has no idea which specific state the qubit is actually holding during the simulation. It’s forced to invent a universal one size fits all sequence of defensive moves. </p>
    <p>That is so smart it becomes physically impossible for the AI to cheat by memorizing a single starting point, because a move that rebuilds the North Pole would instantly destroy the South Pole. </p>
    <p>Precisely. The AI is forced to engage with the actual physics of the noise rather than the identity of the data. </p>
    <p>Amazing. Okay, so we now have a robust two stage brain, a teacher that sees everything and can’t cheat. Paired with a student that learns to operate in the dark using memory. But this architecture immediately collides with another massive hurdle, right? Designing the grading system. If you build a flawed reward system, the AI will simply refuse to learn. </p>
    <p>It will just give up because a student only learns if they get a grade. That makes sense. Yeah, in a standard board game, The reward is binary. You win, you get a one, you lose, you get a zero. But if we try to apply that here, it completely falls apart. </p>
    <p>Why is that? </p>
    <p>Well, if you tell the AI, you only get a reward if the final quantum state flawlessly matches the initial state after 200 microsecond steps, it will never make any progress. The probability of an untrained randomized neural network accidentally guessing a flawless 200 step quantum correction sequence is less than 1 in 1,000,000,000,000. </p>
    <p>Wow. So it’s literally statistically impossible. </p>
    <p>Completely. The AI will output random gibberish, receive a score of zero, output different gibberish, receive another zero, and never receive the feedback necessary to know which direction leads to improvement. </p>
    <p>Right? And the source material points out that a binary reward actually encourages what they call the trivial strategy. </p>
    <p>Ah yes, the trivial strategy is the AI deciding to do absolutely nothing. It just leaves the qubit alone to slowly decay from the ambient noise. </p>
    <p>Wait, really doing nothing is better. </p>
    <p>To the A’s logic. Yes, doing nothing often yields a better score than a half finished attempt at error correction. Because if the AI applies a few entanglement gates to the helper qubits but doesn’t know the correct sequence to untangle them, it actively accelerates the destruction of the quantum information. </p>
    <p>Oh, I see the AI does the math and goes, if I try to fix this and mess up the sequence, I destroy the data instantly and get a zero. If I just stand here with my hands in my pockets and let the universe slowly degrade it, the data survives a little longer and I get a 10% score. Okay, I’ll just stand here. </p>
    <p>Exactly. It creates a massive, seemingly insurmountable barrier to learning. </p>
    <p>So how did they get past it? </p>
    <p>Overcoming this required inventing an entirely new metric to grade the AI, which the researchers called recoverable quantum information, or recursion. </p>
    <p>Okay, let’s ground this for a second. So grading an AI with a binary win lose metric is like grading a student in a creative writing class by only giving an A for a published best selling novel and an F for literally everything else, including a brilliant first draft, right? </p>
    <p>Student just quit writing. </p>
    <p>Exactly. But Tricky Toddler is like grading that stewed on whether the core plot is still intact in their rough draft. As long as the narrative hasn’t been permanently deleted, they get points. </p>
    <p>That’s a great way to put it. Yeah. What’s fascinating here is the underlying mechanism of how tricky toddler works. It relies on a concept called trace distance. </p>
    <p>Trace distance. </p>
    <p>Yeah. Trace distance measures the worst case distinguishability of two quantum states that started out as complete opposites. </p>
    <p>Let’s translate trace distance really quick. Imagine you have two completely different colors of paint pure white and pure black. As environmental noise creeps in. They both start muddying, turning into shades of gray. Trace distance is essentially a mathematical tool that measures how much of the original black or white identity is left before the two puddles become the exact identical, indistinguishable shade of gray. </p>
    <p>That perfectly illustrates the physics. Toki measures whether the original quantum information has been irreversibly lost to the environment, meaning states have blurred beyond recognition, or if that information is just temporarily scrambled right. </p>
    <p>Temporarily hidden. </p>
    <p>Yes, often in AI’s incomplete sequence will tangle the information up into a very complex, messy, many qubit state. It looks like garbage to a standard metric, but Tokugawa looks at the trace distance and realizes, wait, the distinct information is still in there. It’s just hidden. A perfect decoder could theoretically untangle this. </p>
    <p>So even if the qubit looks like a total mess, if the AI hasn’t permanently lost the data to the ambient room temperature, the metric detects that hidden structural integrity and gives the AI slightly higher score. It leaves a trail of breadcrumbs. </p>
    <p>Exactly. It transforms a cliff face into a gentle slope. The AI receives continuous incremental rewards for partially successful sequences, allowing it to climb the gradient of learning step by step, rather than needing to guess a 1 in 1,000,000,000,000 sequence on the first try. </p>
    <p>Okay, so they have the teacher student architecture. They have the four state training to prevent cheating. They have the trait collect trace distance reward system to guide the learning. They finally hit the power button. What did this machine actually invent when they turned it loose on the simulated universe? </p>
    <p>The outputs were extraordinary, initially without any human hints, without access to any preprogramed physics textbooks, the AI autonomously rediscovered the three qubit repetition code. </p>
    <p>We need to explain what that actually is because it’s a foundational concept in the field, right? </p>
    <p>So the three qubit repetition code is a strategy where the logical information of one qubit is distributed across three physical qubits. To check for errors without looking directly at the data, you perform parity measurements using extra helper qubits, which are called ancilla qubits. </p>
    <p>So an ancilla qubit acts like a canary in a coal mine. You temporarily link the canary to your main data qubits. If a noise error has flipped one of your data qubits, the canary changes state. You then measure the canary. The canary tells you an error happen, but it doesn’t tell you what the actual underlying data is. Keeping the superposition safe. </p>
    <p>Perfectly said. And the AI figured out the exact precise sequence of entanglement gates and parity measurements required to orchestrate that canary system entirely from scratch. </p>
    <p>Unbelievable. </p>
    <p>But rediscovering a textbook code was just the baseline. A textbook assumes an idealized, perfect laboratory. Yeah, real quantum hardware is messy and constrained. </p>
    <p>And here’s where it gets really interesting. The AI truly flexes its muscles here. The researchers tested it on a highly restricted hardware simulation. Imagine the qubits aren’t sitting in a neat cluster, but are arranged in a single file line, like a chain only nearest neighbors can interact. To make it worse, only one specific spot on the entire chain has a measurement detector a human physicist would struggle immensely to design a fluid error correction sequence for such a clunky, restrictive setup. </p>
    <p>But the AI adapted seamlessly. It invented a dynamic strategy that acted like a bucket brigade. It learned to continually swap the quantum information up and down the chain of qubits, ensuring the right pieces of data arrived at the single measurement detector at exactly the right time to check for errors. </p>
    <p>And then it just shuffled the data back to apply the correction. </p>
    <p>Exactly. It engineered its own logistics network. And when the researchers intentionally introduced faulty hardware into the simulation like detectors that occasionally lied about what they measured, the AI didn’t just fail. </p>
    <p>It organically learned the concept of redundancy. </p>
    <p>Yes, it stopped relying on a single measurement per cycle, spontaneously began taking up to six measurements per cycle, cross-referencing its own and silicon arrays to double check their work before committing to a corrective action. </p>
    <p>That is blowing my mind. The researchers actually wanted to understand exactly how the student network was making these brilliant leaps in logic, right? To do this, they used a visualization technique called t e. </p>
    <p>S t e. </p>
    <p>Which stands for t distributed Stochastic neighbor embedding. That is a heavy piece of jargon, but essentially the student A’s brain has, what, 300 artificial neurons firing in complex patterns. Correct. Looking at that, raw data is just staring at visual static. So t-SNE is a mathematical algorithm that compresses that 300 dimensional cloud of thought into a flat 2D topographical map, so humans can actually read it, right. </p>
    <p>And when they projected the AI’s neuron activations onto this 2D map, they could literally watch the AI’s thought process unfold. </p>
    <p>What did it look like? </p>
    <p>They observed distinct clusters of neuron activations forming tight loops. During a normal, relatively quiet cycle. The AI’s thoughts would circle reliably through a standard routine. </p>
    <p>But the instant the AI detected an unexpected complex error from its measurements. The topographical map showed the neural activation spike violently out of its normal valley. The AI would jump out of its loop, execute a highly customized, dynamically generated sequence of corrective gates to fix that specific anomaly, and then seamlessly drop back into its standard routine. </p>
    <p>It acts as an incredibly robust autonomous control system. However, if we connect this to the bigger picture, the most profound discovery detailed in the source material occurred when the researchers, through spatially correlated noise at the AI. </p>
    <p>Correlated noise is a nightmare instead of a random heat fluctuation hitting one qubit. Imagine a fluctuating magnetic field that washes over the entire quantum chip, subtly altering the phase of multiple qubits at the exact same time. </p>
    <p>It’s devastating, and traditional human design methods like dynamical decoupling often fail completely here, right? The math required to track a globally fluctuating environment across multiple qubits in counteract it simultaneously. It’s just staggering, right? To write the equations for that requires knowing the exact Hamiltonian, the master mathematical formula that describes the total energy and evolution of the system. </p>
    <p>But the AI didn’t care about the Hamiltonian. </p>
    <p>Not at. </p>
    <p>All. It realized entirely through trial and error that it could use those extra ancillary bits. The Canaries not just for checking data errors, but as environmental probes. </p>
    <p>Exactly. It started measuring the outer qubits to track the microscopic fluctuations of the magnetic field in real time. It then applied adaptive phase shifting corrections to the inner data qubits based on the history of those magnetic fluctuations. This perfectly illustrates the concept of a model free approach. The AI does not need a theoretical framework. It doesn’t need the master mathematical equation. It simply interacts empirically with the environment. </p>
    <p>It learns that when sensor A reads a certain value, action B preserves the state exactly. </p>
    <p>It outputs tailor made hardware instructions that perfectly counter the noise without ever actually understanding the physics behind it. </p>
    <p>It is learning advanced physics entirely by feel. </p>
    <p>Pretty. </p>
    <p>Much. Let’s briefly synthesize this journey for you. Listening. We went from the immense fragility of quantum superpositions and the impossible combinatorial math of protecting them, to exploring how physicists built a clever two stage architecture, a simulated teacher training a memory based student. Right. And we saw how they guided it using the trace distance logic of the 4K reward system to prevent that lazy, trivial strategy. </p>
    <p>Which resulted in an autonomous AI capable of inventing hardware specific quantum error corrections from scratch. </p>
    <p>Outperforming textbook methods, and adapting to chaotic real world noise. </p>
    <p>The implications for the industry are just massive, as companies build new idiosyncratic quantum chips with weird layouts and unique noise profiles. We no longer have to wait decades for human theorists to painstakingly handcraft error correction codes for each specific device. </p>
    <p>We can simply plug the chip’s parameters into the AI, and the machine will figure out the optimal defense strategy itself. </p>
    <p>Exactly. The machines can figure it out for themselves. </p>
    <p>You are now officially well informed on the absolute cutting edge of how artificial intelligence is accelerating quantum computing. But this entire deep dive leads to a rather provocative question, something for you to mull over as we wrap up. Oh, if neural networks can autonomously discover quantum error correction strategies that are simply too mathematically complex for a human to brute force. What happens when we ask these same systems to design the quantum algorithms themselves? </p>
    <p>Wow. </p>
    <p>Right? Are we approaching an era of science where the most advanced physics in the world is running on machines, and humanity simply has to trust the results, because our own brains literally cannot comprehend the blueprints. </p>
    <p>We are already using black box machines we barely understand to protect other black box machines that break if you so much as measure them. It is a fascinating frontier. </p>
    <p>It’s a wild thought to end on. Thanks for diving deep with us. ”</p>
  </div>
</details>
