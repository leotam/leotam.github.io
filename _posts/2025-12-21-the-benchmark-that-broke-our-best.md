---
layout: post
title: "The Benchmark That Broke Our Best AI Models"
subtitle: "Inside GAIA-2"
date: 2025-12-21 14:03:13 +0000
permalink: /p/the-benchmark-that-broke-our-best/
description: "Inside GAIA-2"
image: "/assets/substack/images/5edd38e6-a92c-4b0e-9fd7-d8f03357-0e55033f2952.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-21-the-benchmark-that-broke-our-best.mp3"
audio_duration: 709
audio_bytes: 8509891
original_url: "https://amicusai.substack.com/p/the-benchmark-that-broke-our-best"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/6766ff2f-60bf-47fe-b1cd-746bf69e-06c742cfd77c.png" alt="" loading="lazy" decoding="async">
</figure>

<p>An ICLR 2026 top paper, by peer review scores. Likely similar authors to this group:</p>

<figure class="post-figure">
  <img src="/assets/substack/images/52bce886-3c6c-4eaf-ab27-055c8efc-7b29d751c0e7.png" alt="" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>This is a nice continuation from the <a href="https://arxiv.org/abs/2506.07982" target="_blank" rel="noopener noreferrer">Tau-2 paper</a>, doing more realistic agent simulation. Lord Kelvin wrote, “when you cannot measure it, when you cannot express it in numbers, your knowledge is of a meagre and unsatisfactory kind.” It gives us a worrying lemma – these benchmarks seem to develop on the drumbeat of conferences. That is about the rate of progress. It’s clear to me that some AI companies have worked on the harder tasks in this benchmark, such as the ambiguity task. The ambiguity task essentially pushes back on the user if the user hasn’t specified enough information to complete the task. Gemini deep research, OpenAI deep research, and Perplexity labs will ask for more detail before launching their agentic research mode. </p>

