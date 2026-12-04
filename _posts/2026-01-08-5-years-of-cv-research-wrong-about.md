---
layout: post
title: "5 Years of CV Research Wrong About CNNs"
subtitle: "The Texture Bias Myth"
date: 2026-01-08 17:55:43 +0000
permalink: /p/5-years-of-cv-research-wrong-about/
description: "The Texture Bias Myth"
image: "/assets/substack/images/b7120d52-86ee-45cf-a391-fc4947db-d8d26508203a.webp"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-08-5-years-of-cv-research-wrong-about.mp3"
audio_duration: 888
audio_bytes: 10654022
original_url: "https://amicusai.substack.com/p/5-years-of-cv-research-wrong-about"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/42ea7705-83ea-4e49-b5c3-969d5abd-477116109624.png" alt="" loading="lazy" decoding="async">
</figure>

<p>NeurIPS 2025 presented as an oral in December</p>

<h2>Commentary</h2>

<p>I loved so many facets of this paper, even the title didn’t grab me. This is why you have to listen to at least a NotebookLM podcast to grok a paper. The first part I love about this paper is that it overturned what by now is taken as received wisdom that CNNs are sensitive to texture. This warms my heart that scientists are so skeptical that they would even question and smash a paradigm established by thousands of citations.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/a3c6a968-fbca-4756-a0d5-6b70063a-1d4818a18c93.png" alt="" loading="lazy" decoding="async">
  <figcaption>Guess not</figcaption>
</figure>

<p>The second part I loved about this paper is that it melds well with some studies I’ve been doing on drawing, which is primarily informed by the book, Drawing on the Right Side of the Brain. In that text, it decomposes drawing into local feature regeneration, and this is something that has to be learned. </p>

<p>As corroborated by this paper, humans take a more hierarchical view of shapes, and when you’re trying to generatively draw, you actually have to pay a lot more attention to local shapes. It might be said that CNNs are more like artists than how most humans see. And then there’s still some contention in which the podcast suggests that we’re in this quest to make CNNs seem more like humans. I’m not sure that’s the case.</p>

<p>It does make the case that CNNs can switch between different modes of feature reliance, whether it’s texture in remote sensing or local shape for more natural images. That seems like some of the flexibility that humans have, so I would say the distance between CNNs is not far, based on human learning flexibility, and that is the actual overall goal. </p>

<p>Third is that there is some paper crafting in this paper on describing medical imaging. Really, they’re talking about histology, whereas due to my specialty in MRI, I typically think of medical imaging as a grayscale activity, though it can be grayscale, it can be false color, it can include things like MRS, positron emission spectroscopy, different dyes, things like that. </p>

