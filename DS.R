# Create a custom dataset
sales_data <- data.frame(
  Product_ID = c(101, 102, 103, 104, 105, 106, 107, 108),
  Product_Name = c("Smartphone", "Laptop", "Headphones", "Tablet",
                   "Smartwatch", "Camera", "Printer", "Speaker"),
  Category = c("Mobile", "Computers", "Accessories", "Mobile",
               "Accessories", "Electronics", "Electronics", "Accessories"),
  Units_Sold = c(120, 85, 150, 60, 95, 40, 30, 110),
  Price = c(55000, 95000, 4500, 35000, 15000, 70000, 25000, 8000),
  Discount = c(10, 15, 5, 8, 12, 10, 5, 7),
  Region = c("North", "South", "East", "West", "North", "South", "East", "West")
)

# View data
sales_data
str(sales_data)
summary(sales_data)
head(sales_data)
View(sales_data)
# Check for missing values
is.na(sales_data)
# Clean column names
library(janitor)
cleaned_sales_data <- clean_names(sales_data)
print(cleaned_sales_data)
head(cleaned_sales_data)
View(cleaned_sales_data)
#verify clean names
colnames(cleaned_sales_data)
#verify clean records
nrow(cleaned_sales_data)
ncol(cleaned_sales_data)
dim(cleaned_sales_data)
# Get unique values in Category and Region columns
unique_categories <- unique(cleaned_sales_data$category)
unique_regions <- unique(cleaned_sales_data$region)
print(unique_categories)
print(unique_regions)
#add new coulumn: Total sales after dicount
cleaned_sales_data$total_sales <- cleaned_sales_data$units_sold * cleaned_sales_data$price * (1 - cleaned_sales_data$discount / 100)
print(cleaned_sales_data)
View(cleaned_sales_data)
# Total sales by category
library(dplyr)
total_sales_by_category <- cleaned_sales_data %>%
  group_by(category) %>%
  summarise(total_sales = sum(total_sales))
print(total_sales_by_category)

# Total sales by region
total_sales_by_region <- cleaned_sales_data %>%
  group_by(region) %>%
  summarise(total_sales = sum(total_sales))
print(total_sales_by_region)
#round the sales value
total_sales_by_region$total_sales <- round(total_sales_by_region$total_sales, 2)
print(total_sales_by_region)
#convert region and category to factor
cleaned_sales_data$region <- as.factor(cleaned_sales_data$region)
cleaned_sales_data$category <- as.factor(cleaned_sales_data$category)
str(cleaned_sales_data)
# Visualizations
library(ggplot2)
# Bar plot of total sales by category
ggplot(total_sales_by_category, aes(x = category, y = total_sales, fill =
 category)) +
  geom_bar(stat = "identity") +
  labs(title = "Total Sales by Category",
       x = "Category",
       y = "Total Sales (after discount)") +
  theme_minimal()
#sort data by total sales
total_sales_by_category <- total_sales_by_category[order(-total_sales_by_category$total_sales),
                                                   ]
print(total_sales_by_category)
# Bar plot of total sales by region
ggplot(total_sales_by_region, aes(x = region, y = total_sales, fill =
 region)) +
  geom_bar(stat = "identity") +
  labs(title = "Total Sales by Region",
       x = "Region",
       y = "Total Sales (after discount)") +
  theme_minimal()
#view transformed data
sales_data
#summary of numeric data
summary(sales_data[,c("Units_Sold","Price","Discount")])
#mean and standard deviation of numeric data
sapply(sales_data[,c("Units_Sold","Price","Discount")],function(x) c(mean=mean(x),sd=sd(x)))
sapply(sales_data[,c("Units_Sold","Price","Discount")],function(x) c(median=median(x),IQR=IQR(x)))
sapply(sales_data[,c("Units_Sold","Price","Discount")],function(x) c(max=max(x),min=min(x)))
#total sales by region
aggregates <- aggregate(total_sales ~ region, data = cleaned_sales_data, sum)
print(aggregates)
#average sales by category
avg_sales_category <- aggregate(total_sales ~ category, data = cleaned_sales_data, mean)
print(avg_sales_category)
#average sales by region
avg_sales_region <- aggregate(total_sales ~ region, data = cleaned_sales_data, mean)
print(avg_sales_region)

#histogram of total sales
hist(cleaned_sales_data$total_sales, main = "Histogram of Total Sales",
     xlab = "Total Sales (after discount)", col = "lightblue", border = "black")

#boxplot of total sales by category
boxplot(total_sales ~ category, data = cleaned_sales_data,
        main = "Boxplot of Total Sales by Category",
        xlab = "Category", ylab = "Total Sales (after discount)",
        col = "lightgreen")
#barplot of total sales by region
barplot(aggregates$total_sales, names.arg = aggregates$region,
        main = "Barplot of Total Sales by Region",
        xlab = "Region", ylab = "Total Sales (after discount)",
        col = "lightcoral")
#scatter plot of units sold vs total sales
plot(cleaned_sales_data$units_sold, cleaned_sales_data$total_sales,
     main = "Scatter Plot of Units Sold vs Total Sales",
     xlab = "Units Sold", ylab = "Total Sales (after discount)",
     col = "purple", pch = 19)
# Add a regression line
abline(lm(total_sales ~ units_sold, data = cleaned_sales_data), col =
 "red")
#boxplot og price by category
boxplot(price ~ category, data = cleaned_sales_data,
        main = "Boxplot of Price by Category",
        xlab = "Category", ylab = "Price (USD)",
        col = "lightyellow")
# Save the cleaned data to a CSV file