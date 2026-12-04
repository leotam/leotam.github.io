---
layout: post
title: "Why Humanoid Robots Fail"
subtitle: "Creating Anti-Fragility With Entropy Regularization"
date: 2026-01-11 23:40:15 +0000
permalink: /p/why-humanoid-robots-fail/
description: "Creating Anti-Fragility With Entropy Regularization"
image: "/assets/substack/images/90ce8946-17da-456a-b651-224c2162-4eb3813e23ba.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-11-why-humanoid-robots-fail.mp3"
audio_duration: 942
audio_bytes: 11300396
original_url: "https://amicusai.substack.com/p/why-humanoid-robots-fail"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/90ce8946-17da-456a-b651-224c2162-4eb3813e23ba.png" alt="" loading="lazy" decoding="async">
</figure>

<p>NeurIPS 2025, presented as an oral</p>

<h2>Commentary</h2>

<p>This paper is fascinating in that it seems many tech companies are hurtling toward autonomous robotics, yet this outlines one of the fundamental weaknesses of policy regularization. That is, making pathfinding more robust in robotics, humanoid robotics for instance, has so many weaknesses. </p>

<p>The other topic it dovetails with is all these demonstrations of robots walking across debris fields, and so now with the detail from this paper we realize that that is using policy regularization and is a lot more fragile than the video or demo would make it seem. </p>

<div class="video-embed">
  <iframe src="https://www.youtube-nocookie.com/embed/rRCXeCIFJ0U?rel=0" title="YouTube video" loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
</div>

<p>This also confirms our gut instinct that robotics is an incredibly hard problem and motivates the numerous frameworks on simulated reality and simulated data to augment the data-hungry rollouts necessary for a more robust regularization such as the one presented in the paper.</p>

