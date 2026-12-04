---
layout: post
title: "Why AI Agents Suck"
subtitle: "Puzzle Solvers, Terrible Teachers"
date: 2025-12-23 14:46:18 +0000
permalink: /p/ais-50-perf-drop-when-humans-enter/
description: "Brilliant Puzzle Solvers, Terrible Teachers"
image: "/assets/substack/images/852ff70e-2f70-4b7a-88f1-30551c4f-db77325f47db.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-23-ais-50-perf-drop-when-humans-enter.mp3"
audio_duration: 873
audio_bytes: 10478792
original_url: "https://amicusai.substack.com/p/ais-50-perf-drop-when-humans-enter"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<p>ICLR 2026 In Submission currently top rated by peer review scores</p>

<figure class="post-figure">
  <img src="/assets/substack/images/455c5482-02e1-4fde-81fc-c2053e96-ee3448a199c0.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>Elon Musk tweeted out that Grok 4.1 was one of the top performing models on this new Tau 2 benchmark. This paper popped up as one of the top rated papers at ICLR. </p>

<figure class="post-figure">
  <img src="/assets/substack/images/1f57aff9-0618-4907-b959-c12caa09-2e5757bf1448.png" alt="" loading="lazy" decoding="async">
</figure>

<p>For the technical details, this benchmark models the communication layer with the user as a lossy layer. Anyone who’s ever played telephone knows that when you have to actually communicate something to a user in a multi-turn fashion, it depends on knowing the person on the other side. This paper addresses that by instantiating different user types and personas, from someone who is emotional and easily flustered to someone who is more technical. They pointed out that LLMs default to a more technical expert user that can faithfully execute its suggestions. This is a trade-off that we have to acknowledge. As one philosopher said against Daniel Kahneman’s work (from Michael Lewis’ book on Kahneman and Tversky), sometimes we’re only interested in the expert user for top-level performance. </p>

