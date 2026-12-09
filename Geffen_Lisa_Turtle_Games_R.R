## LSE Data Analytics Online Career Accelerator 
# DA301:  Advanced Analytics for Organisational Impact

###############################################################################

# Assignment 5 scenario
## Turtle Games’s sales department has historically preferred to use R when performing 
## sales analyses due to existing workflow systems. As you’re able to perform data analysis 
## in R, you will perform exploratory data analysis and present your findings by utilising 
## basic statistics and plots. You'll explore and prepare the data set to analyse sales per 
## product. The sales department is hoping to use the findings of this exploratory analysis 
## to inform changes and improvements in the team. (Note that you will use basic summary 
## statistics in Module 5 and will continue to go into more detail with descriptive 
## statistics in Module 6.)

################################################################################

## Assignment 5 objective
## Load and wrangle the data. Use summary statistics and groupings if required to sense-check
## and gain insights into the data. Make sure to use different visualisations such as scatterplots, 
## histograms, and boxplots to learn more about the data set. Explore the data and comment on the 
## insights gained from your exploratory data analysis. For example, outliers, missing values, 
## and distribution of data. Also make sure to comment on initial patterns and distributions or 
## behaviour that may be of interest to the business.

################################################################################

# Module 5 assignment: Load, clean and wrangle data using R

## It is strongly advised that you use the cleaned version of the data set that you created and 
##  saved in the Python section of the course. Should you choose to redo the data cleaning in R, 
##  make sure to apply the same transformations as you will have to potentially compare the results.
##  (Note: Manual steps included dropping and renaming the columns as per the instructions in module 1.
##  Drop ‘language’ and ‘platform’ and rename ‘remuneration’ and ‘spending_score’) 

## 1. Open your RStudio and start setting up your R environment. 
## 2. Open a new R script and import the turtle_review.csv data file, which you can download from 
##      Assignment: Predicting future outcomes. (Note: You can use the clean version of the data 
##      you saved as csv in module 1, or, can manually drop and rename the columns as per the instructions 
##      in module 1. Drop ‘language’ and ‘platform’ and rename ‘remuneration’ and ‘spending_score’) 
## 3. Import all the required libraries for the analysis and view the data. 
## 4. Load and explore the data.
##    - View the head the data.
##    - Create a summary of the new data frame.
## 5. Perform exploratory data analysis by creating tables and visualisations to better understand 
##      groupings and different perspectives into customer behaviour and specifically how loyalty 
##      points are accumulated. Example questions could include:
##    - Can you comment on distributions, patterns or outliers based on the visual exploration of the data?
##    - Are there any insights based on the basic observations that may require further investigation?
##    - Are there any groupings that may be useful in gaining deeper insights into customer behaviour?
##    - Are there any specific patterns that you want to investigate
## 6. Create
##    - Create scatterplots, histograms, and boxplots to visually explore the loyalty_points data.
##    - Select appropriate visualisations to communicate relevant findings and insights to the business.
## 7. Note your observations and recommendations to the technical and business users.

###############################################################################

# Your code here.

# Import libraries
library(dplyr)
library(ggplot2)
library(moments)
library(corrplot)
library(tidyverse)

# Import the turtle_review_clean.csv data
turtle <- read.csv(file.choose(), header=T)

# Explore data
# View the first few rows of the data set.
head(turtle)

# Create a summary of the new data frame.
summary(turtle)

# View the dimensions of the data frame.
dim(turtle)

# Review the data types 
str(turtle)

# Check for null values
sum(is.na(turtle))

# Perform exploratory data analysis with tables and visualisations.
# Business questions:
# How are loyalty points distributed?(histogram)
ggplot(turtle, aes(x=loyalty_points)) + 
  geom_histogram(binwidth = 250, fill = 
                   'blue', color = 'black') +
  labs(title = 'Distribution of Loyalty Points',
       x = 'Loyalty points',
       y = 'Number of customers')
