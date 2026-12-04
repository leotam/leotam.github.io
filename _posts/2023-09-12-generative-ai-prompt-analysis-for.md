---
layout: post
title: "Generative AI Prompt Analysis For Securities Rating"
date: 2023-09-12 18:01:45 +0000
permalink: /p/generative-ai-prompt-analysis-for/
description: "Abstract:"
image: "/assets/substack/images/369d6e8d-5bf7-4b83-8e06-f26a2cec-d492f076c9af.png"
series: ai-investing
categories: [ai-investing]
original_url: "https://amicusai.substack.com/p/generative-ai-prompt-analysis-for"
---

<p><strong>Abstract:</strong></p>

<p><em>This paper explores the potential of generative AI, specifically ChatGPT, in the domain of intrinsic value investing. We present an experimental approach that compares step-by-step prompting techniques to end-to-end analysis, and demonstrate a surprising and counterintuitive result. Additionally, we discuss the advantages of Amicus AI, our purpose-built NLU technology for intrinsic value investing, and how it can be integrated with ChatGPT to create a powerful investment analysis tool. We also outline the limitations of the GPT API and the potential of incorporating GPT-4 into the workflow, as well as the challenges faced in utilizing such technology in this domain.</em></p>

<p><strong>Introduction</strong></p>

<p>The world of artificial intelligence has seen tremendous advancements in recent years, with generative AI models becoming increasingly sophisticated and versatile. One such groundbreaking AI technology is ChatGPT, which has demonstrated impressive potential in various applications, including intrinsic value investing. This paper presents a series of experiments that explore the use of ChatGPT in this domain, and compares its performance when prompted to work step-by-step or allowed to perform end-to-end analysis. Our findings reveal surprising results that challenge common assumptions about how AI models should be prompted to maximize their effectiveness.</p>

<p><strong>Background</strong></p>

<p><strong>2.1 Intrinsic Value Investing and the Importance of Free Cash Flow</strong></p>

<p>Intrinsic value investing involves evaluating a company's true value based on its financial health and performance metrics. Free cash flow, for instance, is a critical metric that indicates a company's ability to generate cash and maintain its financial stability, especially in high-interest-rate environments.</p>

<p><strong>2.2 ChatGPT and Prompt Engineering</strong></p>

<p>ChatGPT, a generative AI model, can be utilized in intrinsic value investing through the process of prompt engineering. This involves crafting the right questions or prompts to get the most useful responses from AI models. One common technique in prompt engineering is the 'chain of thought' prompting, which guides the AI model step-by-step through a complex problem.</p>

<p><strong>Experiment Design</strong></p>

<p><strong>3.1 Prompt Variations</strong></p>

<p>We designed four different prompts for ChatGPT, with some asking the model to think step-by-step, while others allowed for end-to-end analysis. We also included a prompt asking the model to 'think like Warren Buffett,' to examine whether such an instruction could improve results.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/369d6e8d-5bf7-4b83-8e06-f26a2cec-d492f076c9af.png" alt="" loading="lazy" decoding="async">
</figure>

<p><em>Four prompts with modifications on thinking step-by-step (SBS) or personify Warren Buffett</em></p>

<figure class="post-figure">
  <img src="/assets/substack/images/3bc23c2e-0f21-4fb4-8c66-4f64c775-1a1055583502.png" alt="" loading="lazy" decoding="async">
</figure>

<p><em>Feature grid for experiments and chart presentation</em></p>

<p><strong>3.2 Results and Analysis</strong></p>

<p>Our experiments revealed that ChatGPT performed better when allowed to perform end-to-end analysis and was prompted to think like Warren Buffett. Surprisingly, the step-by-step prompting technique degraded the model's performance. Concretely, ChatGPT as a LLM is well-aware of typical Buffett guidelines for investing (large moat, margin of safety, accretive performance). On the other hand, most financial analysts use pure financials and the product logic requires that ChatGPT have some leeway to reason, which may deliver more accurate and useful results in intrinsic value investing.</p>

<p><strong>4.1 Ensemble Approach and Focus on Intrinsic Value Metrics</strong></p>

<p>Amicus AI, our purpose-built NLU technology for intrinsic value investing, utilizes an ensemble of submodels that focus on various intrinsic value metrics, such as free cash flow yield and profit margin. This approach allows for deeper analysis of a company's financial health, capturing nuances that are not always evident in single-metric models.</p>

<p><strong>4.2 Integration with ChatGPT</strong></p>

<p>We envision a system that combines the strengths of both Amicus AI and ChatGPT, providing the depth and accuracy of Amicus AI with the versatility and adaptability of ChatGPT. This integration could lead to a powerful investment analysis tool that can provide market-level insights similar to those offered by Amicus AI, but with the flexibility and adaptability of ChatGPT.</p>

<p><strong>4.3 The Experiment</strong></p>

<p>We aimed to test the impact of step-by-step prompting on the performance of ChatGPT, utilizing four distinct prompts. The prompts varied on two dimensions, the inclusion of step-by-step thinking, and the instruction to think like renowned investor Warren Buffett. The specific prompts used were as follows:</p>

<p>Vanilla Prompt: ChatGPT, posed as a financial analyst AI, was asked to analyze a company's financial filing and assign it a grade from A (top quintile) to F (bottom quintile), followed by a brief explanation of the reasoning behind the given rating.</p>

<p>Step-by-Step Prompt: Similar to the Vanilla Prompt, but with the additional instruction for ChatGPT to think sequentially and articulate its reasoning step by step.</p>

<p>Warren Buffett Prompt: Similar to the Vanilla Prompt, but with the instruction for ChatGPT to think like Warren Buffett.</p>

