library(ggplot2)

#exploring the mtcars dataset(built-in dataset in R)

# Basic ggplot2: Initializing a plot
# Blank plot with data and aesthetics
ggplot(mtcars, aes(x = wt, y = mpg))

# Adding a geom (scatterplot)
ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point()

# Adding a statistical transformation (linear regression line)
ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point() + 
  geom_smooth(method = "lm")  # lm = linear model

# Adding a color scale (categorical)
ggplot(mtcars, aes(x = wt, y = mpg, color = factor(gear))) + 
  geom_point() + 
  scale_color_brewer(palette = "Set1")  # Brewer palette for colors


# Coordinate system: Flipped bar chart
ggplot(mtcars, aes(x = factor(cyl), y = mpg)) + 
  geom_bar(stat = "summary", fun = "mean")+
  coord_flip()# Mean mpg per cylinder


# Polar coordinates for a pie-like chart
ggplot(mtcars, aes(x = factor(1), fill = factor(cyl))) + 
  geom_bar(width = 1) + 
  coord_polar(theta = "y")


# Faceting by cylinders
ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point() + 
  facet_wrap(~ cyl)



# Applying a theme and labels
ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point() + 
  theme_minimal() + 
  labs(title = "Car Weight vs MPG", x = "Weight (1000 lbs)", y = "Miles per Gallon")


# Building a complex plot iteratively with mpg dataset
# Step 1: Initialize
p <- ggplot(mpg, aes(x = displ, y = hwy))  # displ: engine size, hwy: highway mpg
p  # Blank canvas

# Step 2: Add scatter points
p <- p + geom_point()
p

# Step 3: Add color by class
p <- ggplot(mpg, aes(x = displ, y = hwy, color = class)) + geom_point()
p

# Step 4: Add smooth trend
ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point() + 
  geom_smooth(method = "lm")  # lm = linear model

# Step 5: Add facets
ggplot(mpg, aes(x = displ, y = hwy, color = class)) + 
  geom_point() + 
  geom_smooth(method = "lm", se = FALSE) +  # Add linear trend line without confidence interval
  facet_wrap(~ class)  # Facet by car class

#step 6: Customize scales and theme
ggplot(mpg, aes(x = displ, y = hwy, color = class)) + 
  geom_point() + 
  geom_smooth(method = "lm", se = FALSE) +  # Add linear trend line without confidence interval
  facet_wrap(~ class) +  # Facet by car class
  scale_color_brewer(palette = "Set2") +  # Custom color palette
  theme_minimal() +  # Minimal theme
  labs(title = "Engine Displacement vs Highway MPG by Car Class", 
       x = "Engine Displacement (L)", y = "Highway MPG", color = "Car Class")



#common plot types
# Scatter plot with iris dataset
ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width, color = Species)) + 
  geom_point(size = 3) + 
  theme_minimal() + 
  labs(title = "Iris Sepal Dimensions", x = "Sepal Length", y = "Sepal Width")

#bar chart (count)
ggplot(mpg, aes(x = class, fill = class)) + 
  geom_bar() + 
  coord_flip() + 
  scale_fill_brewer(palette = "Paired") + 
  labs(title = "Count of Cars by Class", x = "Car Class", y = "Count")
#bar chart (mean)
ggplot(mpg, aes(x = class, y = hwy)) + 
  geom_bar(stat = "summary", fun = "mean", fill = "steelblue") + 
  labs(title = "Average Highway MPG by Class", x = "Car Class", y = "Average Highway MPG")

# Histogram
ggplot(mtcars, aes(x = mpg)) + 
  geom_histogram(binwidth = 5, fill = "lightgreen", color = "black") + 
  labs(title = "Distribution of MPG", x = "Miles per Gallon", y = "Count")
ggplot(mtcars, aes(x = mpg)) + 
  geom_histogram(binwidth = 5, fill = "lightblue", color = "black") + 
  labs(title = "Distribution of MPG", x = "Miles per Gallon", y = "Count")
#boxplot
ggplot(mpg, aes(x = class, y = hwy, fill = class)) + 
  geom_boxplot() + 
  theme_minimal() + 
  labs(title = "Highway MPG by Car Class", x = "Car Class", y = "Highway MPG")
# Violin plot
ggplot(mpg, aes(x = class, y = hwy, fill = class)) + 
  geom_violin() + 
  theme_minimal() + 
  labs(title = "Highway MPG Distribution by Car Class", x = "Car Class", y = "Highway MPG")


# Line chart with economics dataset
ggplot(economics, aes(x = date, y = unemploy)) + 
  geom_line(color = "blue") + 
  theme_minimal() + 
  labs(title = "Unemployment Over Time", x = "Date", y = "Number of Unemployed")


# Area chart
ggplot(economics, aes(x = date, y = psavert)) + 
  geom_area(fill = "lightblue", alpha = 0.6) + 
  theme_minimal() + 
  labs(title = "Personal Savings Rate Over Time", x = "Date", y = "Personal Savings Rate")


# Advanced customization
# Custom aesthetics and scales
ggplot(mtcars, aes(x = wt, y = mpg, size = hp, shape = factor(cyl))) + 
  geom_point(color = "blue", alpha = 0.7) + 
  scale_size_continuous(range = c(2, 10)) + 
  scale_shape_manual(values = c(16, 17, 15)) + 
  theme_minimal() + 
  labs(title = "Car Weight vs MPG with Horsepower and Cylinders", 
       x = "Weight (1000 lbs)", y = "Miles per Gallon", 
       size = "Horsepower", shape = "Cylinders")

# Custom theme
ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point(color = "darkgreen") + 
  theme_classic() + 
  labs(title = "Car Weight vs MPG", x = "Weight (1000 lbs)", y = "Miles per Gallon")


# Faceting with two variables
ggplot(mpg, aes(x = displ, y = hwy)) + 
  geom_point() + 
  facet_grid(drv ~ class) + 
  theme_minimal() + 
  labs(title = "Engine Displacement vs Highway MPG by Drive and Class", 
       x = "Engine Displacement (L)", y = "Highway MPG")

#annotations
ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point() + 
  geom_smooth(method = "lm", se = FALSE, color = "red") + 
  geom_text(aes(label = rownames(mtcars)), hjust = 0, vjust = -1, size = 3) + 
  theme_minimal() + 
  labs(title = "Car Weight vs MPG with Annotations", x = "Weight (1000 lbs)", y = "Miles per Gallon")

#saving a plot
p <- ggplot(mtcars, aes(x = wt, y = mpg)) + 
  geom_point() + 
  theme_minimal() + 
  labs(title = "Car Weight vs MPG", x = "Weight (1000 lbs)", y = "Miles per Gallon")
ggsave("car_weight_vs_mpg.png", plot = p, width = 8, height = 6, dpi = 300)
# Save as PDF
ggsave("car_weight_vs_mpg.pdf", plot = p, width = 8, height = 6)