# Loyalty points are right-skewed. Most customers have between 0 and ~2,000
# points, peaking around 1,000-1,500. There is a distinct gap around 
# 2,000-2,800 points followed by a smaller cluster between ~2,800 and 5,000,
# with a few customers above 5,000. This suggests a separate segment of 
# high-loyalty customers, which I will investigate by comparing loyalty points
# with remuneration and spending score.

# Do customers who earn more have more loyalty points?(scatterplot)
ggplot(turtle, aes(x = remuneration, 
                   y = loyalty_points)) +
  geom_point(alpha = 0.4, color = 'red') +
  labs(title = 'Remuneration vs Loyalty Points',
       x = 'Remuneration(£k)',
       y = 'Loyalty points') +
  theme_classic()
# Loyalty points increase with remuneration, but the relationship is not
# simple. Below ~£55k, all customers have under ~2,000 points. Above ~£55k,
# customers split into a high-loyalty group and a low-loyalty group. Higher
# income enables higher loyalty but does not guarantee it, suggesting spending
# behaviour is the deciding factor.

# Do customers who spend more have more loyalty points?(scatterplot)
ggplot(turtle, aes(x = spending_score, 
                   y = loyalty_points)) +
  geom_point(alpha = 0.4, color = 'red') +
  labs(title = 'Spending vs Loyalty Points',
       x = 'Spending score',
       y = 'Loyalty points') +
  theme_classic()
# Loyalty points rise with spending score. For below ~40 the relationship is tight and almost linear:
# between ~40 and 60 customers cluster at 1,000-2,000 points. Above ~60, customers split into a high-loyalty
# group and a low-loyalty group. This mirrors the remuneration plot, suggesting high loyalty requires both
# high income and high spending.

# Is it the combination of both, high earners who spend a lot?(scatterplot coloured by spending_score)
ggplot(turtle, aes(x = remuneration, 
                   y = spending_score,
                   colour = loyalty_points)) +
  geom_point(alpha = 0.7) +
  scale_color_gradient(low='blue', high = 'red') +
  labs(title = 'Remuneration vs Spending Score, Coloured by Loyalty Points',
       x = 'Remuneration (£k)',
       y = 'Spending Score', colour = 'Loyalty points') +
  theme_classic()
# Plotting remuneration against spending score reveals five distinct customer segments. High loyalty points
# are concentrated almost exclusively among high earning and high spending customers. High earners with low
# spending, and high spenders with low income, both remain low-loyalty. This indicates loyalty points depend 
# on income and spending together, and suggests these five segments could be targeted separately.

# Does age matter?(scatterplot)
ggplot(turtle, aes(x = age, 
                   y = loyalty_points)) +
  geom_point(alpha = 0.4, color = 'red') +
  labs(title = 'Age vs Loyalty Points',
       x = 'Age',
       y = 'Loyalty points') +
  theme_classic()
# There is no clear relationship between age and loyalty points. Most customers of all ages hold under ~2,000
# points, and high-loyalty customers appear across the age range, with a slight concentration between 30 and
# 40. Age is therefore a weak predictor of loyalty compared with remuneration and spending score.

# Do men and women accumulate points differently?(boxplot of loyalty_points by gender)
ggplot(turtle, aes(x = gender, 
                   y = loyalty_points,
                   fill = gender)) +
  geom_boxplot( ) +
  labs(title = 'Loyalty Points by Gender',
       x = 'Gender',
       y = 'Loyalty points',
       fill = 'Gender') +
  theme_classic()

# Loyalty points are very similar for female and male customers:both have a median of ~1,300 points and nearly
# identical interquartile ranges(~800-1,800). Both genders show many high outliers above ~3000 points, 
# reflecting the high loyalty segment identified earlier. Gender is therefore not a meaningful driver of 
# loyalty;remuneration and spending score are far more important.


# Does education level make a difference?(boxplot by education)
# Put education level in logical order first.
turtle$education <- factor(turtle$education,
                           levels = c('Basic','diploma','graduate',
                                      'postgraduate','PhD'
                           ))