<p>Warren Buffett + Step-by-Step Prompt: A combination of prompts 2 and 3, with the additional instruction to think sequentially and articulate reasoning step by step.</p>

<p>We varied the temperature parameter from 0 to 1 for each prompt. The temperature parameter impacts the randomness of the model's outputs, with lower values leading to more deterministic responses and higher values leading to more diverse and potentially creative responses. The focus was to identify models that exhibit high accuracy and a high Matthews Correlation Coefficient (MCC), a measure akin to a multiclass F1 score that accounts for imbalances in the class distribution.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/5bb0a0c7-c357-486a-bcbc-20fadafa-9172c1bfbe71.png" alt="" loading="lazy" decoding="async">
</figure>

<p><em>Experimental results matching the feature grid. Note the expanded scale on prompt 3: personify Buffett</em></p>

<p><strong>Results and Discussion</strong></p>

<p>Contrary to our expectations, the prompts encouraging step-by-step thinking did not improve the model's performance. In fact, they led to a decrease in both accuracy and MCC. On the other hand, asking ChatGPT to 'think like Warren Buffett' improved the results significantly. The Warren Buffett prompt resulted in the highest MCC value of 0.9 and accuracy of 25%.</p>

<p>This finding suggests that when left to think in an end-to-end manner, ChatGPT is capable of producing more accurate and insightful results. This is a significant discovery as it challenges the common belief in the effectiveness of step-by-step thinking prompts in improving AI performance.</p>

<p><strong>5. Amicus AI: An Ensemble Approach</strong></p>

<p>While ChatGPT's results were impressive, it's worth noting the strengths of Amicus AI's ensemble approach. Unlike ChatGPT, Amicus AI uses an ensemble of submodels, each focusing on various intrinsic value metrics. This allows for a more comprehensive analysis of a company's financial health. In our latest ratings, we noted that free cash flow was a particularly robust metric, aligning with the prevalent "Cash is King" adage in high-interest-rate environments.</p>

<p><strong>6. Limitations and Future Work</strong></p>

<p>ChatGPT, as of now, operates on the granularity of a single company filing at a time. This stands in contrast to Amicus AI's more holistic view, which allows it to draw insights and make comparisons across multiple companies, sectors, and market conditions. This difference inspired us to explore a hybrid approach, combining the flexibility of ChatGPT with the comprehensive view offered by Amicus AI.</p>

<p>The exploration of such a blend, however, is not without its challenges. The current limitations of the GPT API, such as the maximum token count for input and response, as well as the cost, present significant hurdles. Despite these constraints, we are optimistic about the potential of such a combination, and preliminary results are promising.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/57ae607a-5ebb-4abe-b504-a53b2b89-a132779f283a.png" alt="" loading="lazy" decoding="async">
</figure>

<figure class="post-figure">
  <img src="/assets/substack/images/555f77fd-926e-43a3-a48b-b53f8deb-a69929f3a206.png" alt="" loading="lazy" decoding="async">
</figure>

<p><em>Pricing from OpenAI on ChatGPT models – Fetched May 3<sup>rd</sup>, 2023</em></p>

<p><strong>7. Incorporating GPT-4 into Amicus AI</strong></p>

<p>As we look forward, we are eager about the potential of integrating GPT-4 into our workflow. We envisage a system that combines the strengths of both approaches, providing us with a more robust and comprehensive financial analysis tool. This could involve utilizing GPT-4's ability to analyze and interpret text data, while also leveraging Amicus AI's ability to process and understand large amounts of numerical data.</p>

<p><strong>8. Conclusions</strong></p>

<p>The results of our experiment highlight the potential of GPT-4 for financial analysis. Encouraging the model to 'think like Warren Buffett' significantly improved performance, suggesting that AI models can indeed be influenced by the thought processes of successful investors. However, the decrease in performance when asked to think step-by-step indicates that end-to-end reasoning may be more effective for AI.</p>

<p>Despite the impressive performance of GPT-4, there is still a role for specialized financial analysis tools like Amicus AI. By combining these two approaches, we believe we can create a tool that is more than the sum of its parts, providing more accurate and comprehensive financial analysis.</p>

<p><strong>9. Future Directions</strong></p>

<p>There are several exciting directions for future work. The first involves further exploring the hybrid approach combining GPT-4 with Amicus AI. This could involve developing new methods to overcome the current limitations of the GPT API, or finding ways to better integrate the text analysis capabilities of GPT-4 with the numerical data processing abilities of Amicus AI.</p>

<p>Another direction involves further exploring the effects of different prompts on the performance of GPT-4. While our study focused on the impact of step-by-step thinking and emulating Warren Buffett, there may be other effective prompts that we have not yet explored. For example, prompts that encourage the model to think like other successful investors, or prompts that guide the model to focus on specific aspects of a company's financials, could also prove to be effective.</p>

<p>In conclusion, while the future of AI in financial analysis is still being shaped, our findings suggest that there are significant opportunities for enhancing the quality and depth of financial analysis through the use of AI models like GPT-4. As we continue to refine and develop these models, we are excited about the potential they hold for transforming the way we analyze and understand financial data.</p>

<p>DISCLAIMER: This Paper is not intended to provide any investment, financial, legal, regulatory, accounting, tax or similar advice, and nothing on this Paper should be construed as a recommendation, by Amicus AI, its affiliates or any third party, to acquire or dispose of any investment or security, or to engage in any investment strategy or transaction. You should consult your own investment, legal, tax and/or similar professionals regarding your specific situation and any specific decisions.</p>
