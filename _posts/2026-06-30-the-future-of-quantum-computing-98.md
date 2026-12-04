---
layout: post
title: "The Future of Quantum Computing: 98 Qubits"
date: 2026-06-30 16:47:00 +0000
permalink: /p/the-future-of-quantum-computing-98/
description: "In this series, we review scientific papers in an approachable way."
image: "/assets/substack/images/7c1bc424-c05b-42cb-bf56-f3f131bc-542ed84c2cd5.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-06-30-the-future-of-quantum-computing-98.mp3"
audio_duration: 1303
audio_bytes: 15641006
original_url: "https://amicusai.substack.com/p/the-future-of-quantum-computing-98"
---

<p>In this series, we review scientific papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives.</p>

<h4>Today’s paper:</h4>

<p>Nature, June 17, 2026.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/7c1bc424-c05b-42cb-bf56-f3f131bc-542ed84c2cd5.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>What I liked about this paper is that it hints at where quantum computing is going with their architecture. It’s to bring some of the benefits of Van Neumann architecture in terms of continuous work. This is a pretty different approach than AQT, which is already tackling physical robustness to integrate into the modern data center. It seems a merger of the two approaches would push the field forward towards democratizing the technology.</p>

<h2>NotebookLM podcast and transcript (Google AI transcription)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">21:43</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-06-30-the-future-of-quantum-computing-98.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-06-30-the-future-of-quantum-computing-98.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">21:43 listen · 179 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome to the deep dive. Today, um, we are building our discussion around a really groundbreaking new paper from the journal Nature.</p>
    <p>Yeah, it’s a fascinating book.</p>
    <p>It really is. It details the architecture of this machine called the Quantinum Helios Quantum Processor. And you know, our mission today is to kind of decode this research for you. Because look, if you’ve been feeling overwhelmed by the endless hype cycle around quantum computing,</p>
    <p>oh, the hype is everywhere,</p>
    <p>right? Hearing that it’s going to completely change the world but then wondering well why aren’t we there yet so today we are going to anchor that hype firmly in reality</p>
    <p>exactly I mean it is a truly critical time to be looking at this you know we have spent decades in the theoretical weeds of quantum mechanics and this paper well it represents a really stark transition</p>
    <p>a shift from the lab to the real world</p>
    <p>yeah we are moving away from just physics experiments and squarely into complex scalable engineering it’s a big deal</p>
    <p>okay let’s unpack this I want to frame the core problem that the Helios processor is actually trying to solve here. So, picture this. Imagine you were trying to conduct a symphony orchestra.</p>
    <p>Okay, I’m with you.</p>
    <p>But you don’t just have a standard ensemble. You have exactly 98 musicians. And here is the catch, right? Every single time you try to add a new musician to the stage or um even just ask two of them to play a duet, everybody else suddenly forgets how to play their instruments.</p>
    <p>They just completely lose the tune.</p>
    <p>Exactly. The whole harmony just collapses into noise and For years that has essentially been the reality of the quantum computing scaling problem.</p>
    <p>That’s a really great way to put it actually.</p>
    <p>Thanks. I mean we can make a few cubits work perfectly, right? But</p>
    <p>the moment we try to scale up to the sheer numbers needed to actually compute something useful, the whole system just breaks down.</p>
    <p>Yeah, the field has been incredibly successful at building perfect individual quantum instruments uh which we call bits obviously but orchestrating their interactions without destroying those really delicate quantum states. That is Grand Challenge,</p>
    <p>the ultimate bottleneck.</p>
    <p>Precisely. And historically, platforms using crapp ions, they’ve demonstrated the absolute best baseline performance. Like they hold the records for the highest fidelity,</p>
    <p>but they couldn’t scale,</p>
    <p>right? The roadblock was always scaling them. You know, you would hit this hard wall where packing more quibbits into a single area just meant you sacrificed that beautiful pristine fidelity. But the Helios architecture, it totally bypasses that wall</p>
    <p>by managing the 98 quibbits.</p>
    <p>Yes. Success. Y managing 98 trap ion quibbits without degrading performance. It’s pushing quantum computing into a realm where classical supercomputers well they can’t even simulate it anymore.</p>
    <p>Wow. Okay. So to understand how they managed to conduct this 98piece symphony without you know a single missed note we have to look at the stage they built</p>
    <p>the physical hardware</p>
    <p>right the paper refers to this as the QCCD architecture. Uh what is the fundamental difference between this and older models?</p>
    <p>So the standard approach for a lot of quantum processors particular ally the superconducting ones is a stationary grid. You basically fabricate your quibbits into fixed positions on a chip.</p>
    <p>They just sit there.</p>
    <p>They just sit there and when you want them to interact, you send microwave pulses or you know specialized signals across that grid to couple them together.</p>
    <p>Okay.</p>
    <p>But the quantum charge coupled device or QCCD architecture, it completely abandons the stationary grid. It makes the cubits mobile.</p>
    <p>Wait, mobile like they were actually moving the physical atoms around inside the machine</p>
    <p>they are the atoms physically flow through the processor. It’s conceptually similar to how electrical signals flow through a classical CPU.</p>
    <p>Oh</p>
    <p>yeah. The architecture features these distinct separated areas. You’ve got memory structures, data buses, and dedicated logic units. And the atoms literally travel between these zones depending on what task needs to be performed.</p>
    <p>Okay, let me see if I can visualize the mechanics of this for you listening. In a traditional stationary grid, it’s kind of like a classroom where students sit at their desks. Right.</p>
    <p>And the teacher has to walk around to hand out specific assignments to different pairs of students.</p>
    <p>Sure.</p>
    <p>But QCCD, this is more like a high-tech factory floor. The components themselves are moving along conveyor belts to different specialized workstations to get processed.</p>
    <p>That’s spot on.</p>
    <p>But wait, how do you actually move an individual atom? I mean, it’s not like they are on tiny mechanical wheels, right?</p>
    <p>No wheels, unfortunately.</p>
    <p>The mechanism relies on incredibly precise manipulation of electromagnetic fields.</p>
    <p>Okay. So these atoms specifically, they are ions, meaning they’ve been stripped of an electron to give them an electrical charge. They are levitated above a surface electrode trap inside this vacuum chamber.</p>
    <p>Levitated like floating.</p>
    <p>Exactly.</p>
    <p>And by rapidly and continuously changing the electrical potentials on those surface electrodes, the system creates these uh moving invisible pockets of electromagnetic force.</p>
    <p>So they just drag the atoms.</p>
    <p>Yeah. The ions are essentially dragged along by these invisible moving pockets.</p>
    <p>It’s almost like a micro opic mag left train using shifting magnetic fields to just pull the charge along the track. That is a very accurate way to think about it. And the real benefit of doing this of distributing the atoms across these specialized zones is that it heavily reduces cross talk and noise</p>
    <p>which is why you should care about this right because noise is the enemy of quantum scaling</p>
    <p>completely. When you don’t have to pack all your quantum operations, all your control lasers and all your readout detectors into one dense grid, you isolate the operations. vastly reduce the chance of one operation accidentally corrupting a neighboring quivbit.</p>
    <p>Okay, that makes sense. And that brings us to the specific passengers on this uh microscopic mag lev train.</p>
    <p>Yes,</p>
    <p>the paper highlights that they chose a very specific isotope, berium 137.</p>
    <p>Yes.</p>
    <p>Why choose barerium over other elements that they’ve used in the past?</p>
    <p>Well, the choice of the 137 barerium ion, it represents a massive hardware breakthrough and it really comes down to the wavelength of light required to control it.</p>
    <p>Lasers,</p>
    <p>right, to write data to a trap ion quibbit or to force it to interact with another one, you hit it with a laser. And historically, many trap ion systems required highly specialized ultraviolet lasers.</p>
    <p>UV lasers sounds expensive.</p>
    <p>Very. But the optical transitions for barium 137, however, they fall perfectly into the visible part of the electromagnetic spectrum.</p>
    <p>Wait, visible light?</p>
    <p>Yeah, visible light.</p>
    <p>So, they’re just shining standard visible lasers at these things instead of using complex UV optics</p>
    <p>essentially. Yes. And that shift to visible light is revolutionary for the engineering side of this. Visible light laser technology is incredibly mature, highly reliable, and very cost-effective because it’s been developed for decades for, you know, other industries</p>
    <p>like telecom and stuff.</p>
    <p>Exactly. UV lasers, by contrast, are notoriously finicky. Their optics degrade over time. They struggle with phase stability. It’s a mess. By using visible light, the Helios team has access to vastly superior laser power and phase performance. And this directly leads to an incredible 99.92% twoqubit gate fidelity.</p>
    <p>That is wildly high. I want to pause on those errors for a second though because the paper mentioned spontaneous emission errors.</p>
    <p>Does that basically mean the atom just randomly spits out a photon and ruins the entire calculation?</p>
    <p>That is precisely the mechanism. Yeah. When you use a laser to drive a quantum gate, you are temporarily exciting the atom into a higher energy state to you know perform the math,</p>
    <p>right?</p>
    <p>But quantum states are probabilistic. There is always a tiny chance the atom will just spontaneously decay back down to its ground state and it emits a photon in the process.</p>
    <p>And if that happens midcalation,</p>
    <p>your quantum information is instantly destroyed. Game over.</p>
    <p>Ouch.</p>
    <p>But because berium 137 requires less energetic visible light to perform these transitions compared to the UV driven ions, the probability of that spontaneous emission occurring drops drastically.</p>
    <p>So that hardware choice alone gets them that massive fidelity jump.</p>
    <p>Absolutely.</p>
    <p>But Okay, this introduces a massive logistical nightmare. I mean, we have these highly stable barryium ions and we are moving them around on this track. But if you have 98 individual atoms flying around a track, you are inevitably going to have traffic jams, right?</p>
    <p>Oh, for sure. Routing is a huge challenge.</p>
    <p>So, how big is this physical trap they’re actually moving around in?</p>
    <p>The entire horizontal length of the active trap is only 15.3 mm long.</p>
    <p>Just over a centimeter and a half.</p>
    <p>Yeah,</p>
    <p>that is absurdly small for a trap. pack meant to route nearly 100 moving components without them crashing.</p>
    <p>It’s tiny, but within that 15.3 mm space, they have engineered very distinct functional zones. There is a 2.8 mm rotatable ion ring which essentially acts as the system’s random access memory.</p>
    <p>Okay, the RAM,</p>
    <p>right? And then you have leg storage which acts as a cache to temporarily stage the quibbits and eight highly specialized quantum logic regions where the lasers actually perform the operations. But the defining feature, the thing that prevents the traffic jams you mentioned is the Xjunction,</p>
    <p>the four-way intersection.</p>
    <p>Exactly. The Xjunction sits at the center of the architecture and it enables all to-all connectivity. In a powerful quantum computer, any Quibbit must be able to interact with any other quibbit regardless of where they are currently stored.</p>
    <p>Right. Otherwise, you can’t run complex algorithms.</p>
    <p>Precisely. So, as quibbits move out of the storage ring, they flow through this central junction. They can be dynamically routed to stay in memory or they get sorted and fed into the cache in the upper or lower legs.</p>
    <p>I have to push back on the viability of this from a classical physics perspective though.</p>
    <p>Oh, okay. Go ahead.</p>
    <p>So, we established they are moving like microscopic mag left trains, but this isn’t just moving a solid block of metal. It’s more like um trying to balance a spinning coin on your finger while running through a moving train.</p>
    <p>That’s a stressful visual,</p>
    <p>right? If you bump a wall or if the temperature changes even slightly, the coin falls flat, you lose the spin, and your data is completely gone. Mhm.</p>
    <p>Doesn’t physically dragging these fragile atoms through an intersection expose them to so much environmental noise that the quantum state collapses before the math is even finished?</p>
    <p>It’s a very valid concern.</p>
    <p>Not to mention, doesn’t the sheer travel time kill the computational speed?</p>
    <p>The fragility of the moving state is the defining constraint of the whole system. If they were doing everything sequentially, you know, moving an atom, bringing it to a stop, cooling it down, doing the math, and then moving it back,</p>
    <p>the travel time alone would destroy it.</p>
    <p>The travel time would indeed destroy the coherence before the program ever finished. But the solution detailed in the paper is aggressive parallelization and it heavily relies on something called ground state cooling.</p>
    <p>Okay, let’s define ground state cooling for the listener because we aren’t just talking about like turning on the air conditioning here. We are talking about chilling these atoms down to near absolute zero so they literally stop vibrating. Right.</p>
    <p>Exactly. Whenever an ion is shuttled through the trap, especially around a corner like the X function, it gains kinetic energy. It heats up and starts vibrating in its trap.</p>
    <p>And if it’s vibrating,</p>
    <p>if it is vibrating, the control lasers can’t accurately hit it to perform the math. So before you can execute a logic gate, you have to use a completely different set of lasers to extract that kinetic energy, cooling the ion back to its absolute lowest vibrational energy state, its ground state.</p>
    <p>But doesn’t stopping to cool the atom down completely bottleneck the whole highway?</p>
    <p>It would if it were sequential. But the architecture spreads these operations over space.</p>
    <p>What do you mean?</p>
    <p>Well, while a batch of queits is being physically routed and sorted in the Xjunction, an entirely different batch of queits is already actively undergoing ground state cooling in the logic regions.</p>
    <p>Oh, I see.</p>
    <p>The sorting happens in parallel with the cooling. By the time the current batch finishes its quantum gates and moves out, the next batch is already sorted, cooled, and sliding directly into place.</p>
    <p>So, the highway is constantly flowing, but man, In a complex road system where cars are being sorted while other cars are simultaneously parking and other cars are driving off, it’s a lot.</p>
    <p>That requires an omnisient dispatcher.</p>
    <p>You can’t just lay down the tracks and expect the invisible electromagnetic pockets to just know where to go. The tracking alone must be a computational nightmare. How does the system keep track of 98 moving atoms without the classical control computers just lagging out?</p>
    <p>This requires a leap into the software layer, the Helios runtime. It’s a classical control system designed specifically to orchestrate this intricate dance. It basically acts as the bridge between the human programmer and the physical trap.</p>
    <p>This was the mechanism in the paper that really caught my attention. The runtime maps the virtual quibbits like the math variables and programmer types to the actual physical atoms flying around the track.</p>
    <p>Exactly. When you write quantum code today, you just declare abstract variables. You say apply this gate to kub a and cryp b. You as the programmer have no idea where the barerium atom representing quibbit A currently resides in that 15 mm trap. The Helios runtime acts as the real-time translator. It evaluates your code, looks at the current physical location of every atom in the ring, and calculates the absolute shortest path through the Xjunction to get atom A and atom B into the same logic zone.</p>
    <p>But it has to do this calculation in real time, right? Yeah.</p>
    <p>Like while the quantum state is actively lived and coherence is ticking away.</p>
    <p>Oh yeah, milliseconds matter.</p>
    <p>The clock is running. Here’s where it gets really interesting. It’s like having a GPS navigation system that doesn’t just recalculate your route based on traffic, but literally redesigns the highway intersections in real time while you’re driving 100 milesPH.</p>
    <p>Yes,</p>
    <p>just based on a steering decision you just made microcond ago.</p>
    <p>The latency requirements are incredibly demanding. To maintain coherence, the classical control system must compute these routing paths, batched up to 16 quids at a time, and updat the voltages on the trap electrodes in a matter of microsconds.</p>
    <p>Unbelievable.</p>
    <p>What’s fascinating here is how this mirrors the historical evolution of classical computers. Decades ago, programmers had to write flat assembly code, you know, manually managing where data was stored in physical memory registers,</p>
    <p>punch cards and all that.</p>
    <p>Exactly. Eventually, we built compilers and operating systems that handled the physical routing, allowing programmers to write highle dynamic code.</p>
    <p>The Helios runtime brings that exact vital layer of abstraction to quantum hardware.</p>
    <p>And because iter ates in real time. It can handle classical logic mid-circuit, right? Things like if then else loops based on live measurements.</p>
    <p>Yes, exactly. Let’s say partway through your algorithm, you measure the state of a specific quibbit. Depending on whether it collapses into a zero or one, you want the rest of the program to execute a completely different set of instructions.</p>
    <p>Right?</p>
    <p>A static quantum processor really struggles with this because the physical layout is fixed. But the Helios runtime can dynamically pull different atoms from the storage ring and route them through the Xjunction. purely based on that mid-circuit measurement.</p>
    <p>That’s amazing.</p>
    <p>It allows for dynamic allocation of resources and even early termination of failed programs which is critical for running complex algorithms.</p>
    <p>Okay, so we have covered the hardware, the stable barium ions and the Xjunction and we have covered the real-time runtime software. But you know theoretical architecture is one thing. The paper actually provides extensive benchmarking data to prove this works when pushed to its limits.</p>
    <p>They brought the receipts.</p>
    <p>They really did. Let’s look at the component. metrics. First, they achieved average infidelities of 2.5 * 10^ the -5th for single quibbit gates.</p>
    <p>The scientific notation really masks how impressive that is,</p>
    <p>right? Let me translate that for you listening. An infidelity of 2.5 * 10 to the -5th means a single quibbit gate fidelity of 99.9975%.</p>
    <p>Which is staggering.</p>
    <p>Now, to the average person, 99% sounds like an A+. But what does adding those extra nines to the decimal point actually buy? you in a quantum computer.</p>
    <p>It buys you the ability to actually finish an algorithm. In a classical computer, if a transistor flips incorrectly, error correcting codes easily fix it. But in a quantum computer, errors cascade.</p>
    <p>They multiply.</p>
    <p>Right? If your fidelity is only 99%, it means one out of every 100 operations is wrong. If your algorithm requires a,000 operations, you are mathematically guaranteed to output total garbage. Adding those extra nines getting to 99.997 5% means the operations are clean enough that you can string thousands of dates together before the errors overwhelm the system.</p>
    <p>They also measured state preparation and measurement or spam, which is simply getting the quivet ready and reading his final answer.</p>
    <p>Yeah,</p>
    <p>they hit an infidelity of 3.3 * 10^ the 4th air. Again, absurdly low error rates. But proving the individual instruments work doesn’t prove the symphony sounds good. What happens when they test the entire system all at once?</p>
    <p>Right? So, the true test of a quantum architecture is a system level benchmark. The researchers use a technique called random circuit sampling or RCS employing a specific method known as mirror benchmarking.</p>
    <p>Okay, let’s clarify what this actually is. When I first heard random circuit sampling, I pictured the machine just kind of throwing darts blindfolded. But what is the machine actually calculating during this test? Is it simulating a new chemical or is it just doing a highly complex math puzzle specifically designed to stress test the hardware? It</p>
    <p>it is entirely the latter. RCS is not solving a real world problem like curing a disease. It is a targeted stress test. You ask the processor to apply a random highly complex sequence of gates to all 98 cubits simultaneously.</p>
    <p>All 98 at once.</p>
    <p>Yes. This generates a globally entangled quantum state meaning the state of every single atom is inextricably linked to the state of every other atom. And the mirror part of mirror benchmarking means they run this massive random circuit forward and then they apply the exact mathematical inverse of those operations. basically hit reverse</p>
    <p>like running the universe forward 100 steps and then perfectly rewinding it</p>
    <p>precisely. If the machine is perfect, rewinding the circuit should return all 98 clits to the exact state they started in. Any deviation from that starting state tells you exactly how much error crept into the system during the entire complex dance. It basically quantifies the fidelity of the entire architecture functioning globally.</p>
    <p>And this leads to the ultimate comparison. This is what puts the whole paper into perspective for you. If I took the most powerful classical supercomputer on earth right now, you know, the bleeding edge of traditional silicon technology, how would it fair against Helios running one of these complex 98 quibbit random circuits?</p>
    <p>Well, the researchers ran the math against the Frontier Exoscale supercomputer. Frontier is a massive facility, currently one of the most powerful classical machines humanity has ever constructed.</p>
    <p>A beast of a machine</p>
    <p>truly to classically simulate the exact quantum state that Helios generates during these deep RCS tests. Meaning to use standard binary math to calculate the probabilities of all those entangled atoms at the exact same rate the quantum chip does.</p>
    <p>It would take decades.</p>
    <p>It would cost tens of thousands of years of continuous compute time on Frontier.</p>
    <p>Tens of thousands of years.</p>
    <p>The classical simulation requires tracking the probability amplitudes for two to the power of 98 different possible states simultaneously. The memory required simply exceeds the physical limits of classical hardware.</p>
    <p>10 tens of thousands of years just to match what this 15 mm chip does in milliseconds.</p>
    <p>And the power consumption required for that classical attempt would be equivalent to running massive arrays of state-of-the-art GPUs drawing insane wattage compared to the relatively minimal power draw of the quantum trap. The conclusion is that Helios operates fundamentally beyond the reach of classical simulation.</p>
    <p>We’ve actually crossed the line.</p>
    <p>We have crossed a threshold where we can no longer use standard computers to check the math of our quantum computers.</p>
    <p>So we just have to trust the mere benchmarking. This brings us back to the core realization of this deep dive. Quantum computing has transitioned from a theoretical whiteboard puzzle into a highly scalable engineering discipline.</p>
    <p>Without a doubt,</p>
    <p>by combining the natural stability of barerium ions, the mechanical ingenuity of shuttling atoms through a microscopic Xjunction, and the real-time software to manage all that traffic, you are witnessing the birth of true scalable quantum architecture. We are finally figuring out how to build the stage so the symphony can play.</p>
    <p>I want to leave you with a final thought that builds on that engineering transition.</p>
    <p>Go for it.</p>
    <p>The paper focuses heavily on the success of the Xjunction within a single 15.3 mm trap. But consider the mechanism underneath that. The atoms are already mobile. They are not trapped in a stationary grid. Right now we are flawlessly sorting and transporting them across one chip. But what happens when we figure out how to build junctions that physically link multiple chips together?</p>
    <p>Oh wow. Moving physical atoms from one processor to another.</p>
    <p>The Xjunction implies a modular future. The quantum computers of the next decade might not be single massive chips. They could be vast interconnected cityscapes of processing modules. Millions of individual atoms flowing seamlessly back and forth across a network of distinct specialized traps scaling the compute power almost infinitely without increasing the noise on any individual chip.</p>
    <p>An entire metropolis of flowing quantum information. That is a brilliant image to end on. Thank you. Thank you for joining us on this journey into the quantum frontier and for letting us decode the architecture of the quantinum Helios for you. Keep questioning the limits of what’s possible because as we’ve seen today, the boundary between the impossible and the engineered is moving faster than ever.”</p>
  </div>
</details>