ggplot(turtle, aes(x = education, 
                   y = loyalty_points,
                   fill = education)) +
  geom_boxplot( ) +
  labs(title = 'Loyalty Points by Education Level',
       x = 'Education Level',
       y = 'Loyalty points',
       fill = 'Education Level') +
  theme_classic()
# Loyalty points are broadly similar across education levels, with medians between ~1,200 and ~1,500 points;
# diploma holders are slightly lowest. The Basic group shows a much wider spread and no outliers. High 
# outliers appear in all other groups. Education is therefore a weak driver of loyalty compared with 
# remuneration and spending score.

# Which products are linked to the highest loyalty customers?(bar chart of mean points per product(top10))
# Calculate mean loyalty points and customer count per product and keep 10 highest.
top_products <- turtle %>%
  group_by(product) %>%
  summarise(mean_points = mean(loyalty_points),
            customers =n(),
            .groups = 'drop') %>%
  arrange(desc(mean_points)) %>%
  head(10)

ggplot(top_products, aes(x = reorder(factor(product), mean_points), 
                         y = mean_points)) +
  geom_col(fill = 'blue' ) +
  labs(title = 'Top 10 products by Mean Loyalty Points ',
       x = 'Product ID',
       y = ' Mean Loyalty points') +
  theme_classic()
# View the data frame
top_products
# The top 10 products have mean loyalty points between 2,735 and 3,341. 
# Product 9080 has the highest mean, followed by 8962 and 4399;product 4415 
# is the lowest of the ten. Each product has exactly 10 customers so the
# averages are comparable but based on small samples.The differences are small,
# suggesting that these products attract the high-income, high-spending segment
# rather than one standing out.

summary(turtle$loyalty_points)


###############################################################################
###############################################################################

# Assignment 6 scenario

## In Module 5, you were requested to redo components of the analysis using Turtle Games’s preferred 
## language, R, in order to make it easier for them to implement your analysis internally. As a final 
## task the team asked you to perform a statistical analysis and create a multiple linear regression 
## model using R to predict loyalty points using the available features in a multiple linear model. 
## They did not prescribe which features to use and you can therefore use insights from previous modules 
## as well as your statistical analysis to make recommendations regarding suitability of this model type,
## the specifics of the model you created and alternative solutions. As a final task they also requested 
## your observations and recommendations regarding the current loyalty programme and how this could be 
## improved. 

################################################################################

## Assignment 6 objective
## You need to investigate customer behaviour and the effectiveness of the current loyalty program based 
## on the work completed in modules 1-5 as well as the statistical analysis and modelling efforts of module 6.
##  - Can we predict loyalty points given the existing features using a relatively simple MLR model?
##  - Do you have confidence in the model results (Goodness of fit evaluation)
##  - Where should the business focus their marketing efforts?
##  - How could the loyalty program be improved?
##  - How could the analysis be improved?

################################################################################

## Assignment 6 assignment: Making recommendations to the business.

## 1. Continue with your R script in RStudio from Assignment Activity 5: Cleaning, manipulating, and 
##     visualising the data.
## 2. Load and explore the data, and continue to use the data frame you prepared in Module 5.
## 3. Perform a statistical analysis and comment on the descriptive statistics in the context of the 
##     review of how customers accumulate loyalty points.
##  - Comment on distributions and patterns observed in the data.
##  - Determine and justify the features to be used in a multiple linear regression model and potential
##.    concerns and corrective actions.
## 4. Create a Multiple linear regression model using your selected (numeric) features.
##  - Evaluate the goodness of fit and interpret the model summary statistics.
##  - Create a visual demonstration of the model
##  - Comment on the usefulness of the model, potential improvements and alternate suggestions that could 
##     be considered.
##  - Demonstrate how the model could be used to predict given specific scenarios. (You can create your own 
##     scenarios).
## 5. Perform exploratory data analysis by using statistical analysis methods and comment on the descriptive 
##     statistics in the context of the review of how customers accumulate loyalty points.
## 6. Document your observations, interpretations, and suggestions based on each of the models created in 
##     your notebook. (This will serve as input to your summary and final submission at the end of the course.)