<p>Lastly, we were pleased that the paper’s methods helped with one of our current RL projects, which we hope to announce soon.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">15:42</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-11-why-humanoid-robots-fail.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-11-why-humanoid-robots-fail.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">15:42 listen · 115 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive.</p>
    <p>Yeah.</p>
    <p>So, if you’ve ever worked with machine learning policies that have to interact with the real world,</p>
    <p>you know this feeling?</p>
    <p>Oh, yeah.</p>
    <p>You train a system, a robot arm, a self-riding feature, whatever it is, and it works perfectly. I mean, just flawlessly in your nice, clean, controlled simulation,</p>
    <p>of course.</p>
    <p>Then you deploy it and the moment I mean the very moment a little bit of real world noise shows up or some unexpected obstacle, it just fails. Yeah.</p>
    <p>Completely. And that gap, that failure point. That’s the whole challenge of robust reinforcement learning, isn’t it?</p>
    <p>It is. It’s the gap between theory and practice. And it is, it’s massive. Policies that are trained on these, you know, perfect nominal environments are just notoriously fragile.</p>
    <p>So, we need them to be resilient.</p>
    <p>We need them to be resilient to everything. Imperfect models, noisy observations, you name it. And for decades in machine learning, the go-to tool for this has been regularization. You’re basically adding a penalty to encourage simpler, safer solution. ions and in RL that usually means entropy regularization.</p>
    <p>Exactly. And when most people say that they’re talking about policy entropy regularization or per</p>
    <p>but today we’re doing a deep dive into its fascinating relative state entropy regularization SER.</p>
    <p>We are our mission today is really to give you the shortcut to understanding the very distinct kind of robustness that SER gives you because the sources we’ve compiled they suggest that STR offers a totally different type of protection. different how</p>
    <p>it’s specifically tailored to counter what we call structured and spatially correlated perturbations the kinds of problems that traditional peer methods just well they can’t handle them</p>
    <p>okay let’s unpack that let’s start with the intuition why does the old way policy entropy regularization fail when some big structured change happens</p>
    <p>well let’s use a classic navigation example something you’d see in a grid world when you use peer what you’re doing is forcing the agent to pick its actions stochastically you’re adding a bit of local random which sounds good. Randomness sounds robust.</p>
    <p>It sounds robust, but that randomness tends to stay localized. It’s all happening along the single dominant trajectory that the policy already thinks is optimal.</p>
    <p>So the agent might, you know, wiggle left or right on its favorite path, but it’s still fundamentally committed to that one line. Is that</p>
    <p>precisely? It’s still committed to that one line. So now imagine a huge unexpected obstacle like a big wall suddenly appears and blocks that path completely.</p>
    <p>The agent’s stuck. It’s stuck. Its policy, even with all its randomness, is still focused on that dead end. It’ll wiggle around the wall, but it won’t pivot. It won’t go explore a totally different part of the map because all its randomness is trapped on a now useless path.</p>
    <p>That makes perfect sense. The randomness is just too local. So, how does state entropy regularization, STR, flip that script?</p>
    <p>SR shifts the focus completely. It doesn’t really encourage random actions so much as it incentivizes broader coverage of the state space.</p>
    <p>Coverage of the map, you mean? Exactly. The regularization term is pushing the agent to spread its visits across multiple high reward paths, even paths that are slightly suboptimal. It wants uniformity across all the good solutions.</p>
    <p>So is forcing the agent to basically say, okay, I need to know path A, path B, and path C, and then if the world throws up a wall blocking path A.</p>
    <p>The SER trained agent already has robust knowledge of B and C, it can switch immediately. The peer agent, on the other hand, it might only They know the local variations of path A and it’s just stuck.</p>
    <p>So, it’s the difference between adding shock absorbers to a single race car track versus building multiple redundant highways.</p>
    <p>That is a core difference. It’s a fantastic analogy.</p>
    <p>All right, that’s a great intuition. Now, let’s move into the theory because the sources we have, they confirm this beautifully when we talk about reward uncertainty.</p>
    <p>Indeed, the theory shows that SCR exactly solves a specific type of reward robust RL problem. And the key distinction here, it’s all defined by the type of well, the type of adversary the regularization protects you against.</p>
    <p>Okay, let’s nail this down. What kind of adversary is peer, the old method, equipped to fight?</p>
    <p>Peer is robust against what we’d call a locally informed adversary? This means the attack, the perturbation, can only depend on what’s happening right now at the current state.</p>
    <p>So, it’s very short-sighted,</p>
    <p>very it can inject some local noise, make the reward in this one corner a little bit worse, but it can’t coordinate an attack across the whole map. It’s only only tackling state specific variations.</p>
    <p>So, it can make your coffee spill on Monday, but it can’t reroute all the city traffic for the whole week.</p>
    <p>That’s a great way of putting it. Now, STRC is robust against a globally informed adversary. This adversary has complete knowledge. It can exploit the global properties of your agents behavior. It’s state occupancy distribution.</p>
    <p>It knows where you spend all your time.</p>
    <p>It knows where you spend most of your time and where you spend the least. And it coordinates its attack across the entire state space. And that is why STR protects you against those big global structured attacks.</p>
    <p>That’s fascinating. If I were that kind of adversary trying to break a robot, I wouldn’t just tamper with one little sensor. I’d look at its usual route and put one huge catastrophic obstacle right in the middle.</p>
    <p>Exactly. And STR defends against that holistic attack. What’s more, the sources let us quantify this protection using the regularization strength parameter, you know, alpha,</p>
    <p>right?</p>
    <p>And the theory shows that alpha isn’t just turning up the randomness. It fundamentally and monotonically controls the type of conservativeness you get the whole structure of the uncertainty.</p>
    <p>Wait, really? So tuning alpha isn’t just turning a dial from 1 to 10. It’s like changing the physical rules of the systems robustness.</p>
    <p>That’s a great way to put it. When alpha is very low as it approaches zero, the induced uncertainty set is mathematically it’s link 50 like</p>
    <p>in plain English.</p>
    <p>In plain English, it means the system is obsessed with protecting against the maximum possible difference in reward at any single state it becomes super sensitive to the single worst case deviation.</p>
    <p>So it’s preventing the one worst spike in error.</p>
    <p>Correct. But as you crank alpha up towards infinity, the uncertainty set transforms. It becomes old dollar like. Now the adversary is constrained by the average difference in rewards across the whole state space.</p>
    <p>Oh.</p>
    <p>So the system is no longer hyperfocussed on one bad state. It’s concerned with the total global impact of the attack across all the states it visits.</p>
    <p>So if I’m getting this duality right, low Alpha gives me this really conservative locally focused robustness. High alpha gives me globally distributed robustness defending against attacks that spread their damage out. And that formally proves why SCR is so suited for these global problems.</p>
    <p>Precisely. That interpolation is the theoretical link between covering the state space and getting systemic robustness.</p>
    <p>Okay, we spent a lot of time on reward uncertainty. Now let’s pivot to kernel uncertainty.</p>
    <p>Yeah,</p>
    <p>this is where the actual rules of the world change. The environment behaves differently.</p>
    <p>Yeah. And this is often the more challenging problem in robust RL. The good news is that STR it still provides a non-trivial lower bound on performance under this kind of uncertainty.</p>
    <p>A lower bound</p>
    <p>and this lower bound is appealing because the uncertainty set it creates explicitly tied to that state distribution. We can actually reason about the distributional effects of the dynamics noise directly.</p>
    <p>And here’s where we get that really surprising insight. The paper suggests that adding peer the other regularizer on top of STR can actually hurt this guarantee.</p>
    <p>That’s right. The formal derivation shows that if you try to combine them, adding policy entropy regularization to state entropy regularization, it actually weakens this mathematically derived lower bound for performance when the world’s physics change.</p>
    <p>Wait, hold on. So, you’re telling me in some cases trying to add more local action randomness with peer on top of diversifying my state visits with SC actually makes our guarantee worse when the world changes. That feels completely counterintuitive.</p>
    <p>It is structurally counterintuitive. I agree. But it really highlights that these regularizers are optimizing for different statistical properties. They are not always complimentary. In this specific theoretical context, the math points to a structural advantage for using STR alone.</p>
    <p>But this isn’t a silver bullet. The research also presents what they call an impossibility result. What are the ultimate limits here?</p>
    <p>The limitation is pretty fundamental. NRP regularization, whether it’s state policy, or both. It cannot fully solve general kernel robust RL problems.</p>
    <p>And why is it impossible?</p>
    <p>Because the theory dictates that for a regularizer to truly protect against arbitrary changes in the transition dynamics in the kernel, that regularizer must depend on the reward function.</p>
    <p>It has to know what’s important.</p>
    <p>Exactly. It’s not enough to just look at the physics or the policy. The system needs to know which changes to the physics matter for the goal. Entropy regularization in its pure form is reward agnostic. It just doesn’t have that information.</p>
    <p>That makes the distinction really clear. And building on that limitation, the sources warn us about another scenario where entropy regularization doesn’t just fail to help, it can actually make things arbitrarily worse.</p>
    <p>Yes, the risk averse setting. This is a major warning for any safety critical application, something you’d measure with say conditional value at risk or CVR.</p>
    <p>And what’s the problem?</p>
    <p>The theory shows that for basically any setting of that temperature parameter alpha, you can construct an environment where entropy regularization severely hurts your risk averse performance.</p>
    <p>Why would forcing broad coverage hurt risk aversion? I mean, I would think having more options would be safer</p>
    <p>because risk aversion is fundamentally about prioritizing low variance trajectories. It’s about making sure your worst case outcome is acceptable, even if that means a slightly lower average reward.</p>
    <p>Okay,</p>
    <p>entropy regularization by its very definition wants uniformity and broad coverage. It might force the agent to it a path that has a high average reward but also has huge variance and you know catastrophic downside risk just to maximize that state space coverage risk averse RL wants the safest route entropy regularization wants the most comprehensive map</p>
    <p>that is a critical trade-off okay so we have strong theory here is the tool for global problems but with big limitations for kernel changes and risk now let’s see what happens when we actually run the experiments</p>
    <p>right let’s shift to the empirical evidence this is drawn from mini grid and the maj pusher environment and the experiments they strongly validate the core promise of STR for these catastrophic spatially correlated failures.</p>
    <p>Let’s focus on that catastrophic shift. What did the test look like</p>
    <p>in Mini Grid? It’s a simple navigation task. For the test, they introduced a huge structured change. They put a massive wall right across a connected area, completely cutting off the main optimal path to the goal.</p>
    <p>The exact scenario we talked about,</p>
    <p>the exact one. And the result, the SC R agent significantly outperforms peer and the unregularized baselines. The peer agent gets stuck at the wall just trying small local variations. The STR agent because it was trained to explore diverse paths. It just finds a way around.</p>
    <p>It leverages that state coverage.</p>
    <p>It does. It successfully circumvents the major obstacle. And we saw the same thing in the continuous robotic setting with pusher.</p>
    <p>What happened there?</p>
    <p>So the agent has to push a puck to a goal. The catastrophic change was placing a physical wall between the puck and the goal. Again, a major disturbance requiring a totally new plan. And again, Esser yielded substantially more robust performance. It’s not just a grid world thing.</p>
    <p>So, what about the other case? The small uniform noise that PER is supposed to be good at.</p>
    <p>They tested that, too. They scattered obstacle tiles all across the map, just simulating low-level noise. And here, both SR and PR improved robustness over the baseline. PR had a slight edge, but the sources make a key point. SR does not grade performance here.</p>
    <p>So you don’t lose the local robustness, you just gain the global kind.</p>
    <p>Exactly. And they went back to the reward uncertainty too.</p>
    <p>The global reward shift,</p>
    <p>right? They tested that by just randomizing the goal location in mini grid. Instead of being in one corner, it was moving all the time. This forces the agent to have broad knowledge and Esser Esser’s emphasis on visiting a wide range of states really paid off. It produced a much more substantial gain than peer.</p>
    <p>So empirically, SER is the clear winner for these big structured for global problems. Which brings us to the crucial practical warning, the Achilles heel of STER.</p>
    <p>Sample sensitivity. This is the operational cost. The research observed that SC’s benefits are highly sensitive to the number of rollouts you use for policy evaluation far more so than peer.</p>
    <p>Why is it so much more demanding</p>
    <p>statistically?</p>
    <p>Well, there are two reasons. First is purely statistical. To calculate policy entropy, you just need the action distribution at a given state. To calculate state entropy, you need to estimate the probability of visiting every single state in the environment. You’re mapping the system’s global behavior.</p>
    <p>That just sounds like a much bigger job.</p>
    <p>It is. Mathematically, the estimation error for state entropy decay is much much slower. In high dimensional environments, it’s dramatically worse. What this means is to get a reliable estimate for STR, you need exponentially more data, more rollouts.</p>
    <p>It’s a dominant source of statistical error,</p>
    <p>which means more time and more compute cost. You mentioned a second reason, a behavioral one. What happens if you don’t use enough rollouts, right? If you try to estimate state entropy from too few samples, say just one trajectory, the agent gets the completely wrong signal.</p>
    <p>How so?</p>
    <p>Instead of promoting diverse multipath behavior, SCR might accidentally incentivize the agent to choose the single deterministic longest possible path.</p>
    <p>Why on earth would it do that?</p>
    <p>Because a long deterministic path visits the maximum number of unique states within that single short roll out. It maximizes the estimated entropy based on sparse data even if the policy itself is incredibly fragile.</p>
    <p>That’s completely counterproductive. It’s rewarding the most brittle behavior possible.</p>
    <p>Exactly. And the empirical results confirm this. When they tested SC with a small number of rollouts, its performance was significantly worse than peer realizing the promise of STR requires a substantial rollout budget.</p>
    <p>Okay, so let’s synthesize all this.</p>
    <p>State entropy regularization is not just an exploration tool. It is a dedicated robustness mechanism. against major structural and global changes. The kind of changes that break single optimal paths. It’s uniquely powerful.</p>
    <p>But that power comes with very specific caveats. It has clear theoretical limitations, especially for changes in the world’s physics kernel robustness and for risk averse performance.</p>
    <p>And critically, that theory leads to a huge practical trade-off. The robustness benefits are expensive. The intentional breadth of experience that SER requires costs significantly more in sample complex. and computational budget.</p>
    <p>So, we’ve seen that when you’re facing a catastrophic shift in the environment, the solution isn’t just local randomization, which is what peer gives you. It’s this intentional and expensive breadth of experience from STR.</p>
    <p>And that leads directly to the core trade-off. Really, the final question you have to ask yourself when designing these systems in the real world.</p>
    <p>If optimizing for robustness against these spatially correlated failures, which are often rare catastrophic events, requires significantly more data, a much higher resource cost during training. Does maximizing robustness against that rare catastrophe always justify the increased expense or should you maybe settle for cheaper local robustness and save budget for deployment that required investment versus the perceived risk. That’s the ultimate hurdle.”</p>
  </div>
</details>
