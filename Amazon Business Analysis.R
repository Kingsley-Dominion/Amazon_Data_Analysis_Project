

# 1. LOAD REQUIRED LIBRARIES
# ==============================================
if (!require("tidyverse")) install.packages("tidyverse")
if (!require("lubridate")) install.packages("lubridate")
if (!require("scales")) install.packages("scales")
if (!require("gridExtra")) install.packages("gridExtra")
if (!require("corrplot")) install.packages("corrplot")
if (!require("viridis")) install.packages("viridis")

library(tidyverse)
library(lubridate)
library(scales)
library(gridExtra)
library(corrplot)
library(viridis)

# 2. IMPORT DATASET
# ==============================================
amazon <- read.csv("C:/Users/HomePC/Documents/Projects/R/Amazon2/Amazon.csv")

cat("Dataset Structure:\n")
str(amazon)
cat("\nRows:", nrow(amazon), " Columns:", ncol(amazon), "\n\n")

# 3. DATA PREPARATION
# ==============================================

# Convert OrderDate
amazon <- amazon %>%
  mutate(
    OrderDate = as.Date(OrderDate),
    OrderYear = year(OrderDate),
    OrderMonth = format(OrderDate, "%Y-%m"),
    MonthName = month(OrderDate, label = TRUE),
    Profit = TotalAmount - (Quantity * UnitPrice + ShippingCost + Tax),
    ProfitMargin = ifelse(TotalAmount > 0, Profit / TotalAmount * 100, 0)
  )

# Check missing values
missing_vals <- colSums(is.na(amazon))
print(missing_vals[missing_vals > 0])

# 4. DATA MANIPULATION & SUMMARY METRICS
# ==============================================

# Overall KPIs
total_sales <- sum(amazon$TotalAmount)
total_profit <- sum(amazon$Profit)
total_orders <- n_distinct(amazon$OrderID)
total_customers <- n_distinct(amazon$CustomerID)

cat("TOTAL SALES: $", format(total_sales, big.mark=","), "\n")
cat("TOTAL PROFIT: $", format(total_profit, big.mark=","), "\n")
cat("TOTAL ORDERS:", total_orders, "\n")
cat("TOTAL CUSTOMERS:", total_customers, "\n\n")

# Monthly Performance
monthly_summary <- amazon %>%
  group_by(OrderMonth) %>%
  summarise(
    Sales = sum(TotalAmount),
    Profit = sum(Profit),
    Orders = n(),
    AvgProfitMargin = mean(ProfitMargin)
  ) %>%
  arrange(OrderMonth)

# Category Performance
category_summary <- amazon %>%
  group_by(Category) %>%
  summarise(
    Sales = sum(TotalAmount),
    Profit = sum(Profit),
    Orders = n()
  ) %>%
  arrange(desc(Sales))

# Brand Performance
brand_summary <- amazon %>%
  group_by(Brand) %>%
  summarise(
    Sales = sum(TotalAmount),
    Profit = sum(Profit),
    UnitsSold = sum(Quantity)
  ) %>%
  arrange(desc(Sales))

# Payment Method Analysis
payment_summary <- amazon %>%
  group_by(PaymentMethod) %>%
  summarise(
    Sales = sum(TotalAmount),
    Orders = n()
  )

# Order Status Analysis
status_summary <- amazon %>%
  group_by(OrderStatus) %>%
  summarise(
    Orders = n(),
    Sales = sum(TotalAmount)
  )

# Top Customers
top_customers <- amazon %>%
  group_by(CustomerName) %>%
  summarise(
    Sales = sum(TotalAmount),
    Profit = sum(Profit),
    Orders = n()
  ) %>%
  arrange(desc(Sales)) %>%
  head(10)

# Geographic Performance
geo_summary <- amazon %>%
  group_by(Country, State, City) %>%
  summarise(
    Sales = sum(TotalAmount),
    Orders = n()
  ) %>%
  arrange(desc(Sales))

# Discount Impact
discount_analysis <- amazon %>%
  mutate(
    DiscountBand = cut(Discount,
                       breaks = c(-Inf, 0, 0.05, 0.1, 0.2, Inf),
                       labels = c("No Discount","0–5%","5–10%","10–20%","20%+"))
  ) %>%
  group_by(DiscountBand) %>%
  summarise(
    AvgProfitMargin = mean(ProfitMargin),
    Sales = sum(TotalAmount),
    Orders = n()
  )