################################################################################



###############################################################
# STEP 1 & 2: LOAD THE DATA
###############################################################

# Load the libraries
# install.packages(c("tidyverse", "moments", "corrplot"))
library(tidyverse)   # tools for tidying data
library(moments)     # gives us skewness() and kurtosis()
library(corrplot)    # draws the coloured correlation grid

# Open the file turtle_reviews_clean.csv
turtle <- read.csv(file.choose(), header = TRUE)

# First look at the data
names(turtle)     # the column names. 
head(turtle)      # the first 6 rows

# Keep only the 4 numeric columns we need 
turtle_num <- select(turtle, age, remuneration, spending_score, loyalty_points)

# Check for any blank (missing) values.
colSums(is.na(turtle_num))


###############################################################
# STEP 3: DESCRIPTIVE STATISTICS
# "Describe what the numbers look like."
###############################################################
# 3a. Review distribution patterns

# Basic numbers for each column: min, max,mean, median, and the quartiles.
summary(turtle_num)

#  Create a histogram: a bar chart of how many customers have how many points.
hist(turtle_num$loyalty_points,
     main = "Distribution of loyalty points",
     xlab = "Loyalty points",
     col='blue',
     border = 'black')

# Create a Q-Q plot: if the dots follow the red line, the data is "normal" (bell-shaped).
# If the dots curve away, it is NOT normal.
qqnorm(turtle_num$loyalty_points)
qqline(turtle_num$loyalty_points, col = "red")

# Shapiro-Wilk test: p-value below 0.05 means "NOT normally distributed".
shapiro.test(turtle_num$loyalty_points)

# Skewness: 0 = balanced. Positive = long tail to the right.
skewness(turtle_num$loyalty_points)

# Kurtosis: 3 = normal. Above 3 = more extreme values than normal.
kurtosis(turtle_num$loyalty_points)
# 3a COMMENT:
# Histogram: loyalty points are right-skewed. Most customers have between 0 
# and 2,000 points, with the tallest bar at about 1,000-1,500 points 
# (around 600 customers). After 2,000 points the number of customers drops 
# sharply, with a smaller group stretching out to about 6,800 points, 
# creating a long tail to the right.
# The Q-Q plot curves sharply upwards at the high end, so loyalty
# points are NOT normally distributed. They are right-skewed:
# most customers have modest points, a small group has very high points.
# Shapiro-Wilk p-value = far below 0.05 which confirms not normal.
# Skewness = positive = long tail to the right.
# Kurtosis = 4.71(above 3), loyalty points more extreme values than a normal 
# distribution. A small group of customers have unusually high points.

# 3b. Choose and justify features: which columns are linked to points? 

#  Create a correlation table: numbers from -1 to 1.
#   Close to 1  = strong link (both go up together).
#   Close to 0  = no link.
round(cor(turtle_num), 2)

# Create a correlation heatmap (dark blue = strong link)
corrplot(cor(turtle_num), method = "color", addCoef.col = "black",
         type = "upper", tl.col = "black")

#  Create scatterplots: each dot is one customer.
# An upward cloud of dots = more of X goes with more loyalty points.
plot(turtle_num$spending_score, turtle_num$loyalty_points,
     xlab = "Spending score", ylab = "Loyalty points",
     main = "Spending score vs loyalty points")

plot(turtle_num$remuneration, turtle_num$loyalty_points,
     xlab = "Remuneration (£k)", ylab = "Loyalty points",
     main = "Remuneration vs loyalty points")

plot(turtle_num$age, turtle_num$loyalty_points,
     xlab = "Age", ylab = "Loyalty points",
     main = "Age vs loyalty points")

