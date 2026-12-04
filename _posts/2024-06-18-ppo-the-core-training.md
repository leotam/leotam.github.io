---
layout: post
title: "PPO: The Core Training"
date: 2024-06-18 16:14:38 +0000
permalink: /p/ppo-the-core-training/
description: "This is part of a weekly series covering generative AI as applied to investing, drawn from source material from the full-length book, Truth Engine: Applying AI to Investing."
image: "/assets/substack/images/1064a867-77f8-4402-a8cd-05c3681e-38246c069424.jpeg"
series: ai-investing
categories: [ai-investing]
original_url: "https://amicusai.substack.com/p/ppo-the-core-training"
---

<p><em>This is part of a weekly series covering generative AI as applied to investing, drawn from source material from the full-length book, <a href="https://www.amazon.com/Truth-Engine-Applying-AI-Investing-ebook/dp/B0CMQ1K6QX" target="_blank" rel="noopener noreferrer">Truth Engine: Applying AI to Investing</a>.</em></p>

<p>It’s worth examining exactly how the RM is used in training generative AI, the so-called PPO (Proximal Policy Optimization) RL loop. Surprisingly, we’ve already assembled the pieces. Fundamentally, PPO comprises of two key components, the policy model and the value model. In simple terms, the policy model suggests the next word, and the value model assesses the quality. As you might infer, the value model is the RM we introduced earlier, and where our human judgement comes in. The policy model is exactly the fluency model, the decoder-based architecture.</p>

<p>RL mimics the processes of biological organisms. Unexpectedly, the struggle to learn is the same for the living and the silicon – when should a strategy be maintained and when should new methods be explored? The answer is convergent. Phases of exploration and exploitation should be interleaved. On the human front, Steven Kotler chronicles the millennia-old practice of shattering ossified thinking patterns in his text, “Stealing Fire”. Luckily for AI agents, exploration can be switched on cyclically via swapping in a different reward signal. Recent work from Stanford Education Professor Nick Haber’s laboratory added an elegant solution, making agents curious.77 In contrast to previous approaches, their Curious Replay approach uses curiosity as a guiding force, not for making decisions, but for selecting experiences to learn from. This curiosity-driven method improves AI performance in environments that undergo changes, while still maintaining effectiveness in stable environments.</p>

<p>Agent curiosity is beneficial in less obvious adaptation scenarios, like in an open-world game called Crafter. One key understanding behind Curious Replay is that an AI model needs to keep up with environmental changes to function effectively. If an AI model is inaccurate or outdated, it can make poor decisions, especially when encountering new situations, leading to a downward spiral of bad decision-making and data collection. This hints at the broad potential of this method in improving AI adaptability in a variety of situations.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/bb59d022-52e0-432a-964b-6c58dfae-b8de28461f98.png" alt="" loading="lazy" decoding="async">
</figure>

<h6><em>Figure: Reinforcement Learning from Human Feedback (RLHF) incorporates the Reward Model (RM) and the LLM in a PPO loop.</em></h6>

<p>Curious Replay addresses this by focusing the AI’s learning on the unfamiliar or challenging parts of its environment. This is a big shift from how AI usually learns, which is by randomly revisiting old experiences. This older approach can lead to AI focusing too much on experiences that are no longer relevant, and missing out on key updates to its understanding of the world. Building on the success of a technique called prioritized experience replay, Curious Replay further refines it by introducing curiosity into the equation, resulting in a significant leap in AI adaptability. Curious Replay improves AI performance in new tests, with a six-fold increase in object interaction tasks.</p>

<p>The RL loop balances fast learning with thorough understanding by iterating LLM predictions and RM ratings. Like Bayesian modeling, it’s important to update beliefs as new evidence becomes available. The NN update is extremely powerful with all pieces assembled (figure). We have finally unveiled the paradigm of RLHF.</p>

<p>By combining RL with generative GPT-based architectures, every word is subject to a Bayesian update, meaning human feedback trains the NN at every single utterance. Imagine listening critically to a speaker and hanging on every single word uttered. One single wrong word can disrupt the entire message. We’ve all had this experience listening to speeches, hanging on every word. RLHF has effectively recreated it. Every word matters – that’s the level of precision RLHF brings to the table.<br><br><em>This is part of a weekly series covering generative AI as applied to investing, drawn from source material from the full-length book, <a href="https://www.amazon.com/Truth-Engine-Applying-AI-Investing-ebook/dp/B0CMQ1K6QX" target="_blank" rel="noopener noreferrer">Truth Engine: Applying AI to Investing</a>.</em></p>
