---
layout: post
title: "Quantum Computing in Your Friendly Neighborhood Cloud: QC Goes Global"
date: 2026-06-08 17:37:34 +0000
permalink: /p/quantum-computing-in-your-friendly/
description: "In this series, we review scientific papers in an approachable way."
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-06-08-quantum-computing-in-your-friendly.mp3"
audio_duration: 1152
audio_bytes: 13827272
original_url: "https://amicusai.substack.com/p/quantum-computing-in-your-friendly"
---

<p>In this series, we review scientific papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/6afdee9e-c168-4009-ab37-89d40620-119879c5fbc1.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p><strong>This paper was a nice peek into the hardware that we are using for our quantum gravity simulations. Alpine Quantum Technologies has highly stable quantum computers using calcium ions, even stable enough to be rack mounted in a vanilla data center rack. They also point out the limitations of this approach as they use acoustic switching for their laser pulses, which gives a practical upper limit of 50 calcium qubits. This is relevant to us as the upper limit of our experiments will require at least 48 qubits, and any additional qubits are useful for auxiliary functions.</strong></p>

<h2>NotebookLM podcast and transcript (Google AI transcription)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">19:12</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-06-08-quantum-computing-in-your-friendly.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-06-08-quantum-computing-in-your-friendly.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">19:12 listen · 185 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“So, I want you to imagine walking into a standard corporate server room.</p>
    <p>Okay.</p>
    <p>It’s, you know, it’s freezing cold. It’s definitely loud. And there are just these endless rows of black metal racks crunching everyday data.</p>
    <p>Right. Your standard IT setup.</p>
    <p>Exactly. But in the middle of aisle three, there is a rack that looks um completely identical to the rest, except it isn’t routing your emails.</p>
    <p>No, it’s definitely not.</p>
    <p>Inside that specific metal box, scientists have actually trapped individual atomic ions in a total vacuum. They are literally forcing the fundamental building blocks of the universe to like perform quantum math.</p>
    <p>It’s just a brilliant juxtaposition, isn’t it? I mean, you have the most delicate, mindbending physics imaginable happening inside a chassis that looks like it belongs in the IT closet of like a midsized accounting firm.</p>
    <p>It really does. And uh that is the journey we’re taking today. We’re doing a deep dive into a really fascinating physics paper published in PRX Quantum. It’s titled Compact ion trap quantum computing demonstrator.</p>
    <p>It’s a great paper.</p>
    <p>It is. And the mission for our deep dive today is to really understand how researchers are taking quantum computing out of these sprawling bespoke physics laboratories and, you know, forcing it into modular plug-and-play server racks,</p>
    <p>right?</p>
    <p>And more importantly, we want to explore why this hardware transition is the critical next step for the future of technology.</p>
    <p>Yeah. And if you look at the history of classical computing, we are seeing the exact same evolutionary leap right now in quantum computing.</p>
    <p>Oh, totally.</p>
    <p>We’re moving from the era of roomsized vacuum tube behemoths that, you know, only a handful of PhDs can operate to the equivalent of the desktop tower because for quantum computing to actually solve logistical or chemical problems in industry, it can’t require a custombuilt cryogenically isolated facility.</p>
    <p>No, that’s just not practical.</p>
    <p>Exactly. It has to survive in a normal tech environment.</p>
    <p>Okay, let’s unpack this because taking a highly sensitive quantity state and just putting it in a normal server rack sounds like a recipe for absolute disaster.</p>
    <p>It really does.</p>
    <p>But the researchers pull it off. I mean, they fit this entire quantum demonstrator into just two 19in racks.</p>
    <p>Yeah,</p>
    <p>the footprint is tiny. It’s just 1.7x1 m standing about 2 m tall.</p>
    <p>Right. And they divided the labor really logically. You have the optics rack which houses the lasers, the switching, and the routing modules.</p>
    <p>Okay.</p>
    <p>And then sitting right next to it, connected by optical fibers, is the trap rack. And that one houses the actual ion trap, the vacuum chamber, and uh the drive electronics.</p>
    <p>I was really struck by the power consumption, too. Like, they run on incredibly common power hookups. 116 amp, 230 volt connector per rack.</p>
    <p>Yeah, it’s wild.</p>
    <p>Each one consumes less than 3.7 kW. That’s basically the power of two heavy duty space heaters.</p>
    <p>Pretty much.</p>
    <p>But, okay, here’s where I have to play the skeptic for a second because you and I both know that quantum states are incredibly fragile.</p>
    <p>Oh, absolutely.</p>
    <p>And a typical metal server rack uses cooling fans. How on earth do you keep a delicate quantum state stable when there are literal spinning fans vibrating the metal cage it lives in?</p>
    <p>Well, what’s fascinating here is the sheer mechanical engineering required to mitigate that exact problem.</p>
    <p>Okay.</p>
    <p>Inside the trap rack, there’s a section called the trap drawer. It makes up the bottom layer of the rack and it pulls out on sliding rails for maintenance,</p>
    <p>just like a normal server drawer.</p>
    <p>Exactly. But when it’s pushed in and active. It sits on these vibration damping elements made by a company called Aurion.</p>
    <p>Okay,</p>
    <p>this system uses preloaded springs and active magnetic repulsion to essentially float the trap.</p>
    <p>I need to push back on that a little though. Floating sounds great, but how did they actually know it’s working? Like, did they measure the vibrations inside the rack while the fans were actually running?</p>
    <p>They did. Yeah. The paper provides the hard data for it. To measure the shaping, they attached PO electric shear accelerometers directly to the set up.</p>
    <p>Wait, let me stop you there. Po electric shear accelerometers.</p>
    <p>Right, fair enough. That’s a mouthful. Um, think of them as hyper sensitive physical vibration sensors.</p>
    <p>Okay.</p>
    <p>Certain crystals when you physically squeeze or shake them, they generate a tiny electrical voltage.</p>
    <p>Oh, I see.</p>
    <p>Yeah. So, by measuring that voltage, you get an incredibly precise reading of exactly how much the object is moving.</p>
    <p>Got it. So, these crystal sensors are like listening to the vibrations. What do they actually find?</p>
    <p>Well, they found that you can visibly see the low frequency noise of the cooling fans in the raw vibration data.</p>
    <p>So, the fans do shake it.</p>
    <p>The fans definitely introduce noise, but because of the magnetic damping and the really rigid construction of the optical components, the overall vibration levels are completely on par with a massive isolated optical table in a traditional physics lab.</p>
    <p>Wow. All right. So, if the rack and the suspension system are doing their job, the environment inside that vacuum chamber should be perfectly still.</p>
    <p>Exactly.</p>
    <p>But what exactly are we holding in that stillness? Let’s zoom way way into the quantum scale. How are they building a quibbit inside this machine?</p>
    <p>So they use what are called optical quibbits and they encode the quantum information into the veence electron of a specific atom calcium 40</p>
    <p>and they chose it specifically because it lacks nuclear spin.</p>
    <p>Yeah. Yes. Which essentially removes a whole layer of magnetic complexity.</p>
    <p>And getting the calcium 40 into the trap is I mean it’s quite an aggressive process. They fire a 515 nanometer pulsed laser at a solid target inside the vacuum chamber to ablate or basically blast off calcium atoms.</p>
    <p>It is aggressive, yeah, but totally necessary. Once the calcium is blasted off the target and it’s just floating around, they use a process called photoionization.</p>
    <p>Break that down for me. How does light actually ionize an atom?</p>
    <p>Imagine you’re playing pool.</p>
    <p>Okay.</p>
    <p>The calcium atom has electrons orbiting it. The researchers tune a laser to a very specific wavelength. So, the laser Photons act like high-speed Q balls,</p>
    <p>right?</p>
    <p>The photon strikes the atom, knocks an electron cleanly off, and leaves the atom with a positive electrical charge.</p>
    <p>Oh, wow.</p>
    <p>Yeah. So, it’s now an ion.</p>
    <p>And because it’s positively charged, it can be manipulated by electric field.</p>
    <p>Exactly. Those positively charged ions are caught inside a linear pole trap.</p>
    <p>This specific trap, uh, they call it the AQT pine trap, is machined from goldplated titanium.</p>
    <p>Sounds expensive.</p>
    <p>Very. And it uses radio frequency and static electric fields to hold the ions perfectly in a line almost like a string of glowing microscopic pearls just floating in an ultra high vacuum.</p>
    <p>Yeah. And when you say ultra high vacuum, the paper notes it’s 1.5 * 101 mibars.</p>
    <p>Right.</p>
    <p>To put that in perspective for you listening, they measure how good the vacuum is by looking for collisions with rogue leftover thermal atoms. They found a collision rate of 0.0025 per second,</p>
    <p>which is incredibly low. And that vacuum is absolutely potential.</p>
    <p>Why is that?</p>
    <p>To understand why, you have to realize that these ions are chilled down so much that they form a crystallized structure. If a rogue hydrogen molecule bumps into that string of ions, the energy from that tiny impact melts the crystal and completely destroys the quantum coherence,</p>
    <p>which means your calculation is just completely dead.</p>
    <p>Exactly.</p>
    <p>Now, if you’re listening to this and wondering how long a calculation actually takes before something goes wrong, the timeline of this calcium 40 operation is just staggering.</p>
    <p>It really is.</p>
    <p>The excited state of this specific calcium quibbit which is the state where it holds the quantum information lasts for about 1.16 seconds</p>
    <p>right</p>
    <p>now to a human a second is nothing but let’s compare that to the time it takes the machine to do actual work a complex two quibbit entangling operation takes only 200 micros</p>
    <p>yeah</p>
    <p>and a single quibbit operation takes just 15 micros</p>
    <p>the disparity in scale is massive</p>
    <p>it’s like having an entire year to complete a 5-minute task I mean in time 1.16 seconds is an absolute eternity.</p>
    <p>Yep.</p>
    <p>The quibbits are incredibly stable relative to the speed of the operations.</p>
    <p>That stability is a primary reason they chose calcium 40. But there is another really pragmatic reason which comes down to the lasers used to control it.</p>
    <p>Okay. What’s that?</p>
    <p>The transitions for calcium 40 happen in the blue, red, and infrared parts of the optical spectrum. This means they entirely avoid using ultraviolet light.</p>
    <p>So what does this all mean? Like why is avoiding UV light such a big deal if you just want to build a server rack? Well, ultraviolet light carries a massive amount of energy. In a continuous industrial setting, UV light causes a phenomenon called photo darkening.</p>
    <p>Photo darkening?</p>
    <p>Yeah. It basically degrades the optical components, clouding the glass and the mirrors over time. Furthermore, UV light can strike the surfaces of the titanium trap and physically eject rogue electrons.</p>
    <p>Oh, I see.</p>
    <p>Those electrons charge the trap electrodes, creating these stray electric fields that push your carefully aligned ions complet completely out of place.</p>
    <p>Wow, that would ruin everything,</p>
    <p>right? So, by choosing an atom that works with blue and infrared lasers, they stop the machine from slowly destroying itself. It’s a brilliant example of prioritizing industrial reliability over just doing a purely academic experiment.</p>
    <p>So, they aren’t trying to just get it working once to publish a paper. They’re building a machine that can run for years.</p>
    <p>Exactly.</p>
    <p>Okay. So, the atoms are floating perfectly still in the vacuum, but a still atom is just a rock basically.</p>
    <p>Yeah.</p>
    <p>How do we coax it into doing math? Every single interaction, cooling the ions down, preparing their states, and writing the quantum gates, all of it is done via laser beams, right? And the biggest challenge in trap quantum computing is figuring out how to shine a laser on just one single atom in the middle of a tightly packed string without accidentally hitting its neighbors.</p>
    <p>And the paper tests two completely different ways of delivering this light.</p>
    <p>They do.</p>
    <p>The first method uses what they call microoptics. This is a set of rigid wave guides where Every single ion gets its own dedicated channel controlled by an individual acoustic modulator,</p>
    <p>which is great because it provides simultaneous control over multiple ions at once.</p>
    <p>But the paper notes a drawback. The micro optics suffer from higher optical cross talk between uh 1.9 and 3.4%.</p>
    <p>Right?</p>
    <p>Basically, a little bit of light bleeds over and hits the neighboring atom.</p>
    <p>But the second method they test is called an acoutotic deflector or AOD. Instead of multiple fixed channels, the AODD takes a sing laser beam and rapidly steers it back and forth to hit whatever atom it wants. The cross talk on the AODD is incredibly low, just 2%.</p>
    <p>It’s very precise.</p>
    <p>So, if you think about it, the micro optic setup is like a built-in lawn sprinkler system where every single atom gets its own nozzle.</p>
    <p>Nice analogy. Yeah.</p>
    <p>And the AODD is like a firefighter with a highly accurate, rapidly steerable hose.</p>
    <p>But here’s my question. If the AODD fire hose has vastly less cross talk, why Wouldn’t you just use that all the time?</p>
    <p>It’s a great question and it really comes down to the physical limits of the hardware itself.</p>
    <p>Okay,</p>
    <p>the acousta optic deflector works by passing sound waves through a crystal. Those acoustic graves create areas of compression and rare faction inside the crystal, which acts like a physical defraction grading to bend and steer the laser beam.</p>
    <p>Wow. Okay.</p>
    <p>But because it relies on sound, the switching speed, like how fast you can actually move the laser from atom 1 to atom 10 is limited by the speed of sound inside that specific crystal.</p>
    <p>Oh well. simply cannot steer it faster than acoustic waves can travel.</p>
    <p>So, you hit an unavoidable physical speed limit.</p>
    <p>Precisely. And there’s a major power limit, too. If you feed multiple radio frequency tones into the AODD to split that single beam and hit multiple ions simultaneously, the power available for each individual beam drops quadratically.</p>
    <p>Wait, if the power drops quadratically every time we split the beam, doesn’t that mean this fire hose method has a hard ceiling? Like, we could never build a thousand quibbit machine this way.</p>
    <p>You hit the nail on the head. That quadratic drop makes it incredibly difficult to scale up simultaneous operations. So if you need to perform operations on many quibbits at the exact same time, the microoptics sprinkler system is superior despite the cross talk.</p>
    <p>I see.</p>
    <p>But if you need extreme precision on just a few sequential quibbits, the AOD fire hose wins.</p>
    <p>Now all these lasers firing, deflecting, and steering, they obviously need a conductor to orchestrate the timing.</p>
    <p>Yeah.</p>
    <p>The paper details this custom control system called Maishan it stands for modular advanced control of trapped ions.</p>
    <p>Yeah. And if we connect this to the bigger picture, MAC is basically the brain bridging the quantum hardware and the classical computer,</p>
    <p>right?</p>
    <p>It uses a star topology with a central master board communicating with multiple peripheral boards. Because it runs on field programmable gate arrays or FPGAs, it is completely deterministic and incredibly fast.</p>
    <p>The speed is wild, honestly. But the paper uses a phrase I want to clarify for everyone. says, “Maian can read a photon count and run a Beijian decision protocol to correct an error in five microsconds.”</p>
    <p>Yeah.</p>
    <p>What does run a Beijian decision protocol actually mean in plain English?</p>
    <p>Right. It’s basically a mathematical way of updating your beliefs based on new evidence. Okay. Let’s say the system needs to know if an ion is in the zero state or the one state. It shines a detection laser on the atom. If it’s a one, the atom scatters photons.</p>
    <p>Got it?</p>
    <p>The MA sees brain counts the photons hitting the detector rapidly. ates the mathematical probability of what state the atom is in, realizes it’s in the wrong state, and immediately fires a corrective laser pulse to fix it.</p>
    <p>And it does all of that, reading the light, doing the math, and firing the laser in 5 millionth of a second,</p>
    <p>which is mind-blowing. That real-time feedback loop is essential for quantum error correction. If the system had to send that photon data to a normal computer processor, wait for the operating system to process the math, and send a signal back,</p>
    <p>you’re too late.</p>
    <p>Exactly. The one 1.16 seconds of quantum coherence would be long gone. The macation brain sits right next to the hardware and reacts almost instantaneously.</p>
    <p>So if we look at the whole system,</p>
    <p>yeah,</p>
    <p>well, we have the server racks, we have the magnetic vibration damping, we have the calcium 40 atoms caught in an ultra high vacuum, we have the dual mode laser systems and the lightning fastication brain.</p>
    <p>That’s the whole package.</p>
    <p>The ultimate question is, does all this hardware actually work together to produce results that rival a massive roomsiz laboratory? set up</p>
    <p>it does. The researchers proved it by running a specific type of entangling operation called a molmer sernen gate. Really?</p>
    <p>This gate uses a bicromatic laser field, which is just a beam with two frequencies to create spin- dependent optical dipole forces.</p>
    <p>Hold on. Hold on. You’re losing me. Spin dependent optical dipole forces sounds like deep Star Trek terminology. What is the laser actually doing to the atom physically?</p>
    <p>Fair enough. Let me simplify it. Remember how all those ions are locked together in a crystallized string inside the vacuum.</p>
    <p>Yeah, the glowing pearls,</p>
    <p>right? Imagine 24 people standing on a massive trampoline.</p>
    <p>Okay.</p>
    <p>If one person jumps, the webbing of the trampoline physically pulls and pushes on everyone else. The Melmerinsson gate works similarly. The laser pushes on the atoms, but because they are physically locked together by their electrical repulsion, pushing one atom vibrates the entire chain.</p>
    <p>Oh wow.</p>
    <p>That shared physical motion inextricably links their quantum states together. They become entangled.</p>
    <p>That is a fantastic way to picture it. And using that trampoline effect, they generated a 24 ion Greenberger horn Xylinger state, a GHz state. Yep.</p>
    <p>If you’re hearing that term and wondering what it actually looks like, imagine a massive shreddinger’s cat. All 24 ions are maximally entangled together in a superp position. If you measure just one of those 24 atoms, you instantly collapse the wave function and know the state of all the others.</p>
    <p>And generating a 24 ion GHz state is notoriously difficult. They are incredibly susceptible to errors and decoherence from the environment. It is really the ultimate stress test for a quantum computer.</p>
    <p>Well, the performance numbers they pulled off are impressive. Their single quibbit gate fidelity was 99.86% using the AOD system.</p>
    <p>Very high.</p>
    <p>And for the 24 ion GHC state, their fidelity was 54.4%. Now, 54% might sound like a failing grade on a math test, but in quantum physics, anything above a.5 threshold mathematically guarantees full 24partite entanglement. Exactly.</p>
    <p>But here’s where it gets really interesting. The paper emphasizes that they achieved this 24 ion entanglement without using any post- selection or error mitigation.</p>
    <p>That is the most crucial takeaway from the entire paper. Honestly,</p>
    <p>why is that?</p>
    <p>Because in a lot of academic physics experiments, the raw data is incredibly messy. Researchers will often use post selection, which essentially means they throw out the bad data or the failed runs to just show the ideal result.</p>
    <p>Right? It’s like an archer shooting a 100 arrows, missing the target 50 times, throwing a the 50 misses and then claiming they have a 100% accuracy rate.</p>
    <p>Precisely. Or, you know, they use software error mitigation to clean up the noise mathematically after the fact. But in this demonstrator, they didn’t use any of those safety nets.</p>
    <p>Oh,</p>
    <p>to the best of the author’s knowledge, this is the largest maximally entangled state generated in any system without error mitigation or post selection. Doing this natively raw inside a modular 19in server rack proves that the mechanical and optical engineering fundamentally work. works. It’s a completely honest metric of the hardware’s capability.</p>
    <p>It really proves the hardware can stand on its own two feet. Taking quantum computing from a delicate, sprawling experiment that requires constant babysitting from a team of grad students and condensing it into a stable rackmounted format. That’s the necessary leap toward real world applications.</p>
    <p>It is a monumental engineering achievement. But you know, reading through their conclusions, it raises an important question.</p>
    <p>The paper explicitly mentions their midterm goal of creating a hardware agnostic interface. They want a system where end users, chemists, logistics managers, data scientists can run quantum algorithms on this rack without needing to know anything about how the lasers, the vacuum, or the calcium 40 atoms actually work,</p>
    <p>right? They just want software engineers to write code and hit run.</p>
    <p>Exactly. But if quantum computers successfully become these black boxes hiding in server racks, will the software engineers of tomorrow even comprehend the atomic choreography that is happening just to run their code.</p>
    <p>That’s a good point.</p>
    <p>When a program executes a line of logic, will the coder realize that physically a laser just manipulated the vibrational modes of a crystallized string of ions floating in a vacuum? Does that level of abstraction detach us from the physical reality of computation?</p>
    <p>That is a really profound thought to leave on. As the hardware gets better, the magic just becomes invisible. You just walk past the server rack, hear the cooling fans humming, and have absolutely no no idea that inside the universe is being rewritten at the atomic level. Well, thank you for joining us on this deep dive. Next time you see a standard metal server rack, maybe take a second to wonder what is really going on inside. Until next time.”</p>
  </div>
</details>