# Convert OrderDate to Date format
amazon$OrderDate <- as.Date(amazon$OrderDate)

# Calculate summary metrics
summary_data <- amazon %>%
  mutate(Year = format(OrderDate, "%Y"))

# Top Performing Products (by Total Amount Sold)
top_products <- summary_data %>%
  group_by(ProductID, ProductName, Category) %>%
  summarise(
    TotalSales = sum(TotalAmount),
    TotalQuantity = sum(Quantity),
    TotalOrders = n(),
    AvgOrderValue = mean(TotalAmount),
    .groups = 'drop'
  ) %>%
  arrange(desc(TotalSales)) %>%
  head(10)

#Least Performing Products(by Total Amount Sold)
least_products <- summary_data %>%
  group_by(ProductID, ProductName, Category) %>%
  summarise(
    TotalSales = sum(TotalAmount),
    TotalQuantity = sum(Quantity),
    TotalOrders = n(),
    AvgOrderValue = mean(TotalAmount),
    .groups = 'drop'
  ) %>%
  arrange(TotalSales) %>%
  head(10)

#Top Performing Brands (by Total Amount Sold)
top_brands <- summary_data %>%
  group_by(Brand) %>%
  summarise(
    TotalSales = sum(TotalAmount),
    TotalQuantity = sum(Quantity),
    TotalOrders = n(),
    AvgOrderValue = mean(TotalAmount),
    ProductsSold = n_distinct(ProductID),
    .groups = 'drop'
  ) %>%
  arrange(desc(TotalSales)) %>%
  head(10)

# 3. Top Performing Categories (by Total Amount Sold)
top_categories <- summary_data %>%
  group_by(Category) %>%
  summarise(
    TotalSales = sum(TotalAmount),
    TotalQuantity = sum(Quantity),
    TotalOrders = n(),
    AvgOrderValue = mean(TotalAmount),
    UniqueProducts = n_distinct(ProductID),
    .groups = 'drop'
  ) %>%
  arrange(desc(TotalSales)) %>%
  head(10)

#Top Performing Cities (by Total Amount Sold)
top_cities <- summary_data %>%
  group_by(City, State, Country) %>%
  summarise(
    TotalSales = sum(TotalAmount),
    TotalOrders = n(),
    TotalCustomers = n_distinct(CustomerID),
    AvgOrderValue = mean(TotalAmount),
    .groups = 'drop'
  ) %>%
  arrange(desc(TotalSales)) %>%
  head(10)

#Top Performing States (by Total Amount Sold)
top_states <- summary_data %>%
  group_by(State, Country) %>%
  summarise(
    TotalSales = sum(TotalAmount),
    TotalOrders = n(),
    TotalCities = n_distinct(City),
    TotalCustomers = n_distinct(CustomerID),
    AvgOrderValue = mean(TotalAmount),
    .groups = 'drop'
  ) %>%
  arrange(desc(TotalSales)) %>%
  head(10)

#Yearly Performance Trends
yearly_performance <- summary_data %>%
  group_by(Year) %>%
  summarise(
    TotalSales = sum(TotalAmount),
    TotalOrders = n(),
    TotalCustomers = n_distinct(CustomerID),
    AvgOrderValue = mean(TotalAmount),
    .groups = 'drop'
  ) %>%
  arrange(Year)

# 5. DATA VISUALIZATION
# ==============================================

# Monthly Sales Trend

monthly_summary <- monthly_summary %>%
  mutate(
    Year = as.factor(substr(OrderMonth, 1, 4)),
    MonthDate = as.Date(paste0(OrderMonth, "-01")),
    MonthName = factor(format(MonthDate, "%b"), levels = month.abb)
  )

