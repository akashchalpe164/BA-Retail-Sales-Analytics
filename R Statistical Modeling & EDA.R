 
install.packages("dplyr", type = "binary")
install.packages("ggplot2", type = "binary")

head(NEW.CLEAN.DATASETS)
View(NEW.CLEAN.DATASETS)
dim(NEW.CLEAN.DATASETS)
str(NEW.CLEAN.DATASETS)

library(dplyr)
library(ggplot2)

glimpse(NEW.CLEAN.DATASETS)
summary(NEW.CLEAN.DATASETS)

#Missing values
missing_values <- colSums(is.na(data))
print(missing_values)

write.csv(
  data.frame(Column = names(missing_values),
             Missing_Values = as.numeric(missing_values)),
  "Missing_Values_Report.csv",
  row.names = FALSE
)

#Duplicate records
duplicate_count <- sum(duplicated(data))
cat("Duplicate Rows:", duplicate_count, "\n")

#Data summary
data_summary <- summary(data)
print(data_summary)

#Region wise analysis 
region_summary <- NEW.CLEAN.DATASETS %>%
  group_by(region) %>%
  summarise(
    Total_Revenue = sum(total_revenue, na.rm = TRUE),
    Total_Profit = sum(total_profit, na.rm = TRUE),
    Total_Units_Sold = sum(units_sold, na.rm = TRUE),
    Total_Orders = n_distinct(order_id)
  )
#revenue distribution
p1 <- ggplot(data, aes(x = total_revenue)) +
  geom_histogram(bins = 30, na.rm = TRUE) +
  labs(title = "Total Revenue Distribution",
       x = "Total Revenue", y = "Frequency") +
  theme_minimal()

print(p1)

ggsave("Revenue_Distribution.png", p1)


#profit Distribution
p2 <- ggplot(data, aes(x = total_profit)) +
  geom_histogram(bins = 30, na.rm = TRUE) +
  labs(title = "Total Profit Distribution",
       x = "Total Profit", y = "Frequency") +
  theme_minimal()

print(p2)

ggsave("Profit_Distribution.png", p2)

#region wise profits
region_summary <- NEW.CLEAN.DATASETS %>%
  group_by(region) %>%
  summarise(
    Total_Revenue = sum(total_revenue, na.rm = TRUE),
    Total_Profit = sum(total_profit, na.rm = TRUE),
    Total_Units_Sold = sum(units_sold, na.rm = TRUE),
    Total_Orders = n_distinct(order_id)
  )

print(region_summary)

write.csv(region_summary, "Region_Summary.csv", row.names = FALSE)

#rigen wise profit graph 
p3 <- ggplot(region_summary,
             aes(x = reorder(region, Total_Profit),
                 y = Total_Profit)) +
  geom_col() +
  coord_flip() +
  labs(title = "Region-wise Profit Analysis",
       x = "Region", y = "Total Profit") +
  theme_minimal()

print(p3)

ggsave("Region_Profit.png", p3)

#product wise analysis 
data <- as.data.frame(NEW.CLEAN.DATASETS)
class(data)

product_summary <- data %>%
  group_by(item_type) %>%
  summarise(
    Total_Revenue = sum(total_revenue, na.rm = TRUE),
    Total_Profit = sum(total_profit, na.rm = TRUE),
    Total_Units_Sold = sum(units_sold, na.rm = TRUE),
    .groups = "drop"
  )

print(product_summary)

write.csv(product_summary, "Product_Summary.csv",
          row.names = FALSE)

#Product wise Revenue graph 
p4 <- ggplot(product_summary,
             aes(x = reorder(item_type, Total_Revenue),
                 y = Total_Revenue)) +
  geom_col() +
  coord_flip() +
  labs(title = "Product-wise Revenue Analysis",
       x = "Product", y = "Total Revenue") +
  theme_minimal()

print(p4)

ggsave("Product_Revenue.png", p4)

#Sales channel Analysis 
channel_summary <- data %>%
  group_by(sales_channel) %>%
  summarise(
    Total_Revenue = sum(total_revenue, na.rm = TRUE),
    Total_Profit = sum(total_profit, na.rm = TRUE),
    Total_Orders = n_distinct(order_id),
    .groups = "drop"
  )

print(channel_summary)

write.csv(
  channel_summary,
  "Channel_Summary.csv",
  row.names = FALSE
)

#sales channel wiae profit analysis
p5 <- ggplot(channel_summary,
             aes(x = sales_channel, y = Total_Profit)) +
  geom_col() +
  labs(title = "Sales Channel-wise Profit Analysis",
       x = "Sales Channel", y = "Total Profit") +
  theme_minimal()

print(p5)

ggsave("Channel_Profit.png", p5)


#Multipal linear regression model
model_data <- data %>%
  select(order_id, units_sold, unit_price, unit_cost,
         region, item_type, sales_channel,
         order_priority, total_profit) %>%
  na.omit()

set.seed(123)

train_rows <- sample(
  seq_len(nrow(model_data)),
  size = floor(0.80 * nrow(model_data))
)

train_data <- model_data[train_rows, ]
test_data <- model_data[-train_rows, ]

#Build regression model
profit_model <- lm(
  total_profit ~ units_sold + unit_price + unit_cost +
    region + item_type + sales_channel + order_priority,
  data = train_data
)

print(summary(profit_model))


#Model Prediction
predictions <- predict(profit_model, newdata = test_data)

prediction_results <- data.frame(
  order_id = test_data$order_id,
  Actual_Profit = test_data$total_profit,
  Predicted_Profit = predictions,
  Error = test_data$total_profit - predictions
)

head(prediction_results)

write.csv(
  prediction_results,
  "Profit_Predictions.csv",
  row.names = FALSE
)


#Model evulation
actual <- test_data$total_profit

RMSE <- sqrt(mean((actual - predictions)^2))

R2 <- 1 - sum((actual - predictions)^2) /
  sum((actual - mean(actual))^2)

model_evaluation <- data.frame(
  Model = "Multiple Linear Regression",
  RMSE = RMSE,
  R_Squared = R2
)

print(model_evaluation)

write.csv(model_evaluation,
          "Model_Evaluation.csv",
          row.names = FALSE)





