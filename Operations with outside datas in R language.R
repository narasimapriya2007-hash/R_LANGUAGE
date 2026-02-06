data <- read.csv("E:/java/sales_data.txt", header = TRUE, sep = ",", stringsAsFactors = TRUE)

data$Order_Date <- as.Date(data$Order_Date)
data$Total_Sale <- data$Quantity * data$Price

print(head(data))
print(summary(data))
print(dim(data))

total_revenue <- sum(data$Total_Sale)
print(total_revenue)

print(aggregate(Total_Sale ~ Category, data, mean))
print(aggregate(Total_Sale ~ City, data, sum))
print(aggregate(Quantity ~ Product, data, sum))
print(table(data$Payment_Mode))

sales_by_category <- aggregate(Total_Sale ~ Category, data, sum)
barplot(sales_by_category$Total_Sale, names.arg = sales_by_category$Category, main = "Total Sales by Category")

daily_sales <- aggregate(Total_Sale ~ Order_Date, data, sum)
plot(daily_sales$Order_Date, daily_sales$Total_Sale, type = "l", col = "blue", main = "Daily Sales Trend", xlab = "Date", ylab = "Sales")

city_sales <- aggregate(Total_Sale ~ City, data, sum)
pie(city_sales$Total_Sale, labels = city_sales$City, main = "Sales Share by City")