<p>So it can be quite a complex field, and they just barely touch upon it. So that is one dimension, I would love to explore further. All in all, this is an excellent paper and a worthy investigation. Always difficult to overturn previous work, especially if it feels established.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">14:48</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-08-5-years-of-cv-research-wrong-about.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-08-5-years-of-cv-research-wrong-about.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">14:48 listen · 60 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. So for nearly 5 years now, there has been this this universally accepted truth in the world of computer vision. When humans look at an image, we see the big picture. We prioritize an object’s overall shape. But machines specifically, convolutional neural networks, the CNN’s, they’re different. They’re fundamentally biased toward texture. They get caught up in all the fine details, the visual noise instead of the main structure.</p>
    <p>And that narrative, it really became possible. After the influential 2019 work by Geirhos and his colleagues, they formalized this whole texture bias hypothesis with something they called the Q conflict experiment. And their findings seemed, you know, totally definitive. If you force a standard model to pick between shape and texture, it almost always waits for texture,</p>
    <p>right? And that single finding has just profoundly shaped everything since. How researchers design models, how they train them, how they try to debias them. But today, we’re diving into brand new research that basically re-evaluates that entire premise. Our sources are proposing that standard ImageNet trained CNN’s are not texture biased at all. Instead, their reliance is focused squarely on a much more fragile feature, local shape.</p>
    <p>Yeah, this deep dive is really about an a necessary conceptual shift in how we even measure what models are prioritizing.</p>
    <p>We’re moving away from measuring feature bias, which is what that original experiment did by, you know, forcing a conflict, and we’re moving entirely to measuring feature reliance.</p>
    <p>Reliance. So, what the model actually needs to do its job, not just what it prefers in a fight.</p>
    <p>Exactly. Measuring bias is like setting up a wrestling match to see who wins. Measuring reliance is much more surgical. It’s asking how much does the model’s performance drop if we surgically remove feature X. This targeted suppression, it just allows for a much much cleaner interpretation of what’s truly essential to how the network functions.</p>
    <p>Okay, let’s unpack this because if this new research is right, we have to start by understanding exactly why that initial finding of texture bias might have been flawed.</p>
    <p>Walk us through the original Q conflict experiment. Can you that famous example?</p>
    <p>Certainly. So the classic experiment it involved synthesizing these hybrid images. They use neural style transfer to take the global silhouette, the shape of say an elephant and then combine it with the localized visual pattern, the texture of something completely different like an armchair. So you end up with an image that is structurally an elephant but it’s completely covered in this like fuzzy upholstered armchair fabric.</p>
    <p>And when a standard CNN saw that that elephant armchair thing, what happened.</p>
    <p>It almost universally classified it as the armchair, which meant it was prioritizing the texture over the elephant’s very recognizable global shape. That seemed definitive, but the new research points out some really serious limitations with that method.</p>
    <p>Okay, so let’s get into those conceptual issues. First, the conflict itself was maybe too simple.</p>
    <p>Way too simple. It forced a binary choice, shape or texture. But real world vision is so much more complex. This setup, it completely overlooked other crucial cues the model might be using like like color or depth or even context. And secondly, it kind of conflated Q salience with feature reliance.</p>
    <p>Okay, what’s the difference there? Salience versus reliance.</p>
    <p>Salience is just how much a feature stands out. It’s flashy. A model might prefer a really prominent queue in a forced fight, but that doesn’t mean its overall performance actually depends on that queue in a normal everyday setting.</p>
    <p>And I guess critically, the stylized images they used in that test, they immediately limit how much you can generalize from it. You can’t just apply that same process to say high-res medical images or satellite photos. They have totally different visual rules.</p>
    <p>Absolutely. But even beyond those conceptual problems, the new work pointed out some really specific methodological flaws, flaws in the original protocol that may have, you know, artificially boosted that texture bias finding.</p>
    <p>This is where it gets really interesting for me. Let’s dig into the specific design issues in those original stimuli.</p>
    <p>Okay, so the first flaw was that the so-called texture cue It wasn’t pure texture, not even close. The style transfer process, it unintentionally preserved other bits of information that included color and also subtle local shape structures, things like bits of contours or tiny silhouettes that were just embedded inside the pattern they transferred over. So, the model wasn’t really classifying just texture. It was classifying a whole complex bundle of cues.</p>
    <p>And the texture signal itself was what? Spatially overloaded.</p>
    <p>Exactly. Think of it this way. If you’re testing ing. If a machine prefers apples or oranges, but you put the orange texture on the object and you scatter it all over the background, you’re just screaming orange at the model across the entire image. In those Q conflict images, the texture cues weren’t just on the object, they were systematically inserted into the background, too. And since CNN’s work by aggregating local statistics, this just massively increased the signal strength for the texture class. The model could have been choosing it just because of signal dominance, not an intrinsic preference.</p>
    <p>And there was a quiet B on the human side of that experiment too, right?</p>
    <p>Yes. When the human participants had to make their choice, they clicked on icons that were just global shapes, silhouettes basically. That response format might have inadvertently, you know, nudged people toward prioritizing the global shape, especially if they were feeling uncertain, which could have overstated how much humans really rely on global shape compared to other cues.</p>
    <p>So, if the forced conflict method is flawed, how do we get a clearer picture? This brings us to the new methodology, quantifying performance degradation under systematic targeted suppression of individual features.</p>
    <p>Precisely this is the suppression based framework. We define three fundamental feature types shape, texture and color. And then we use these complimentary validated transformations to suppress one feature while trying to mess with the others as little as possible. It’s surgical removal.</p>
    <p>Okay, so let’s talk about that surgery. How do you surgically remove shape information without totally destroying the texture?</p>
    <p>So for shape, which is really about the spatial arrangement and contour, We suppressed it with methods like patch shuffle. Imagine you take a high-res image of a car and you just randomly scramble all the little 16x6 pixel patches. You instantly lose the smooth silhouette, the global shape is gone. The spatial relationship is just destroyed. But the texture inside each one of those little patches, say the metallic sheen or the rubber of the tire, that’s still intact. You’ve killed the organization, but you’ve preserved the local pattern.</p>
    <p>That’s a great example. You’re destroying the spatial relationship which is the very definition of a recognizable shape.</p>
    <p>Right? Now, conversely, texture that’s defined by high frequency local variations, these repetitive patterns. This is suppressed using a technique called a bilateral filter or a gshian blur. It basically just smooths out all those fine grain details. Think of a slightly blurry photo. All that high frequency texture is gone, but the larger structural outlines, they often remain pretty clear.</p>
    <p>And finally, color. The chromatic information. That one’s got to be easier to suppress</p>
    <p>relatively. Yeah. You You can suppress color by just converting the image to grayscale or using something called channel shuffle to break the correlations between the color channels.</p>
    <p>And what’s crucial here is that the new research didn’t just eyeball these transformations. They were validated quantitatively.</p>
    <p>They were they used metrics like local variance for texture and something called edge sim for shape preservation just to make sure the transformations were doing their job right. They confirmed for instance that the bilateral filter offered the best trade-off. It really knocked down the texture while preserving the sharp structural shape info much better than other smoothing methods. That kind of technical rigor is what makes the results that come next so trustworthy.</p>
    <p>Which brings us to experiment 4, the direct test against this texture bias myth. They compared humans and models on a curated imagenet-like data set and the results are in relative accuracy. So the percentage of performance you keep after suppression. What happened when they hit that standard ResNet 50 CNN with the texture suppression hammer?</p>
    <p>The find was explosive because it just directly contradicted the entire consensus. The CNN’s are not strongly reliant on texture. Under texture suppression, that bilateral filtering, the standard Resonate 50 retained a really robust 80% of its original performance. Classification was largely unaffected. This was pretty similar to the drop they saw under global shape suppression where it retained 83% accuracy.</p>
    <p>80% retained performances. That’s definitely not a bias toward texture. So, if that bias is false,</p>
    <p>what does the CNN actually dependent on where’s the weak spot.</p>
    <p>That 80% is far from devastating. The highest vulnerability for that standard CNN was found under local shape suppression. Accuracy just plummeted to a staggering 28% retained performance.</p>
    <p>Wow. 28%. That is that’s nearly a complete failure. What are we talking about when we say local shape? That’s so vital.</p>
    <p>We’re talking about the specific small part level contours, the fine curvature of an ear, the exact corner of an eye socket, the tiny little junctions where two structures meet, the standard traditionally trained model isn’t seeing the whole object silhouette. It is leaning heavily on these hyper specific small boundary features to make its decision. You remove or you scramble those local details and the whole classification just falls apart.</p>
    <p>And how did humans do under that same local shape suppression? Were we just as fragile?</p>
    <p>Not at all. I mean, humans also found local shape suppression to be the most disruptive, but we were vastly more robust than the CNN, retaining 76% accuracy. It shows that while local shape is important to us, We humans, we use a much broader, more hierarchical range of features, global context, abstract knowledge. We use all that to keep our performance high, even when the detailed contours are stripped away.</p>
    <p>But the research didn’t just stop with that older standard ResNet 50. Did modern architectures or training methods fix this extreme reliance on fragile local features?</p>
    <p>They did. Yeah. When I tested models trained with modern, you state-of-the-art methods or newer architectures like ConX TV2, they found that this heavy dependence was substantially mitigated. retained accuracy under local shape suppression jumped way up, landing somewhere between 62 and 65%. This suggests that the model’s reliance on these little local bits is related more to the specific optimization, the training regime that’s used, rather than being some kind of unfixable architectural flaw.</p>
    <p>But the real mic drop moment of that whole first experiment came from one specific model, the CLIP VIT model.</p>
    <p>Yes, the CLIP model, which is trained using vision language supervision, showed remarkably human aligned representations. Across the board, its retained accuracy just mirrored human performance more closely than any pure vision model did. And crucially, it retained 75.8% accuracy under that tough local shape suppression. That is nearly identical to the human performance of 76.3%. It really suggests that adding that semantic concept alignment which vision language training provides helps close that critical perceptual gap.</p>
    <p>So the conclusion for standard computer vision models is ditch the texture bias myth. The real Achilles heel at least for older models is this hyperfragile reliance on local shape. Okay, let’s pivot to experiment two. Does this finding hold true across all visual tasks or is that just an imagnet thing?</p>
    <p>And that’s the second core finding. This feature reliance, it’s not universal at all. It differs systematically and profoundly across distinct visual domains. It really depends on the inherent structure and the semantics of the data. The researchers compared three major domains. Standard computer vision or CV, medical imaging, MI, and remote sensing RS.</p>
    <p>Okay, we already know CV or imagenet your CIFAR 101 is strongly reliant on local shape. Where did you see the pattern start to differ?</p>
    <p>Medical imaging was a stark contrast models trained on MI data sets like patho mnist or retina mnist. They showed a strong and necessary dependence on color. In those domains, color suppression often caused the single biggest drop in accuracy. And this just reflects the reality of medical diagnosis, especially with histology slides where specific chemical stains highlight different cell structures and you know vibrant pinks and blues. If you take that critical information and make it grayscale, you’re essentially losing the primary diagnostic signal.</p>
    <p>That makes perfect sense. The color is the shape information in that context. Okay. And finally, remote sensing satellite and aerial imagery. I have to imagine texture plays a bigger role there.</p>
    <p>It absolutely does. RS models trained on high-res aerial data sets like UCRST or Deep Globe showed the highest texture reliance of all three domains. In remote sensing classes like like agricultural fields, residential areas, or bodies of water. They’re often defined by their fine grained surface patterns, by their texture.</p>
    <p>You don’t classify an urban area by its large scale silhouette. You classify it by the grid-like texture of buildings and roads. Color suppression also caused some notable drops there, too, which reflects the strong link between colors and land cover, like green for crops.</p>
    <p>That brings a tremendous amount of clarity to this. So, CV is shape prioritized. MI emphasizes color, and RS shows that strong texture sensitivity. It just confirms that the visual and semantic properties of the data itself are what’s critical in shaping a model strategy. It’s not some fixed built-in bias.</p>
    <p>Precisely. The texture bias isn’t some fixed flaw of all CNN’s. It’s just a learned strategy that models adopt when the domain demands it. Like in remote sensing, it’s flexible. It’s not fixed.</p>
    <p>So, to wrap this all up for you, we really have two major takeaways today. First, that long-held belief of CNN texture bias. It’s likely incorrect. The true bias in standard CNN’s is toward a fragile reliance on local shape. And second, feature reliance isn’t a fixed property at all. It’s a flexible property that’s profoundly shaped by the training regime and the specific visual semantics of the domain you’re working in.</p>
    <p>And we should briefly acknowledge that the study did note its own limitations, reminding us that, you know, achieving perfect feature isolation is impossible. Shape, texture, and color, they’re all continuous and interdependent. The transformations only reduce features. They don’t eliminate them entirely, and they can introduce tiny artifacts. But the resulting performance gaps. They clearly indicate a strategic learned reliance.</p>
    <p>That’s the nature of groundbreaking research, isn’t it? It opens up new questions even as it answers old ones. But let’s leave you with this final provocative thought, building on those really impressive CL results. If the gap between human and machine vision closes so significantly when models are trained with vision language supervision, what essential element does that semantic concept alignment bring that pure visual data training just cannot provide?</p>
    <p>It raises a huge question. question for future model design. How should we prioritize that alignment? If language is what provides the abstract, robust, and invariant concept of shape, enabling the model to ignore texture noise and focus on higher level structure, then maybe the key to making machines see like humans is to first teach them how to talk about what they see.”</p>
  </div>
</details>