year_by_year_trend <- ggplot(
  monthly_summary,
  aes(x = MonthName, y = Sales, group = Year)
) +
  geom_line(color = "#1f77b4", size = 1.2) +
  geom_point(color = "#ff7f0e", size = 3) +
  facet_wrap(~Year, ncol = 2, scales = "free_y") +
  labs(
    title = "Monthly Sales Trend by Year",
    x = "Month",
    y = "Sales"
  ) +
  scale_y_continuous(labels = dollar_format()) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold"),
    plot.title = element_text(hjust = 0.5, face = "bold")
  )

print(year_by_year_trend)


# Top Products Bar Chart
ggplot(top_products, aes(x = reorder(ProductName, TotalSales), y = TotalSales)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  coord_flip() +
  labs(title = "Top 10 Products by Sales", x = "Product", y = "Total Sales") +
  theme_minimal()

# Top Brands Bar Chart
ggplot(top_brands, aes(x = reorder(Brand, TotalSales), y = TotalSales)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  coord_flip() +
  labs(title = "Top 10 Brands by Sales", x = "Brand", y = "Total Sales") +
  theme_minimal()

# Top Categories Bar Chart
ggplot(top_categories, aes(x = reorder(Category, TotalSales), y = TotalSales)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  coord_flip() +
  labs(title = "Top 10 Categories by Sales", x = "Category", y = "Total Sales") +
  theme_minimal()

# Top States Bar Chart
ggplot(top_states, aes(x = reorder(State, TotalSales), y = TotalSales)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  coord_flip() +
  labs(title = "Top 10 States by Sales", x = "State", y = "Total Sales") +
  theme_minimal()

# Yearly Sales Trend Line Chart
ggplot(yearly_performance, aes(x = Year, y = TotalSales, group = 1)) +
  geom_line(color = "steelblue", size = 1.5) +
  geom_point(color = "steelblue", size = 3) +
  labs(title = "Yearly Sales Trend", x = "Year", y = "Total Sales") +
  theme_minimal()



# Category Sales

sales_by_category <- ggplot(category_summary,
             aes(x = reorder(Category, Sales), y = Sales)) +
  geom_bar(stat = "identity", fill = "#2ca02c") +
  geom_text(
    aes(label = dollar(Sales)),
    hjust = -0.1,
    size = 4,
    fontface = "bold"
  ) +
  coord_flip() +
  labs(
    title = "Sales by Category",
    x = "Category",
    y = "Sales"
  ) +
  scale_y_continuous(
    labels = dollar_format(),
    expand = expansion(mult = c(0, 0.15))  # space for labels
  ) +
  theme_minimal()

print(sales_by_category)


# Profit by Brand

profit_by_brand <- ggplot(brand_summary %>% head(10),
             aes(x = reorder(Brand, Profit), y = Profit)) +
  geom_bar(stat = "identity", fill = "#9467bd") +
  geom_text(
    aes(label = dollar(Profit)),
    hjust = -0.1,
    size = 4,
    fontface = "bold"
  ) +
  coord_flip() +
  labs(
    title = "Top 10 Brands by Profit",
    x = "Brand",
    y = "Profit"
  ) +
  scale_y_continuous(
    labels = dollar_format(),
    expand = expansion(mult = c(0, 0.15))  # space for labels
  ) +
  theme_minimal()

print(profit_by_brand)


# Payment Method Share
Payment_Method_Share <- ggplot(payment_summary, aes(x = "", y = Sales, fill = PaymentMethod)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y") +
  labs(title = "Sales Distribution by Payment Method") +
  theme_void()
print(Payment_Method_Share)


# Discount vs Profit Margin
Discount_vs_Profit_Margin <- ggplot(discount_analysis,
             aes(x = DiscountBand, y = AvgProfitMargin, fill = DiscountBand)) +
  geom_bar(stat = "identity") +
  labs(title = "Discount Impact on Profit Margin",
       x = "Discount Level",
       y = "Avg Profit Margin (%)") +
  theme_minimal() +
  theme(legend.position = "none")
print(Discount_vs_Profit_Margin)

# Correlation Heatmap
numeric_data <- amazon %>%
  select(Quantity, UnitPrice, Discount, ShippingCost, Tax, TotalAmount, Profit)

cor_matrix <- cor(numeric_data, use = "complete.obs")

corrplot(cor_matrix,
         method = "color",
         type = "upper",
         col = viridis(100),
         tl.col = "black",
         addCoef.col = "black")



