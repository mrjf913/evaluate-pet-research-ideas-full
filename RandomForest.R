# 分类任务示例（iris）
data(iris)
head(iris)

# 回归任务示例（mtcars）
data(mtcars)
head(mtcars)

#读入自己的数据
mydata <- read.csv()

# 划分训练集和测试集
set.seed(123)  # 确保可重复性
train_idx <- sample(1:nrow(iris), 0.7 * nrow(iris))
train_data <- iris[train_idx, ]
test_data <- iris[-train_idx, ]

# 构建随机森林模型
rf_model <- randomForest(
  Species ~ .,             # 公式：Species 是目标变量，其他列是特征
  data = train_data,       # 训练数据
  ntree = 500,             # 树的数量（默认500）
  mtry = 2,                # 每次分裂时考虑的变量数（分类默认 sqrt(p)，回归默认 p/3）
  importance = TRUE,       # 计算变量重要性
  proximity = TRUE         # 计算样本相似性（可选）
)

# 查看模型摘要
print(rf_model)

# 预测测试集
pred <- predict(rf_model, test_data)

# 混淆矩阵
table(Predicted = pred, Actual = test_data$Species)

# 计算准确率
mean(pred == test_data$Species)