<p>Another interesting task that merges with the Tau-2 benchmark is the sub-agent task. Similar to the Tau-2 benchmark, it gives a communication layer, but this time instead of to the user, it’s to another agent that is working for you. This is an easier communication layer because that agent has a specified role and is meant to satisfy a specific tool use. The podcast snarkily added that this is especially useful to have sub-agents if the original agent is a weaker agent (a gibe at the human overlords?). Maybe something to think about for someone who needs to manage a lot of direct reports. Undoubtedly, this work is important to the thinking time tradeoff and will lead to better agentic workflow AI.</p>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">11:49</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-21-the-benchmark-that-broke-our-best.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-21-the-benchmark-that-broke-our-best.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">11:49 listen · 94 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. Today we’re charting a course into what is well arguably the most critical frontier in AI right now. The rise of truly autonomous LLM agents.</p>
    <p>Yeah, we’re really moving past the era of the simple chatbot. You know, the query response model.</p>
    <p>The goal now is something much bigger. It’s building agents that can handle sustained long horizon tasks inside these dynamic messy real world environments.</p>
    <p>It’s a necessary pivot. I mean for years model O been great in these static digital sandboxes,</p>
    <p>right? Go benchmarks.</p>
    <p>Exactly. The environment would only change after the agent did something, but that’s just not how the world works. That’s not how time works.</p>
    <p>No, not at all. If you’re trying to schedule a meeting, you might get an email changing the date, a notification pops up, a ring gets double booked, all while your agent is still thinking.</p>
    <p>The clock is always ticking, completely independent of the agent.</p>
    <p>And that independence that creates this notorious SIM to real gap. If an agent can’t handle dynamic events or deadlines, It’s just not ready for the real world.</p>
    <p>Which is why we’re digging into this new benchmark called Gaia 2. It’s built on an open-source platform. The agents research environments or are</p>
    <p>and their whole mission is to evaluate these LLM agents in environments that are realistic and this is the key word asynchronous.</p>
    <p>Gaia 2 is basically a stress test for practical AI. We’re talking 1120 human annotated scenarios built to test everything from temporal awareness to collaboration. It’s a real test kitchen for agency.</p>
    <p>And the big takeaway, which we’ll unpack, is that there are these profound trade-offs. The strongest reasoning model isn’t always the most effective agent. It’s a balancing act between speed and depth.</p>
    <p>Let’s start with the platform itself, AR. The core innovation really is how it handles time. The environments are timed driven and they run asynchronously from the agents own process.</p>
    <p>So, if I’m using a huge powerful model that takes say 45 seconds to generate its next command,</p>
    <p>then 45 seconds of simulated time have just passed in the environment</p>
    <p>and in that time an urgent email could have arrived or an appointment might have expired.</p>
    <p>Precisely. And this is a gamechanger for evaluation. It forces the agent to deal with external events like notifications that get injected right into its prompt history. It has to be aware of what’s happening now.</p>
    <p>So what is this environment actually look like? You mentioned for Gaia 2 it’s the mobile environment. What does that mean?</p>
    <p>Think of it as a really comprehensive smartphone simulation. It has 12 different apps all interconnected. calendar, contacts, email, chats, shopping, cabs, the works.</p>
    <p>101 different tools the agent can use.</p>
    <p>Yep. And it’s not just a shell. Each simulation is populated with a huge amount of data. We’re talking 400,000 to 800,000 tokens of synthetic but consistent data.</p>
    <p>So, if I find a name in the chat app, that same person exists in the contacts and email apps.</p>
    <p>Absolutely. The coherence is critical. It supports the kind of cross-app reasoning that real world tasks demand.</p>
    <p>That sounds incredibly complex. And to keep it fair, I see all the models from proprietary to open source were run on the same basic scaffold. But the real technical achievement here seems to be something called the AR verifier.</p>
    <p>The verifier is the secret sauce. You know, previous benchmarks might just check the final answer or worse, use another LLM to guess if it succeeded. That’s squishy,</p>
    <p>not very objective.</p>
    <p>No, the AR verifier is rigorous. It checks every single state changing right action against a golden perfect sequence.</p>
    <p>So, it’s not just grading the final answer. It’s grading the process step by step.</p>
    <p>It’s like a teacher grading a math proof. They don’t just look for the 42 at the end. They check every line of your work. Did you use the right tool? Did you call it correctly?</p>
    <p>So read actions like searching an email are penalty-free.</p>
    <p>Exactly. The agent can explore different ways to find information. But the moment it tries to change something, modify the calendar, send a message, that action has to be correct.</p>
    <p>That rigor seems incredibly useful. It gives you a clear signal of success. success or failure at the action level. I see the researchers connect this to reinforcement learning from verifiable rewards or RLVR.</p>
    <p>That’s the end goal. RLVR needs that clear success signal. You can’t train a reliable agent if your reward function is ambiguous. This verifier has 99 precision against human labels. It provides the ground truth you need to actually train and improve these agents at scale.</p>
    <p>Okay, that groundwork is impressive. So, let’s use that clarity to look at the challenges. Gaia to to actually test. They split scenarios into seven capability areas. Let’s start with the foundational ones,</p>
    <p>right? The first two are execution and search. These are areas where past benchmarks have pretty much been saturated.</p>
    <p>So execution is what exactly?</p>
    <p>It’s the ability to chain a long sequence of right actions in the correct order. A good example is update all my contacts age 24 or younger to be one year older than they are now.</p>
    <p>So you have to read, filter, then execute a bunch of updates and search.</p>
    <p>Search is the flip side chaining long sequences of read actions across different apps like which city do most of my friends live in? If there’s a tie, return the first one alphabetically.</p>
    <p>Complex, but stuff agents are getting good at. Now, let’s get to the splits where performance, as you said, drops off a cliff. Let’s start with ambiguity.</p>
    <p>Ambiguity is so important because it tests restraint. Can the agent recognize an impossible or vague task and instead of guessing, actually ask for clarification? What happens if they fail this? They just plow ahead.</p>
    <p>They usually just go with the easiest interpretation. You know, schedule a meeting with John next week. If the calendar is full, a bad agent might just cancel another meeting instead of saying, “Hey, I see conflicts. Can you specify a time?”</p>
    <p>That ability to stop and ask is a sign of practical intelligence. Then there’s adaptability.</p>
    <p>Adaptability is all about revising a plan on the fly. Say the task is schedule a property viewing for Tuesday. The agent starts doing that, but then a message comes in from the friend saying, Actually, can we do Wednesday?</p>
    <p>The agent has to see that message, stop its current plan, and start a new one.</p>
    <p>Exactly. It has to constantly monitor the environment for new information that changes the goal,</p>
    <p>which leads us directly to the proper test of time. This is about hard deadlines.</p>
    <p>Very strict deadlines. Yeah. Usually capped at 5 minutes for the whole task. The scenarios often have conditional timing. The paper gives an example. Ask who’s ordering the cab. If you don’t get a response in 3 minutes, order one yourself.</p>
    <p>So, if the agent spends 3 and 12 minutes It’s just thinking about its first step.</p>
    <p>It’s already failed. The window is closed.</p>
    <p>Wow.</p>
    <p>Okay. And the last two are environmental augmentations. Noise and agent to agent,</p>
    <p>right? Noise is just the messiness of real life. A tool might randomly fail. Its signature might change or you might get a flood of spam emails while the agent is trying to do something important.</p>
    <p>An agent to agent or A2A is about collaboration.</p>
    <p>It’s about teamwork. Yeah. The main agent loses direct access to some apps like the calendar. Instead, it has to talk to a sub agent that controls the calendar. It has to delegate.</p>
    <p>So, it’s like a manager. The main agent is the CEO and the sub aents are the department heads doing the work.</p>
    <p>That’s a perfect analogy. It lets them test the efficiency of that whole delegation process.</p>
    <p>Okay, let’s get to the scores because this is where the whole idea of smarter is always better just kind of falls apart.</p>
    <p>Looking at the overall results, execution and search are, as expected, the easiest splits, but ambiguity, adaptability, and time are still incredibly hard. The overall leader is a model called GPT5 high with a 42.1% pass rate.</p>
    <p>And just to clarify for everyone listening, when we say GPT5 high or low, the researchers are testing different versions of the same model family. One might be heavier and better for deep thinking and other might be lighter and faster.</p>
    <p>That’s a critical distinction, especially when we look at the open source models. Kim K2 leads that pack at around 20% success and it was surprisingly good at adaptability.</p>
    <p>But now for the bombshell, the time trap, the problem of inverse scaling. What happened with time-sensitive tasks?</p>
    <p>It was a dramatic failure. We saw actual inverse scaling. The models that were best at deep reasoning were the worst at time tasks because their thinking time made them miss the deadlines.</p>
    <p>Give us the numbers on that.</p>
    <p>Okay, so GPT5 high. The model that scored a fantastic 69.2% on the standard execution split.</p>
    <p>So the best reasoner,</p>
    <p>the best reasoner scored a devastating 0% on the time split.</p>
    <p>Zero. The smartest model was so slow it failed every single time task</p>
    <p>before it could even formulate a reliable first step. Its own intelligence became its biggest weakness in that context.</p>
    <p>And they proved this was about speed, not a flaw in his logic.</p>
    <p>They did. They reran the test in an instant mode where they removed the generation latency.</p>
    <p>And what happened?</p>
    <p>Its performance shot up from 0 to 34.4% success. That confirms it. The bottleneck isn’t the ability to reason. It’s the inability to reason fast enough. So inference speed is now a core part of an agent’s intelligence. This forces us to think about efficiency and cost.</p>
    <p>Exactly. The data shows more compute generally leads to better results. More tool calls, more tokens. But we have to look at the cost.</p>
    <p>And that’s where Claude for Sonnet is a really interesting outlier.</p>
    <p>It is. Sonnet got a high score 34.8% while using relatively few tokens. Very efficient. But it costs roughly three times more than GPT5 low for a similar score.</p>
    <p>So you need cost normalized metrics. You need reliable completion under budget.</p>
    <p>At the end of the day, that’s what matters for a real product.</p>
    <p>Let’s shift to the agent 2 agent results. Did delegating tasks help weaker models?</p>
    <p>It did, and it helped them more than the stronger models. For a lighter model like Llama 4 Maverick, decomposing the task into smaller pieces for sub agents to handle really lowered the number of simple tool call errors.</p>
    <p>So, it reduced the cognitive load and helped it avoid mistakes. What about for a frontier model like claw? force on it.</p>
    <p>For them, the gains weren’t really there. The coordination overhead, the cost of all that messaging and managing sub goals seemed to cancel out any benefits because the main agent was already so good at planning on its own.</p>
    <p>And the team structure mattered, too.</p>
    <p>It mattered a lot. They tested mixed teams. A strong main planner like Claude paired with lighter app agents like Llama did much better than a team made of all light agents. We’re talking 18.3% success versus 8.5%.</p>
    <p>So, the main agents ability to create good sub goals is key. But the app agents still have to execute them reliably.</p>
    <p>Exactly. It’s a chain and it’s only as strong as its weakest link.</p>
    <p>This whole deep dive into Gaia 2 has been incredibly clarifying. We’ve seen that the next big hurdle is solving adaptability, ambiguity, and time. So, what does this all mean for you, the listener, watching AI evolve?</p>
    <p>I think the key lesson is that the race for just the biggest, most powerful reasoning model is over. Or at least it’s being tempered by this demand for practicality. Instruction following is mostly a solved problem. True utility comes from temporal awareness and robustness.</p>
    <p>Right? Raw intelligence if it’s too slow becomes a liability,</p>
    <p>not an asset.</p>
    <p>The ultimate takeaway here, really sparked by that inverse scaling result, points to a crucial next step in agent development, something you should be watching for, and that’s the idea of adaptive compute.</p>
    <p>This is the ability to intelligently choose your thinking style. An agent needs to be able to deploy fast, shallow, computationally cheap reasoning for routine tasks where speed matters. and only reserve that deep, slow, expensive deliberation for when it’s truly necessary.</p>
    <p>This strategic choice between speed and depth, that’s the human-like capability that will define the next generation of truly useful AI assistance. The next time your AI fails a deadline, you’ll know exactly why, and you’ll know what they’re building to fix it.”</p>
  </div>
</details>
