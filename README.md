# Turtle Games: Customer Loyalty, Segmentation and Sentiment Analysis

**Tools:** Python (pandas, scikit-learn, statsmodels, NLTK, TextBlob, matplotlib, seaborn), R (tidyverse, ggplot2)  
**Context:** LSE Data Analytics Career Accelerator, 2026. Course 3 of 3 (Advanced Analytics for Organisational Impact).

## The business question
Turtle Games, a global manufacturer and retailer of books, board games, video games and toys, wanted to improve sales by understanding its customers better. The analysis answered four questions:

1. How do customers accumulate loyalty points?
2. How can customers be segmented for targeted marketing?
3. What do customer reviews tell us about marketing and operations?
4. Can loyalty points be reliably predicted?

## What I did
Data on 2,000 customers was checked and cleaned in Python, then analysed with four methods:

- **Regression (Python):** simple and multiple linear regression to find what drives loyalty points, validated with an 80/20 train/test split
- **Decision tree (Python):** a regression tree, pruned from 23 levels to 4 so it stays explainable to the business
- **Clustering (Python):** k-means clustering on income and spending score, using the elbow and silhouette methods to choose five segments
- **Sentiment analysis (NLP, Python):** cleaned and tokenised customer reviews, created word clouds and calculated polarity scores with TextBlob
- **Statistics and final model (R):** explored the data with ggplot2, tested normality, and built a multiple linear regression model to predict loyalty points for new customers

## Key findings
- **Spending score and income drive loyalty points.** Together they explain 83% of the variation; adding age gives 84%. Each extra spending-score point adds about 33 points, and each extra £1,000 of income about 34 points.
- **Five customer segments:** the most valuable are high spenders with high incomes (356 customers), and the main growth opportunity is high earners who spend little (330 customers).
- **Reviews are mostly neutral to positive.** Customers liked gifts for children, learning and therapy uses, and Dungeons & Dragons accessories. They disliked craft kits with missing parts, confusing instructions and poor value.
- **Prediction has limits:** loyalty points are not normally distributed, and the linear model predicts negative points for very low spenders. The decision tree fitted better (R² = 0.94), suggesting a non-linear model suits this data.

## Key charts

**Customer segments (k-means clustering)**
![Customer segments](customer_segments.png)

**Customer sentiment from reviews**
![Customer sentiment](customer_sentiment.png)

## Recommendations
- Use a targeted marketing approach for each of the five customer groups
- Keep the most valuable customers with bonus points and early access to new games
- Encourage high earners who spend little with personalised offers and product previews
- Fix the problems customers mention: check craft kits for missing parts and write clearer instructions
- Next steps: find out how the spending score is calculated, and collect product names and types

## Files
- `Geffen_Lisa_Turtle_Games_Notebook.ipynb`: Python analysis (regression, decision tree, clustering, NLP)
- `Geffen_Lisa_Turtle_Games_R.R`: R analysis and final regression model
- `Geffen_Lisa_Turtle_Games_Report.pdf`: technical report
- `Geffen_Lisa_Turtle_Games_Presentation_Slides.pdf`: stakeholder presentation
- `customer_segments.png`, `customer_sentiment.png`: key slides from the presentation

*The dataset was provided by the course and is not included.*
