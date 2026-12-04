---
layout: post
title: "Neural Networks Learn to Fire Themselves: How Auto-Compressing Networks Cut Bloat by 80%"
subtitle: "The best way to predict the future is to create it. The second best way is to grok the top papers"
date: 2025-12-11 15:05:44 +0000
permalink: /p/neural-networks-can-be-smarter/
description: "The best way to predict the future is to create it. The second best way is to grok the top papers"
image: "/assets/substack/images/c0f2d4de-ac47-4b53-96b1-e991f776-ef74c4a650df.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-11-neural-networks-can-be-smarter.mp3"
audio_duration: 864
audio_bytes: 10372840
original_url: "https://amicusai.substack.com/p/neural-networks-can-be-smarter"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<p><strong>Auto-Compressing Networks. Vaggelis Dorovatas¹·², Georgios Paraskevopoulos³, Alexandros Potamianos¹·²</strong></p>

<p><strong>¹National Technical University of Athens, ²Archimedes RU, Athena RC, ³Institute of Language and Speech Processing, Athena RC</strong></p>

<p>NeurIPS 2025 Oral</p>

<h2>Commentary</h2>

<p>This paper has moved up the queue a reader request wanted to understand how engineering is changing costs (compute) demands.</p>

<figure class="post-figure">
  <a href="https://substack.com/@inferentialinvestor/note/c-183561903?utm_source=notes-share-action&amp;r=1v3y98" target="_blank" rel="noopener noreferrer"><img src="/assets/substack/images/3252817a-f66e-44b0-a027-a364c4e6-0dd03797de2f.png" alt="" loading="lazy" decoding="async"></a>
</figure>

<p>These types of papers that focus on the gradient flow, which is the signal that is used to change the weights of the neural network, are always very enjoyable because they are engineering neural network architecture at its most fundamental. Here, the main innovation is instead of residual network connections, which have shortcut connections up the neural network stack, they have additive long feedforward connections that route the output of every single layer to the network’s final objective in order to have a more clear gradient flow. Now, this doesn’t come at zero cost. They show that it requires more training time for equivalent depth, but they make sure that gradient signals aren’t redundant and so they don’t necessarily have to make incredibly deep networks without cause. This leads to overall more robust and right-sized neural networks.</p>

<p>The other nice part about this paper is that they do experiments all the way to ImageNet 1K, which is a fairly large size data set. This is a consequence of the field getting so much more competitive that any paper that used to just train on CIFAR-10, which is a much smaller and computationally tractable data set, is just waived off as too simplistic. It also helps that computational resources have increased significantly.</p>

