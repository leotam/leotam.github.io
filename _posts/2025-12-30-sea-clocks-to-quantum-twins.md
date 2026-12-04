---
layout: post
title: "Sea Clocks to Quantum Twins"
subtitle: "The Twin Paradox Goes Quantum: Testing Time at Its Limits"
date: 2025-12-30 14:11:37 +0000
permalink: /p/sea-clocks-to-quantum-twins/
description: "The Twin Paradox Goes Quantum: Testing Time at Its Limits"
image: "/assets/substack/images/78e37c1a-3544-49d9-82f9-6d8b6c34-70d1abe8bc10.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-30-sea-clocks-to-quantum-twins.mp3"
audio_duration: 942
audio_bytes: 18832856
original_url: "https://amicusai.substack.com/p/sea-clocks-to-quantum-twins"
---

<p>This our special holiday series on quantum gravity, with a grand holiday surprise planned! Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my PhD training at Yale University.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/78e37c1a-3544-49d9-82f9-6d8b6c34-70d1abe8bc10.png" alt="" loading="lazy" decoding="async">
</figure>

<p>Nature Scientific Reports, 2015</p>

<h2>Commentary</h2>

<p>This is such a lovely topic. This continues a very old English tradition of John Harrison fame, which is the longitude problem. Originally ships that navigated had trouble determining longitude accurately, and it was a huge problem until they could make a clock that could hold time even on the rough seas. This takes that issue of holding time to its furthest conclusion, now a traveling clock that undergoes non-linear acceleration like you would find in the traveling twins paradox, and simulating that in hardware using superconducting quantum interference devices or SQUIDs. </p>

<p>They then turn it into this wonderful trade-off of an engineering problem between mixing modes and the dynamical Casimir</p>