<p>However, we can make the case that even the expert user is human and to be human is to err, as the aphorism goes. Another piece is that it singled out Claude as one of the models that collapses when a communication layer is added between user and agent. It’s funny that this matches anecdotal evidence from the Claude AI subreddit. This just shows you that users’ gut feelings are oftentimes verified later with detailed measurements. All in all, this paper is a vital improvement for human usability, and we all remain human, all too human.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">14:33</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-23-ais-50-perf-drop-when-humans-enter.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-23-ais-50-perf-drop-when-humans-enter.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">14:33 listen · 135 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome to the deep dive. Today we are strapping on our scuba gear and plunging into a new kind of challenge for conversational AI. It’s called the tau-2 bench.</p>
    <p>That’s right. And for weeks, you know, we’ve been seeing new benchmarks pop up trying to move past simple Q&amp;A.</p>
    <p>And this one is a real game changer. It focuses on AI agents that have to solve problems collaboratively with the user.</p>
    <p>It really is.</p>
    <p>Our mission today is pretty straightforward. We’re going to dissect this new B benchmark to bench and really get into its core mechanism</p>
    <p>and most importantly figure out what it tells us about the real measurable limits of today’s best language models.</p>
    <p>Okay, so let’s set the stage a bit. For a long time, the way we’ve tested AI agents like in the original bench with its retail and airline domains, it all relied on what the authors call a single control environment.</p>
    <p>And in that world, the AI agent is kind of the superhero. It holds all the tools,</p>
    <p>right? It’s the only one that can actually use the systems, you know, book a flight, check in And the simulated user, they’re just passive. They’re just an information source.</p>
    <p>They’re just there to say, “I want to fly to Paris or I prefer blue jeans.” They don’t have to actually do anything to help solve the problem.</p>
    <p>And that, as you pointed out, is the crucial blind spot. It’s just not realistic. If you think about real world customer support, especially tech support.</p>
    <p>Oh, like telecom or IT help.</p>
    <p>Exactly. The user is never passive. They are an active participant, a collaborator, whether they want to be or not.</p>
    <p>M And if an agent needs to fix your internet, it has to tell you to go check a cable or restart your router</p>
    <p>or confirm a serial number, disable a setting,</p>
    <p>right? That whole interaction, that that dance of shared responsibility, that’s would have been fundamentally missing from how we test these AI agents.</p>
    <p>So if we don’t test an agent’s ability to communicate complex instructions to a real person, we’re not really measuring its usefulness in the real world.</p>
    <p>We’re just measuring how well it operates in a frictionless bubble.</p>
    <p>And that’s where tau bench comes in.</p>
    <p>That is the entire motivation. that gap by introducing what they call a dual control environment.</p>
    <p>And that structure, it just completely changes the whole game for evaluation, doesn’t it?</p>
    <p>It does. It’s designed specifically to challenge the agents coordination, its communication, its ability to guide, not just its own internal reasoning.</p>
    <p>So, let’s get into the mechanics of this dual control setup. What does that mean technically? Because it’s got to be more than just adding a few random user actions, right?</p>
    <p>Far more. They formalize this shared world using a structure called a decentralized partially observable Markov decision process.</p>
    <p>The DPO MDP.</p>
    <p>Okay.</p>
    <p>Yes.</p>
    <p>And that is the technical backbone that makes this test so rigorous.</p>
    <p>And while that name sounds like something you’d see on a whiteboard in a university lab.</p>
    <p>I know it’s a mouthful.</p>
    <p>The concept itself is actually pretty intuitive. You have two distinct players, the agent and the user, right?</p>
    <p>And they both have their own tools, their own limited observations, and neither one has the full picture of what’s going on. They have to talk to each other to solve the problem.</p>
    <p>Precisely. In the new telecom domain they built, this split is modeled with just remarkable clarity. The agent gets tools to access the carrier systems. So like database lookups,</p>
    <p>things like get customer bide.</p>
    <p>Exactly. Meanwhile, the simulated user has tools to interact with their mock phone device. Things like toggle airplane mode or check signal strength.</p>
    <p>So they both possess these distinct critical tools to observe and act on this shared environment. The agent can see the account status but only the user can see the device status</p>
    <p>and the agent might know the best solution but only the user can actually perform the physical steps.</p>
    <p>That dynamic is the whole ball game. But I have to ask if the user simulator also has tools. How do you stop it from just solving the problem on its own or you know acting randomly?</p>
    <p>That is a great question and it brings us to a really crucial design choice they made. Something they call complexity asymmetry.</p>
    <p>Okay. Complexity Asymmetry.</p>
    <p>This part is genius. They intentionally constrain the user simulator’s intelligence. Its planning ability is limited to being purely reactive.</p>
    <p>So, it only acts when it’s told to.</p>
    <p>Exactly. Its actions are triggered only based on clear requests from the agent. This guarantees that while the user is active, they are still fundamentally reliant on the agents expert guidance to figure out what to do.</p>
    <p>I see. So, the user is the hands, but the agent is the brain.</p>
    <p>That’s a perfect way to put it.</p>
    <p>Yeah,</p>
    <p>the user can physically receive the SIM card, but they have no idea why that’s necessary or when to do it until the agent puts the whole diagnostic puzzle together and tells them.</p>
    <p>And to make sure this is all scalable and high quality, they built this compositional task generator.</p>
    <p>Yes. And this is a really neat technical detail. It means they didn’t just handcraft 50 scenarios. They programmatically created over 2,000 diverse and more importantly verifiable tasks from smaller pieces.</p>
    <p>That’s critical because it lets them explicitly control the complexity. You can literally dial up the difficulty by changing the number of steps or the issue types. It gives you confidence in the results, which is what we should talk about next because this is where it gets really, really interesting.</p>
    <p>What happened when they threw the current state-of-the-art LLMs into this brand new, very demanding environment?</p>
    <p>Well, the results were frankly humbling for the big AI models. We looked at performance on the pass at one score,</p>
    <p>which just to remind everyone that measures success on the very first attempt, no retries,</p>
    <p>right? And when you look at leading models like variants of GPT4 clawed, they all saw a catastrophic drop in reliability when they moved from the old single control domains to this new telecom setup.</p>
    <p>How big of a drop are we talking about here?</p>
    <p>Well, one major model that was getting over 74% pass at one in the simple retail domain, still 56% in the more complex airline domain.</p>
    <p>Okay, pretty good.</p>
    <p>It plummeted to just 34% in this telecom dual control setting.</p>
    <p>Wow. That is a more than 50% drop in reliability compared to its best previous performance.</p>
    <p>Huge.</p>
    <p>A 50% drop isn’t a minor failure. That means half the time these leading AI systems are fundamentally unable to complete a basic guided troubleshooting session.</p>
    <p>Which begs the ultimate question,</p>
    <p>is the AI failing because the problem itself is harder to solve? Or is it failing because the collaboration is the weak link?</p>
    <p>That is precisely what the authors wanted to figure out. So they used an ablation analysis setting up two key modes, no user mode and the default mode.</p>
    <p>Okay, so no user mode. Let me guess, the agent gets all the tools.</p>
    <p>You got it. They disabled the dual control part and gave the agent access to everything, both the carrier tools and the user’s device tools. This isolates its pure reasoning capability. It’s just solving a technical puzzle by itself.</p>
    <p>So if it does well there, we know it can figure out the solution path, at least in theory.</p>
    <p>Exactly. Then in default mode, mode, it’s back to the dual control structure. It has to communicate, guide, instruct, and wait for feedback from that simulated user.</p>
    <p>And the results,</p>
    <p>the critical finding confirms our suspicion. A substantial performance decrease moving from the pure reasoning environment to the collaborative one. We’re talking a 20 to 25% absolute drop in pass at one scores</p>
    <p>just by adding the user back in.</p>
    <p>Just by introducing the need for communication and decentralized control.</p>
    <p>That’s truly shocking. It means for years we’ve been optimizing the wrong muscle. These AI systems are brilliant puzzle solvers, but they’re terrible communicators, terrible teachers.</p>
    <p>That’s the key takeaway. Communication, coordination, managing a state where half the information is outside your direct control.</p>
    <p>That is the absolute critical bottleneck. Far more than just reasoning through the logic of the problem.</p>
    <p>And you can see how this fragility just gets worse and worse as the task gets a little more complex.</p>
    <p>Oh, absolutely. The data shows reliability just falls off a cliff as the number of required actions goes up. Perform hits nearly zero for any task that needs more than seven collaborative actions in that default mode.</p>
    <p>Think about what that actually means. If a user has a complex issue that needs an eight-step guided process,</p>
    <p>which is pretty common for networking problems,</p>
    <p>the chance of today’s best AI successfully navigating that conversation to the end is basically zero.</p>
    <p>And this failure to handle complexity lines up perfectly with the difficulty of the issue types they created. Simple things like a basic service issue needed about two actions on average. and had decent success. But then you get to the harder stuff, right? When you move up to a mobile data issue, which took over four actions or the most complex mouse issue at six actions, the success rate just tanks</p>
    <p>because those require conditional logic and remembering what happened across multiple conversational turns.</p>
    <p>And the LLMs just cannot maintain that reliably when they’re also trying to manage an external person.</p>
    <p>So the complexity isn’t just the logic, it’s the constant need to check in, confirm steps, and manage that whole branching dialogue with another active participant.</p>
    <p>Which brings us to the next layer of complexity, the human element itself,</p>
    <p>right? Because agents don’t just talk to generic users, they talk to people, people with different levels of patience, different levels of technical skill.</p>
    <p>And that’s why this benchmark is so valuable. It’s one of the first to introduce explicit user persona modeling as a core feature. They made two really detailed personas to test the agents adaptability.</p>
    <p>Tell me about them.</p>
    <p>So, first you have the easy persona. a 41-year-old office administrator. This person is patient, has average tech skills, follows instructions well.</p>
    <p>The ideal customer</p>
    <p>pretty much. And then there’s the hard persona. A 64year-old retired librarian.</p>
    <p>Oh, I can already picture this.</p>
    <p>This persona is modeled as having limited tech knowledge, gets flustered easily, needs constant reassurance, and is, you know, skeptical of technical jargon.</p>
    <p>So, the agent can’t just spit out instructions. It needs to simplify, maybe offer some emotional support.</p>
    <p>That’s precisely for the challenge. And as you’d expect, performance was way better with the easy persona. But here is the really counterintuitive crucial insight.</p>
    <p>What’s that?</p>
    <p>They also tested performance with no persona information given to the agent at all.</p>
    <p>And I would assume that would land somewhere in the middle performance-wise.</p>
    <p>That’s what you’d think, but no. Agent performance with no persona information was on par with and often lower than its performance with the difficult hard persona.</p>
    <p>Wait, that is fascinating. Why would being told you’re dealing with a nervous novice be better than getting a blank slate?</p>
    <p>It points to a critical flaw in the default conversational style of these LRM. When they have no persona to guide them, they tend to adopt this this highly technical, jargon heavy, overly fast style. They’re optimizing for speed, assuming they’re talking to an expert co-pilot.</p>
    <p>I see.</p>
    <p>But when the agent is explicitly told, “Handle the hard persona,” it’s forced to slow down. It has to simplify its language. to provide that reassurance. And even though that’s still a difficult task, that guidance steers the model away from its default, often unhelpful expert to expert language.</p>
    <p>So not having guidance actually makes it assume the worst kind of user for the situation, a technical peer, which is a disaster for a real world novice.</p>
    <p>Exactly. It shows you absolutely have to test these systems with well- defined user characteristics. Otherwise, you’re just getting artificially inflated performance numbers.</p>
    <p>Okay, let’s pivot for a second to the reliability of the benchmark itself because these results results only matter if the simulator is consistent.</p>
    <p>And that has been a huge problem with past benchmarks.</p>
    <p>You mentioned the error rates were pretty high in the older systems.</p>
    <p>I did. What were they?</p>
    <p>Just massive. The retail domain simulator had a 40% error rate. The airline domain was at 47%.</p>
    <p>Almost half the time it was making a mistake.</p>
    <p>Yes. And that includes a high rate of critical errors where the user simulator would just state wrong facts or end the conversation for no reason. It makes the results really questionable.</p>
    <p>So, how did the new telecom domain do?</p>
    <p>A huge improvement and it’s thanks to that structured dual control mechanism. The total error rate dropped to only 16% and only 6% were critical errors.</p>
    <p>That’s a massive jump in fidelity. How did that design lead to a cleaner simulator?</p>
    <p>It all comes back to structure. By giving the user simulator these constrained, structured tools and clear limits, its behavior becomes tightly coupled to the system state and the agents instructions.</p>
    <p>It’s less reliant on just prompting a language model and hoping for a realistic response. Exactly. They took the messy volatile part of user agency and embedded it in verifiable structured tool calls and that gives you a consistent, predictable and reliable test environment.</p>
    <p>So what does this all mean for us, for you, the learner? This deep dive into tau bench shows that we’re finally moving beyond passive evaluation.</p>
    <p>We really are.</p>
    <p>We’ve basically proven empirically that the biggest failure points for today’s LLMs are not insult. solving the underlying technical problem. It’s in the soft skills.</p>
    <p>It’s in the guiding, the collaborating, working with an active and diverse user in this shared decentralized world. The failure is conversational and collaborative, not purely cognitive.</p>
    <p>Absolutely.</p>
    <p>And while TubeBench is a great starting point for tackling these coordination failures, the authors themselves point out a limitation that really points toward future work.</p>
    <p>And what’s that?</p>
    <p>It doesn’t yet explicitly model the expert novice gap. Not in terms of pedagogical ability.</p>
    <p>You mean teaching ability? Exactly. The agents right now are assessed on whether they can tell the user what tool to call, toggle the airplane mode.</p>
    <p>But with that hard persona, the nervous user, a real expert, has to do more than that. They have to explain why.</p>
    <p>Yes, they have to adapt their explanations to that user’s mental model. Explain why this step matters, what it does, and in simple terms.</p>
    <p>So, this raises a really important question for you, our listener, to think about.</p>
    <p>If the real failure is communication, how would you design a rigorous test to evaluate an agent’s ability to adapt its explanations, its teaching approach for a naive user. How could we measure an agent’s success based on the user’s increased confidence or understanding and not just on whether the technical problem got solved?</p>
    <p>That is a fundamental challenge for the next generation of AI, making them not just problem solvers, but truly effective teachers.</p>
    <p>Well said.</p>
    <p>Thank you for guiding us through this fascinating dual control landscape and for showing us that sometimes the hardest problems for AI involve just talking to and teaching a human.</p>
    <p>My Pleasure.</p>
    <p>Thank you for joining us on this deep dive. We’ll see you next time.”</p>
  </div>
</details>