<p>Approaches like these that will compress the neural network size to the right amount for the task, which imitates the biological flexibility we would find in an organism. Considering that most language model providers at scale are using sprawling mixture of expert models, works like these lead to more efficient and better performing AI for all tasks.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">14:24</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-11-neural-networks-can-be-smarter.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-11-neural-networks-can-be-smarter.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">14:24 listen · 115 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. So if you’re building, training, or just running modern AI systems, we’re talking vision transformers, BERT, large language models, you know that deep neural networks are well, they’re the foundation of everything.</p>
    <p>They’re incredibly powerful, but they have this massive operational problem. I mean, they’re resource hogs. They’re redundant, overparameterized, and just unbelievably expensive to deploy at scale.</p>
    <p>That’s the real paradox of modern AI, isn’t it? We got this incredible depth and training stability thanks to breakthroughs like residual networks or ResNets,</p>
    <p>right?</p>
    <p>But those very breakthroughs came at the cost of efficiency. The models are often just bloated. But today, we’re looking at research that promises not just to make networks trainable, but to architecturally force them to be lean,</p>
    <p>to be efficient from the start.</p>
    <p>Exactly. To be only as deep as they absolutely need to be.</p>
    <p>And we are diving deep into this concept of autocompressing networks or ACN’s. This isn’t just a minor tweak. It’s a fundamental redesign of how layers connect.</p>
    <p>A total redesign. ACN’s basically toss out the traditional short residual connections</p>
    <p>and they replace them with something pretty radical.</p>
    <p>Yeah. Additive long feed forward connections. They route the output of every single layer straight to the network’s final objective.</p>
    <p>Our mission today is to really get our heads around this architectural gravity or they’re calling auto-compression.</p>
    <p>We’re going to analyze exactly how this shifts the gradient flow compared to standard resonance. And most importantly, we’ll show you the empirical proof.</p>
    <p>And it is pretty stunning.</p>
    <p>It is across VIT, BERT, MLP mixers. It shows that ACN’s deliver these substantial measurable advantages in efficiency, robustness, and generalization. It basically proves models can learn their own necessary depth.</p>
    <p>Okay, let’s unpack this. We should probably start with the architectural baseline, resnets.</p>
    <p>Yeah, the standard.</p>
    <p>They’re the standard for a reason. They completely unlock the training of truly deep networks by solving the vanishing gradient problem. Those short identity skip connections were key.</p>
    <p>They made sure the gradient signal didn’t just fade away into nothing. It solved a decades old problem.</p>
    <p>But we need to look closer at what those short connections actually created.</p>
    <p>Right. Because resonance function less like a single deep network and more like a an ensemble of paths.</p>
    <p>An ensemble.</p>
    <p>Yeah. If you have n layers, you effectively have two to the power of n potential paths of varying lengths that the signal can take. that exponential redundancy is precisely what made them so robust to begin with.</p>
    <p>But if they’re an ensemble of exponentially many paths, then well, redundancy is baked right into the recipe.</p>
    <p>So what are the specific flaws that this new ACN architecture is trying to fix?</p>
    <p>The core issue is overparameterization and just layer redundancy. If you look at deeper ResNets, studies have shown you can often just remove entire blocks or layers.</p>
    <p>Yeah. And nothing happens.</p>
    <p>Almost zero degradation in performance. It suggests the model isn’t using those parameters effectively at all. They’re just structural waste.</p>
    <p>That’s incredible. So the very mechanism that saved deep learning, the skip connection, is now enabling all this unnecessary bloat.</p>
    <p>Exactly. Those short connections, while they stabilize training, they often act as shortcuts. Yeah. They let the gradient just bypass important transformation blocks, which means certain complex components get underutilized. This not only wastes power during inference, but can lead to worse generalization</p>
    <p>because parts of the network are bas basically undertrained,</p>
    <p>right? Or they overfit to specific features that the shortcut didn’t need to learn. And this structural flaw is what ACNs are designed to dismantle.</p>
    <p>So if ResNets rely on these short localized skip connections, bridging layer I to I +1, how exactly does an ACN rewire the network? What is this shift?</p>
    <p>It’s actually conceptually very simple. In a ResNet, the output of layer I is added to the input of layer I + one.</p>
    <p>Okay?</p>
    <p>In an ACN, the output of each layer I is connected directly additively to the network’s final output to the loss function itself.</p>
    <p>So instead of layer to layer, it’s layer to the end.</p>
    <p>Exactly. Every single layer connects straight to the final result, no matter how deep the network is.</p>
    <p>You’re creating an information superhighway for every layer to report its findings directly to the boss.</p>
    <p>That’s a perfect analogy. Every layer has to contribute directly to that final loss calculation. And this fundamentally changes the training dynamics and introduces what the researchers call autocompression.</p>
    <p>So because every layer has to justify its existence.</p>
    <p>It’s forced to. The network is naturally incentivized to push the most essential highquality information into its earliest layers.</p>
    <p>And if the early layers are already solving, say 90% of the task, then the later layers have almost nothing left to do</p>
    <p>precisely. They become architecturally redundant. The model organically compresses itself without any external pruning or complex regularization.</p>
    <p>It’s just baked into the design.</p>
    <p>It’s purely from the architectural design and the results are Stunning ACN’s achieve between 30 to 80% architectural compression across vision transformers, MLP mixers, and BERT. All while matching or even exceeding the accuracy of the full baseline.</p>
    <p>Okay, I get the goal, but for this to really stick, we have to understand the mechanism, this compression. It ultimately boils down to how the error signal travels backward, right? The gradient flow dynamics.</p>
    <p>Absolutely. This is the key technical differentiator. So, think back to the ResNet,</p>
    <p>okay?</p>
    <p>When the network is figuring out how to update layer I the error signal flows back through that exponential number of paths it’s two to the power of li the gradient signal is just highly distributed</p>
    <p>in ACNS because of those long direct connections</p>
    <p>the path count is linear it’s just li now crucially both architectures have what’s called the direct gradient or DG component</p>
    <p>the information super highway</p>
    <p>that’s the one it’s the clearest possible signal from the loss function directly back to layer I</p>
    <p>so I have to ask if the path is linear, doesn’t that risk over optimizing the early layers? You know, to the point of making the structure fragile, like you’re trading one kind of instability for another.</p>
    <p>That’s a really sharp question and it gets right to the heart of it. In resonance, that DG path is heavily diluted. It’s competing with an exponential number of other paths.</p>
    <p>So, the signal is weak.</p>
    <p>It’s distributed and often weak. But in ACN’s, because the path count is linear, the DG contribution is significantly stronger, especially in those early layers. They get a loud, clear, concentrated signal about how they’re contributing to the final error.</p>
    <p>So, the early layers get the clearest instructions on how to become expert future extractors and fast.</p>
    <p>Exactly. This combination, a strong DG and a relatively weaker feed forward signal going through the other layers. It induces what they call implicit layer-wise training.</p>
    <p>Layer-wise training.</p>
    <p>Yes. Early layers are trained aggressively. They focus on capturing the essential information first. And if the early layers successfully solve the task. The later layers are trained at a much much slower rate.</p>
    <p>They just learn to pass the signal through.</p>
    <p>They naturally gravitate toward becoming identity mappings. They pass the signal through unchanged, making them structurally redundant and easy to prune. That is the genius of autocompression.</p>
    <p>Okay, let’s put the theory into practice. What does 30 to 80% compression actually look like when we apply this to real world models?</p>
    <p>The evidence is really consistent. Let’s take the vision transformer or VAT. trained on ImageNet 1K, the ACVIT variant reached peak performance, the same accuracy as the baseline at only six layers.</p>
    <p>Only six</p>
    <p>six layers. The standard residual VT needed all 12 of its layers.</p>
    <p>Half the layers. I mean, just think about the implications for any organization deploying AI at scale. You’re not just saving compute on training. You’re fundamentally rethinking the cost of inference, the memory usage.</p>
    <p>Exactly. The savings multiply when you deploy. And now look at language models. The AC BERT architecture was fine-tuned on GLU tasks like QQP and QNLI. It naturally converged to using about 75% fewer layers.</p>
    <p>75%</p>
    <p>while maintaining equivalent performance to the full residual BERT. This has a massive implications for pre-training. You could pre-train a huge model and then automatically discard the unneeded top layers for smaller specialized downstream tasks.</p>
    <p>But the most striking finding for me, the real aha</p>
    <p>moment is that ACN adapt their depth based on how hard the task is. They don’t just compress. They compress smartly.</p>
    <p>It’s true flexibility. So, the researchers tested this AC mixer on CIFAR 10 subsets. When they gave it an easy task, a simple two class classification, the ACN used only eight layers to get high accuracy.</p>
    <p>So, it decided it only needed eight layers to tell the difference between a cat and a dog.</p>
    <p>Correct. But then they ramped up the difficulty to a 10 class problem. All 10 classes.</p>
    <p>Much harder.</p>
    <p>Right. And the network utilized its full depth. It needed all 12 layers. to achieve the required performance. The capacity was there, but it wasn’t wasted on the easier job.</p>
    <p>And the traditional residual mixer, what did it do?</p>
    <p>It used its full depth, all 12 layers, whether the task was simple two class or complex 10 class. It just demonstrates so clearly the structural redundancy in the ResNet where the ACN was just elegantly flexible.</p>
    <p>Okay, so efficiency is proven, but does that compact concentrated knowledge actually generalized better in the real world? I mean, what happens when you throw noise at it?</p>
    <p>The answer is a pretty clear yes. They test did ACVIT against increasing levels of noise Gaussian salt and pepper on ImageNet 1K. The ACVAT showed superior robustness to the residual VAT</p>
    <p>and the gap grew bigger with more noise.</p>
    <p>It widened dramatically as the noise levels increase.</p>
    <p>So why are ACN’s better at handling noise? What’s the theory?</p>
    <p>We suspect it goes back to the connectivity in architectures with all those short skip connections. Noise that’s introduced at one layer can propagate and accumulate through all those different pathways.</p>
    <p>It gets amplified.</p>
    <p>It seems the long connection design of ACN’s which is structurally closer to a true feed forward network appears to mitigate that noise amplification. You get a much cleaner signal path overall.</p>
    <p>What about low data scenarios? Because data scarcity is still one of the biggest bottlenecks out there.</p>
    <p>Here ACN showed superior generalization in low data regimes like training on CIFAR10 with only 100 samples per class. ACN’s achieved lower training and test loss in fewer epochs.</p>
    <p>Faster convergence, lower loss. which when data is limited is a really powerful indicator that the ACN is learning fundamentally more generalizable representations from that scarce input. Okay, let’s tackle one of deep learning’s worst enemies, catastrophic forgetting, where a model trained on a new task just completely forgets older information.</p>
    <p>Showed a significant resilience to this on the split CIFAR 100 benchmark. They reduced catastrophic forgetting by up to 18% compared to Resonance</p>
    <p>18% is a lot.</p>
    <p>It is. And even more telling, as the researchers increased the ACN depth, the level of forgetting decreased. That’s the ideal behavior you want in continual learning.</p>
    <p>So why does adding depth in ACN’s help with forgetting? Usually adding layers just makes the problem worse in standard ResNets.</p>
    <p>And that’s exactly what happened with the ResNets in the study. They show the opposite pattern. We think it’s because ACN’s by design compress the knowledge for the current task into the early layers,</p>
    <p>right?</p>
    <p>Which leaves the deeper layers largely unchanged and ready. They effectively preserve unused capacity. This pristine capacity acts like a clean slate, ready to specialize for a new task without overwriting the crucial representations already learned in those lower layers.</p>
    <p>They also benchmarked this against existing compression techniques, didn’t they? The ones that used regularization to prune layers later on.</p>
    <p>They did and ACN’s significantly outperformed those regularization-based methods like aligned and layer skip in transfer learning scenarios. It just confirms that the implicit architectural compression leads to better representations without needing all that delicate task specific hyperparameter tuning.</p>
    <p>So let’s bring this all together. ACN’s use these long feed forward connections to fundamentally change the gradient landscape. This induces autocompression which structurally makes 30 to 80% of the upper layers just redundant.</p>
    <p>Mhm.</p>
    <p>And they match or exceed ResNet performance while giving us better efficiency, better generalization, and improved robustness across vision and language. The practical advantage is enormous really because ACN’s are plug-and-play. You don’t need specialized hardware or software or inference optimization schemes. You just change the wiring.</p>
    <p>Is there a catch?</p>
    <p>Well, I should note the researchers did find ACNs require increased training time. They take longer to converge than residual networks. But given the gains you get in robustness and generalization, that upfront time investment seems entirely justified.</p>
    <p>And crucially, they don’t replace but they complement existing efficiency approaches</p>
    <p>like early exit. methods.</p>
    <p>No, absolutely. The synergy there is fantastic. Early exit methods are only as good as the quality of their early representations.</p>
    <p>And ACN’s are forced to create high-quality early representations.</p>
    <p>Exactly. They’re forced to compress that high-quality task-solving information into the first few layers. So, they become the perfect partner for early exit. When they combined it with a shared early exit head, the ACN got a staggering 3.3 time speed up.</p>
    <p>Wow.</p>
    <p>Yeah. Compared to the full residual baseline, it proves that high quality compression is the key to effective early exiting.</p>
    <p>That thought that efficiency can be built right into the architecture itself is it feels profound. What if this is the pivot we’ve been waiting for? We talk about system one fast intuitive thinking versus system two deep deliberative thinking. ACN’s highlight the potential of architectural design as an implicit form of regularization. It feels like we’re moving toward networks that aren’t static but are truly self- adapting, allocating depth and capacity dynamically based only on task complexity. I mean, what new frontier opens up when we design systems that are structurally incapable of generating waste?</p>
    <p>It forces us to stop viewing depth as an automatic good. Instead of fighting redundancy after we’ve trained some bloated network, ACN’s teach us to design networks where information density is maximized from layer 1. The true potential lies in realizing an AI that is inherently mindful of its own resource consumption.”</p>
  </div>
</details>