<p> effect, which is photons are spontaneously created at relativistic speeds. There’s even a regime where the relativistic dynamic cashmere effect can benefit you by opposing the mode mixing, thus showing that extra degrees of freedom can lead to ingenious engineering. Then at the end they turn it all back onto the lab bench by testing their theoretical model of a traveling clock on near-term quantum hardware. This is just a wonderful thread in physics of theory that can actually be tested in the laboratory. And not only that, possibly have wide-ranging practical applications.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">15:42</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-30-sea-clocks-to-quantum-twins.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-30-sea-clocks-to-quantum-twins.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">15:42 listen · 118 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“We live in a world that is just well it’s governed by precision and sometimes that precision is so extreme it starts to challenge our fundamental understanding of physics.</p>
    <p>It really does.</p>
    <p>I mean think about your life right now. The synchronization you need for GPS high frequency stock trading</p>
    <p>or even just streaming this deep dive without any lag.</p>
    <p>Exactly. None of this works without exquisite ridiculously accurate timekeeping.</p>
    <p>And that standard is constantly being pushed. For decades we’ve been using atomic clocks. But the new frontier is quantum clocks.</p>
    <p>Okay,</p>
    <p>the ones based on the optical transitions of specific ions or or neutral atoms. They’re not just accurate. They’re aiming for the Heisenberg limit,</p>
    <p>which is the absolute fundamental boundary, right? The ultimate limit that quantum mechanics imposes.</p>
    <p>You literally cannot measure time better than this limit allows. It’s the physical end of the road.</p>
    <p>Okay, so let’s unpack this. We’ve achieved such incredible accuracy that we’ve actually moved past, I guess, the classical barriers of engineering and We’ve run headlong into the deep physics of Einstein’s relativity.</p>
    <p>Exactly. I mean, Einstein’s theory becomes relevant even in the clocks we have right now on Earth.</p>
    <p>Really?</p>
    <p>Yeah. We’ve reached a point where time dilation effects, the literal warping of time because of gravity can be measured if the clock’s components are separated by less than one meter.</p>
    <p>Less than a meter.</p>
    <p>Think about that. A difference in elevation shorter than your arms creates a detectable difference in how time flows.</p>
    <p>So, If we want to build the next generation of clocks, say for space-based navigation systems or or deep space probes,</p>
    <p>those clocks are going to experience massive relative speeds and huge gravitational differences. So, we must account for relativity or they’ll drift wildly out of sync.</p>
    <p>But here is the central tension. This is the missing link in our current understanding. Okay,</p>
    <p>the theoretical models for for virtually all current quantum clock designs, they’re based on non-relativistic quantum mechanics.</p>
    <p>So, they’re treating the clock like it exists in a static flat universe.</p>
    <p>Precisely. They’re ignoring the motion and the gravity that we know will fundamentally affect them once they are truly ultra precise and you know deployed in a dynamic environment like space.</p>
    <p>So the problem isn’t that our current clocks are bad. It’s that the mathematical language we use to design them is fundamentally incomplete for the environment they’re going into.</p>
    <p>Right?</p>
    <p>It’s like trying to build a modern cruise ship using only a static bluepint. print of a raft.</p>
    <p>That’s a great analogy. And what’s fascinating here is that to properly combine those two massive concepts, quantum effects and relativistic effects, we need to use quantum field theory, QFT, in curved spacetime.</p>
    <p>A pretty sophisticated framework.</p>
    <p>Oh, very. Yeah.</p>
    <p>It’s where light and matter are treated as quantized fields, but the underlying space-time geometry is still classical. And this is essential for figuring out how relativistic motion and gravity fundamentally change the ultimate precision bound of a quantum clock.</p>
    <p>That said, That’s our mission for this deep dive. We are exploring the science that dictates the limits of time itself. And we’re focusing on a study that used QFT to put these ultraprecise clocks through a relativistic stress test.</p>
    <p>To do this, the researchers needed a generalized model, something that was both quantum and relativistic. They chose a fundamental system, a localized quantum system with periodic dynamics,</p>
    <p>which is I mean the most basic definition of a clock you can have.</p>
    <p>It is.</p>
    <p>And specifically, how did they construct this theoretical thing. What was the clock and what was telling the time?</p>
    <p>They modeled it as a single fundamental mode of a quantum field that’s confined within a cavity. So essentially a small defined quantum box. Imagine a tiny light resonator</p>
    <p>and the clock’s pointer.</p>
    <p>The pointer what tells the time is the phase of the electromagnetic field inside that cavity mode. So time estimation becomes a problem of measuring this phase as accurately as you possibly can.</p>
    <p>That setup lets us track the quantum state. But to test reltavistic motion in gravity. You can’t just move this quantum box slowly. You need acceleration to really bring relativity into focus.</p>
    <p>That’s right. They chose a very specific and complex trajectory to maximize the relativistic effects. The theoretical clock under goes a round trip composed of six segments.</p>
    <p>Six.</p>
    <p>Yep. Four segments of intense non-uniform acceleration and then two segments of inertial so constant velocity motion. This whole trajectory is designed to mimic the famous scenario from relativity,</p>
    <p>the traveling twin and the twin paradox.</p>
    <p>Exactly.</p>
    <p>So, we’ve essentially sent a quantum clock twin on a high-speed round trip just to see how its timekeeping ability degrades that gives us our framework. Now, let’s get to the heart of it. How does this complex high acceleration motion actually break the clock’s fundamental precision?</p>
    <p>Well, the effects are linked by the equivalence principle, which is critical here. It tells us that non-uniform acceleration like the path our clock took is physically equivalent to experiencing a non-uniform gravitational field.</p>
    <p>Ah, so what affects precision during acceleration also affects precision in gravity. They’re two sides of the same coin.</p>
    <p>Exactly. And the mechanism for measuring this change in precision is where we bring in the tools of quantum metrology. Right.</p>
    <p>Specifically, we introduced the quantum fisher information or QFI.</p>
    <p>Okay, let’s break that down. Forget the complex math for a moment. Qfi is like the absolute report card for your clock.</p>
    <p>That’s a good way to think about it. It tells you the best precision you could possibly achieve given the fundamental laws of quantum mechanics.</p>
    <p>So if the QFI drops, it means quantum mechanics itself is telling you sorry you physically cannot measure time as accurately as you could before.</p>
    <p>Precisely. The QFI quantifies the maximum precision you can get when estimating a parameter in this case the phase or time. If the QFI goes down the maximum achievable precision goes down. It’s dictated by something called the Kramer inequality.</p>
    <p>So we need to track how this non perform acceleration makes that crucial QFI score just plummets, right?</p>
    <p>Okay, so the motion causes the QFI to drop. How physically? What does that turbulence do to the pristine electromagnetic field inside the cavity?</p>
    <p>There are two main culprits and they both arise directly from the relativistic motion. First, you get mode mixing.</p>
    <p>Mode mixing.</p>
    <p>The rapid non-uniform motion acts like a shock wave. It generates mixing between the main organized clock mode and the higher unused quantum modes inside the cavity.</p>
    <p>It’s like taking a perfectly tuned musical instrument and just rattling it so hard that all the different strings start vibrating together in a chaotic mess.</p>
    <p>Yes, exactly. That chaos degrades the purity of your clock signal.</p>
    <p>That makes intuitive sense. Chaos equals less clarity. But you said there were two culprits. The second one is far wilder.</p>
    <p>It is. The second cause is the generation of new particles. This is a genuine quantum phenomenon known as the dynamical casmir effect.</p>
    <p>Wait, hold on. Motion itself creates particles? That’s Sounds like something out of science fiction.</p>
    <p>It is wild, but it’s a confirmed effect of QFT. Imagine the quantum vacuum inside the cavity. It’s not truly empty. You know, it’s a sea of virtual particles constantly popping in and out of existence. When the cavity has rapid non-uniform acceleration, the boundary conditions, the walls of the box are effectively changing their positions at near light speed. This change disturbs the vacuum so violently that it shakes out real measurable photons inside the cavity. So shaking the box makes light appear out of nothing. And those random newly created photons then ruin the delicate signal of our clock by adding noise.</p>
    <p>That’s it. It’s astonishing. And here’s a crucial detail the researchers noted. The QFI is only affected by this mode mixing and particle creation induced by changes in acceleration.</p>
    <p>The jerk, the non-uniformity,</p>
    <p>right? Uniform steady state motion or inertial movement by itself doesn’t degrade the fundamental QFI. You need to change the dynamic aspect of the trajectory. to actually modify the quantum limits.</p>
    <p>So the engineering challenge is specific. It’s not the speed. It’s the turbulence of starting, stopping, and turning that limits the precision. So now we need to look at the practical side. When you’re faced with this relativistic turbulence, which quantum states actually perform best</p>
    <p>in a perfect static environment, no motion, no gravity, the optimal starting state for time estimation is what’s called the squeezed vacuum state.</p>
    <p>The squeezed vacuum.</p>
    <p>This state maximizes the QFI by mathematically pushing all the available quantum energy into reducing phase uncertainty. It gets you the best possible precision allowed by the Heisenberg limit. It’s the theoretical gold standard.</p>
    <p>But the real world as modeled by QFT and relativity is anything but static. So what happens when we subject that squeezed vacuum clock to the relativistic round trip?</p>
    <p>And this is where the profound design problem emerges. Motion induces a significant suppression of that delicate squeezing parameter. The squeezed vacuum state is found to be highly sensitive to motion induced degradation.</p>
    <p>That feels profoundly counterintuitive. Why does the theoretical gold standard fail so dramatically? Is it just too delicate to handle the turbulence?</p>
    <p>Essentially, yes. It’s a fragility issue. All that effort you put into reducing uncertainty in one place makes the state hyper sensitive to external noise and the mode mixing from acceleration.</p>
    <p>So the state that is mathematically perfect with no motion becomes a huge liability when you introduce real world relativistic effects.</p>
    <p>It does. It’s a massive finding for anyone designing ing future space clocks.</p>
    <p>So if the gold standard fails, what’s the alternative? What do we use instead?</p>
    <p>Well, in contrast, coherent states, which are really just the quantum description of a classical light field, much less sophisticated, are generally more robust.</p>
    <p>They handle the turbulence better,</p>
    <p>much better. They sacrifice a little bit of that theoretical maximum precision for superior resilience in a noisy, relativistic environment, which makes a lot of sense from an engineering perspective, right?</p>
    <p>It’s a trade-off.</p>
    <p>And we found that for the regime that’s interesting for actual clock purposes where the mean photon number is greater than one, the degradation of a coherent state is largely independent of that initial photon number. They’re just tougher.</p>
    <p>Okay, so coherent states are the safe bet for a traveling clock. But there’s an even more surprising, even more counterintuitive finding here about the really low power states.</p>
    <p>This raises a fascinating question. What happens if you start with virtually no energy in your clock at all?</p>
    <p>Right?</p>
    <p>The surp urprising result is that for initial states with a very low number of photons or even starting from the quantum vacuum state were one in a dollars the dynamical casemir effect</p>
    <p>particle creation from motion</p>
    <p>that can actually be dominant enough to increase the QFI.</p>
    <p>So the very motion that typically breaks precision can for a brief moment in this low power regime actually enhance it.</p>
    <p>It flips the script entirely. The trip itself generates a specific type of quantum squeezing inside the cavity. Now if you start with a high energized clock, that induced squeezing is just noise. But if you start with practically nothing, the motion generates just enough quantum information to push the state toward optimality, increasing the clock’s precision.</p>
    <p>Given these incredibly complex theoretical findings, the next big question for us Earthlings is, can we actually test this on Earth, or do we have to wait for a billion-doll deep space mission?</p>
    <p>Fortunately, we can stress test these results with current lab technology using superconducting resonators.</p>
    <p>So, we can access deep space physics right here in a lab. We can.</p>
    <p>How do you do that? How do you mimic relativistic acceleration moving a mirror at a significant fraction of the speed of light in a lab setting without tearing the whole thing apart?</p>
    <p>Well, instead of physically moving a mirror, you modulate the quantum boundary conditions. The setup involves a superconducting transmission line interrupted by two squids.</p>
    <p>Superconducting quantum interference devices,</p>
    <p>right? And these squids provide highly tunable boundary conditions. They effectively act as high-speed controllable mirrors for the photons trapped inside.</p>
    <p>Ah, so you don’t physically move the mirror, you modulate the magnetic field that defines the mirror’s quantum location.</p>
    <p>Exactly. Ultrafast variations of the magnetic flux threading those squeezed tubes can mimic the motion of a mirror at relativistic speeds. This lets the lab clock experience the exact same accelerated roundtrip trajectory, the twin paradox that we modeled theoretically.</p>
    <p>So we are running the twin paradox experiment, but instead of sending an astronaut twin into space. We’re just tricking a quantum field inside a superconductor. That is</p>
    <p>it is. But you know when you move from perfect theory to a real implementation, you always run into practical constraints.</p>
    <p>Of course,</p>
    <p>the biggest limitation in any real cavity is photon leakage. Photons will naturally tunnel out or be absorbed over time.</p>
    <p>And since photon leakage, losing your signal also degrades the QFI, that sets up a classic signal to noise trade-off, doesn’t it?</p>
    <p>It absolutely does. And this is where the engineers have to calculate a perfect travel itinerary. If you want a better signal, you increase the number of accelerated roundtrip trajectories. That increases the measurable phase shift, the useful data.</p>
    <p>But more trips also means more total travel time, which means more photon leakage.</p>
    <p>Right. So more leakage means you have fewer photons left in the cavity when you finally measure the phase shift, which severely degrades the overall precision.</p>
    <p>Is a balancing act.</p>
    <p>Precisely. The experiment becomes constrained by the physical integrity of the cavity. You have to find a sweet spot, a maximum number of trajectories you can afford before the cumulative leakage completely washes out your improved signal.</p>
    <p>So, we’ve taken this deep dive into QFT and curved spacetime, use the quantum FER information metric, and we found that motion fundamentally changes the rules of quantum clock design. It forces us to choose resilience over theoretical optimality.</p>
    <p>And what’s fascinating is that we confirmed that motion and gravity don’t just affect the clock rate, which You know, we already knew from classical relativity. They fundamentally modify the ultimate limits of precision imposed by quantum mechanics itself.</p>
    <p>The maximum amount of information you can extract is physically changed by acceleration.</p>
    <p>Yes. And the practical takeaway for clock builders is clear. While the squeezed vacuum state is theoretically the most precise in a static lab, it becomes a major liability under relativistic motion. It’s just too fragile.</p>
    <p>Whereas coherent states and surprisingly those low power states show far better result. resilience or even enhancement.</p>
    <p>And these findings derived from theory and now being tested in these lowcost earthbased experiments will directly inform the design of ongoing space-based ultraprecise quantum clock projects. We’re stress testing these quantum states before we launch them into orbit.</p>
    <p>That seems like a good place to wrap up the practical applications, but let’s just connect this back to the bigger picture for a moment. We started this deep dive talking about measuring time, but what are the broader implications here of successfully applying quantum metrology tools? tools like QFI to quantum field theory.</p>
    <p>Well, this successful combination allows us to deepen our understanding of the fundamental limits imposed by quantum mechanics, not just on measuring time, but on measuring space-time parameters in general. We’ve used QFI to set a bound on time measurement in a relativistic field.</p>
    <p>And if non-uniform motion and particle creation fundamentally change the precision bounds on time measurement, it really makes you wonder what are the ultimate limits of what we can truly know about the fabric of reality itself. Are there absolute precision boundaries inherent to spacetime that we’re only now beginning to map out with these quantum tools? That is certainly something worth exploring on your own until our next deep dive.”</p>
  </div>
</details>