#  3b COMMENT:
# Spending score (r = 0.67) and remuneration (r = 0.62) have the strongest 
# links to loyalty points, so they were chosen as features. Age has a weak 
# link (r = -0.04).
# Concern: loyalty points are skewed, which can affect an MLR.
# Corrective action: check the residual plots; a square-root transformation 
# could reduce the skew.

###############################################################
# STEP 4: BUILD THE MULTIPLE LINEAR REGRESSION (MLR) MODEL
# "Create a formula that predicts points from the other columns."
###############################################################

# Model 1: predict points using spending score + income
model1 <- lm(loyalty_points ~ spending_score + remuneration,
             data = turtle_num)

# Model 2: the same, plus age
model2 <- lm(loyalty_points ~ spending_score + remuneration + age,
             data = turtle_num)

# 4a. Goodness of fit: how good is each model? 
# Look at: Adjusted R-squared (closer to 1 = better)
#          p-values / stars next to each column (*** = definitely useful)
summary(model1)
summary(model2)

# Compare the two Adjusted R-squared values side by side.
# The higher one is the better model.
summary(model1)$adj.r.squared
summary(model2)$adj.r.squared

# Model 1 (spending score + remuneration):
# Adjusted R-squared = 0.83, so the model explains about 83% of the variation 
# in loyalty points. Overall p-value < 2.2e-16, so the model is highly 
# significant. Both features are significant (***):
# - each extra spending score point adds about 33 loyalty points
# - each extra £1k of remuneration adds about 34 loyalty points
# Residual standard error = 534 points: a typical prediction is about 534 
# points out.

# Model 2 (spending score + remuneration + age):
# Adjusted R-squared = 0.84, so the model explains about 84% of the variation 
# in loyalty points. Overall p-value < 2.2e-16, so the model is highly 
# significant. All three features are significant (***):
# - each extra spending score point adds about 34 loyalty points
# - each extra £1k of remuneration adds about 34 loyalty points
# - each extra year of age adds about 11 loyalty points
# Residual standard error = 513.8 points: a typical prediction is about 514 
# points out. Age had almost no correlation with loyalty points on its own
# (r = -0.04), but it becomes useful once spending score is included, because 
# older customers tend to have lower spending scores (r = -0.22).
# Chosen model: model 2, because it has the higher adjusted R-squared and all 
# its features are significant.

# 4b. A visual presentation of the model. 
# Create a scatterplot of predicted points (across) vs real points (up).
# Dots close to the red line = the model guessed well.
plot(fitted(model2), turtle_num$loyalty_points,
     xlab = 'Predicted points', ylab = 'Actual points',
     main = 'Predicting Loyalty Points from Spending Score, Income and Age')
abline(0, 1, col = 'red')

# Check of the model:  Create 4 standard diagnostic charts.
# Mainly look at the top-right one (Q-Q): dots should follow the line.
par(mfrow = c(2, 2))
plot(model2)
par(mfrow = c(1, 1))

#  4c Usefulness, improvements, alternatives 
# Residual plots (model 2):
# Residuals vs Fitted: clear U-shape. The model overestimates mid-range 
# customers and underestimates customers at both the low and high ends, so the 
# relationship is NOT fully linear.
# Q-Q: residuals are close to normal in the middle, with some drift at the 
# upper end (a few customers have larger errors).
# Scale-Location: errors are largest at both ends and smallest in the middle, 
# so the error size is not constant.
# Residuals vs Leverage: all leverage values are very small(< 0.008), so no 
# single customer distorts the model.
# Overall: the model is useful (adjusted R-squared 0.84), but the U-shaped 
# pattern shows a straight-line model does not fully capture the relationship. 
# A transformation (e.g. square root) or a non-linear model such as a decision 
# tree could improve it.


# 4d. Predict points for made-up customers 
#  Create a data frame with three example customers(a low, medium and high 
# customer to see how the predictions change as spending and income go up).
new_customers <- data.frame(spending_score = c(20, 50, 80),
                            remuneration   = c(30, 50, 70),
                            age            = c(25, 40, 55))

