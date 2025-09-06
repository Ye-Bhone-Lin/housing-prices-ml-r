library(randomForest)
library(e1071)
library(class)
library(ggplot2)
library(reshape2)
library(dplyr) 

data(iris)

View(iris)

str(iris)

summary(iris)

pairs(iris[, 1:4], 
      main = "Pairplot of Iris Dataset",
      pch = 19, # Set point character
      col = iris$Species) # Set colors based on species

sample(1:nrow(iris), 0.8 * nrow(iris)) -> train_index # 80% 20%  

iris[train_index, ] -> train_data 
iris[-train_index, ] -> test_data

View(train_data)

randomForest(Species ~ ., data = train_data, importance = TRUE, proximity = TRUE) -> iris.rf 

print(iris.rf) # we can see OOB has the error rate 5%

# At the confusion matrix, the model predicted False Negatives in Virginica.
# These cases should have been Versicolor, but it predicted Virginica 3 times.

predict(iris.rf , newdata=test_data) -> y_pred 

print(y_pred)

table(Predicted = y_pred, Actual = test_data$Species) -> confMatrix

as.data.frame(confMatrix) -> confMatrixDF 
c("Predicted", "Actual", "Count") -> colnames(confMatrixDF) 

ggplot(data = confMatrixDF, aes(x = Actual, y = Predicted, fill = Count)) +
  geom_tile() +
  geom_text(aes(label = Count), color = "white", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  theme_minimal() +
  labs(title = "Confusion Matrix", x = "Actual", y = "Predicted") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))