# fit = best guess, lwr/upr = likely lowest and highest values
predict(model2, newdata = new_customers, interval = "prediction")

# 4d COMMENT:
# Low spender/earner (score 20, income 30k, age 25): -223 points 
# (range -1,232 to 786). Negative points are impossible, showing the model's 
# limits at the low end.
# Medium (score 50, income 50k, age 40): about 1,649 points(range 641 to 2,657).
# High (score 80, income 70k, age 55): about 3,521 points(range 2,512 to 4,530).
# Higher spending and income lead to many more loyalty points. The wide ranges 
# (about +/- 1,000 points) show predictions for individual customers should be 
# treated as estimates.


###############################################################
# STEP 5: EXTRA EXPLORATORY ANALYSIS (EDA)
# Look at spread and unusual values in each column.
###############################################################

# Standard deviation: how spread out each column is
sapply(turtle_num, sd)

#  Create boxplots and compare them
ggplot(turtle_num, aes(y = loyalty_points)) +
  geom_boxplot(fill = "blue") +
  labs(title = "Loyalty points", y = "Loyalty points")

ggplot(turtle_num, aes(y = remuneration)) +
  geom_boxplot(fill = "green") +
  labs(title = "Remuneration", y = "Remuneration (£k)")

ggplot(turtle_num, aes(y = spending_score)) +
  geom_boxplot(fill = "red") +
  labs(title = "Spending score", y = "Spending score")

ggplot(turtle_num, aes(y = age)) +
  geom_boxplot(fill = "yellow") +
  labs(title = "Age", y = "Age")

# 5 COMMENT (boxplots):
# Loyalty points: many outliers above the top whisker - a small group of 
# customers collects far more points than everyone else.
# Remuneration: the middle half of customers earn between about 30k and 63k, 
# with a median of about 48k. Incomes range from about 12k to 112k. The upper 
# whisker is longer, so incomes are slightly right-skewed (a few high earners). 
# No outliers.
# Spending score: the middle half of customers score between about 32 and 73, 
# with a median of about 50. Scores cover the full range from 1 to 99 and 
# the box is balanced, so spending scores are evenly spread. No outliers.
# Age: the middle half of customers are aged between about 29 and 49, with a 
# median of about 38. Ages range from about 17 to 72. The upper whisker is 
# longer, so there are slightly more older customers in the tail. No outliers.

# Conclusion: the three features are fairly well spread with no extreme values, 
# so they are suitable for the model. The skew is in loyalty points, 
# not in the features.
###############################################################
# STEP 6: DOCUMENT YOUR OBSERVATIONS
###############################################################
# Observations are written as comments under each output above
# (3a, 3b, Model 1, Model 2, 4c, 4d and 5), and summarised in Step 7.


##############################################################
# STEP 7 SUMMARY:
##############################################################
# Loyalty points are strongly right-skewed: most customers have fewer than 
# 2,000 points, while a small group holds up to about 6,800.
# A multiple linear regression using spending score, remuneration and age 
# explains about 84% of the variation in loyalty points (adjusted R-squared 
# = 0.84), and all three features are highly significant. Each extra spending 
# score point adds about 34 points, each extra 1k of income about 34 points, 
# and each extra year of age about 11 points. Spending and income are therefore
# the main drivers. However, the model predicts impossible negative points for 
# low spenders and earners, and the U-shaped residual plot shows the
# relationship is not fully linear. Predictions should be treated as estimates.
# Suggested actions: focus marketing on high-income, high-spending customers, 
# who earn the most points, and offer entry-level rewards or bonus points to 
# engage the large group of customers with few points.
# To explore further: test the model on new customer data, try a square-root 
# transformation, compare non-linear models such as
# decision trees, and investigate the separate high-points group above 
# 2,000 points.

###############################################################
# STEP 8: BACK UP YOUR WORK

###############################################################
















###############################################################################
###############################################################################




