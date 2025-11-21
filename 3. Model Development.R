install.packages("tsDyn")
library(tsDyn)

# Suppose your dataset is: y, x1, x2 (all I(1))
vecdata1 <- data.frame(NHCCI[1:80],PPI_fab[1:80])
vecdata2 <- data.frame(NHCCI[1:80],PPI_mat[1:80])
vecdata3 <- data.frame(NHCCI[1:80],CLP[1:80])
vecdata4 <- data.frame(NHCCI2[1:56],CBI[1:56])
vecdata5 <- data.frame(NHCCI[1:80],BP[1:80])
vecdata6 <- data.frame(NHCCI[1:80],HS[1:80])
vecdata7 <- data.frame(NHCCI[1:80],M2[1:80])
vecdata8 <- data.frame(NHCCI[1:80],SP[1:80])

#Automatic Lag Selection
library(vars)
VARselect(vecdata1, lag.max=8, type="const")
# Fit a VECM with rank = 1 (one cointegration relationship),
# lag = 2 (VAR(2) in levels → VECM with 1 lag in differences)
vecm1 <- VECM(vecdata1,lag=5, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:80],PPI_fab[1:80]), lag.max=8, type="const")
vecm102 <- VECM(data.frame(NHCCI[1:80],PPI_fab[1:80]),lag=5, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:76],PPI_fab[1:76]), lag.max=8, type="const")
vecm103 <- VECM(data.frame(NHCCI[1:76],PPI_fab[1:76]),lag=3, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm103, n.ahead=4)
forecast_8 <- predict(vecm102, n.ahead=8)
forecast_12 <- predict(vecm103, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]
#rmse <- function(actual, predicted) sqrt(mean((actual - predicted)^2))

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

# Now select the rows you need
#actual_4 <- numeric_column[85:88]

rmse_4  <- rmse(numeric_column[81:84], as.numeric(fc_4))
rmse_8  <- rmse(numeric_column[77:84], fc_8)
rmse_12 <- rmse(numeric_column[73:84], fc_12)

rmse_4; rmse_8; rmse_12

fc_df <- data.frame(horizon = c(rep(4, length(fc_4)), rep(8, length(fc_8)), rep(12, length(fc_12))),forecast = c(fc_4, fc_8, fc_12))

write_xlsx(fc_df,"fcVCEM1.xlsx")

#######################VECM2

#Automatic Lag Selection
library(vars)
VARselect(vecdata2, lag.max=8, type="const")
# Fit a VECM with rank = 1 (one cointegration relationship),
# lag = 2 (VAR(2) in levels → VECM with 1 lag in differences)
vecm2 <- VECM(vecdata2,lag=6, r = 1, include = "const")
vecm202 <- VECM(data.frame(NHCCI[1:80],PPI_mat[1:80]),lag=6, r = 1, include = "const",estim = "ML")
vecm203 <- VECM(data.frame(NHCCI[1:76],PPI_mat[1:76]),lag=6, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm2, n.ahead=4)
forecast_8 <- predict(vecm202, n.ahead=8)
forecast_12 <- predict(vecm203, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]

#rmse <- function(actual, predicted) sqrt(mean((actual - predicted)^2))

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

rmse_4  <- rmse(numeric_column[81:84], as.numeric(fc_4))
rmse_8  <- rmse(numeric_column[77:84], fc_8)
rmse_12 <- rmse(numeric_column[73:84], fc_12)

rmse_4; rmse_8; rmse_12

fc_df <- data.frame(horizon = c(rep(4, length(fc_4)), rep(8, length(fc_8)), rep(12, length(fc_12))),forecast = c(fc_4, fc_8, fc_12))

write_xlsx(fc_df,"fcVCEM2.xlsx")



#######################VECM3

#Automatic Lag Selection
library(vars)
VARselect(vecdata3, lag.max=8, type="const")
# Fit a VECM with rank = 1 (one cointegration relationship),
# lag = 2 (VAR(2) in levels → VECM with 1 lag in differences)
vecm3 <- VECM(vecdata3,lag=3, r = 1, include = "const")
VARselect(data.frame(NHCCI[1:80],CLP[1:80]), lag.max=8, type="const")
vecm302 <- VECM(data.frame(NHCCI[1:80],CLP[1:80]),lag=3, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:76],CLP[1:76]), lag.max=8, type="const")
vecm303 <- VECM(data.frame(NHCCI[1:76],CLP[1:76]),lag=3, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm3, n.ahead=4)
forecast_8 <- predict(vecm302, n.ahead=8)
forecast_12 <- predict(vecm303, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

rmse_4  <- rmse(numeric_column[81:84], as.numeric(fc_4))
rmse_8  <- rmse(numeric_column[77:84], fc_8)
rmse_12 <- rmse(numeric_column[73:84], fc_12)

rmse_4; rmse_8; rmse_12


fc_df <- data.frame(horizon = c(rep(4, length(fc_4)), rep(8, length(fc_8)), rep(12, length(fc_12))),forecast = c(fc_4, fc_8, fc_12))

write_xlsx(fc_df,"fcVCEM3.xlsx")

#######################VECM4

#Automatic Lag Selection
library(vars)
VARselect(data.frame(NHCCI2,CBI), lag.max=8, type="const")

VARselect(vecdata5, lag.max=8, type="const")

VARselect(vecdata6, lag.max=8, type="const")

VARselect(vecdata7, lag.max=8, type="const")
VARselect(vecdata8, lag.max=8, type="const")
# Fit a VECM with rank = 1 (one cointegration relationship),
# lag = 2 (VAR(2) in levels → VECM with 1 lag in differences)
vecm4 <- VECM(vecdata4,lag=1, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI2[1:56],CLP[1:56]), lag.max=8, type="const")
vecm402 <- VECM(data.frame(NHCCI2[1:56],CBI[1:56]),lag=1, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI2[1:52],CLP[1:52]), lag.max=8, type="const")
vecm403 <- VECM(data.frame(NHCCI2[1:52],CBI[1:52]),lag=1, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm403, n.ahead=4)
forecast_8 <- predict(vecm402, n.ahead=8)
forecast_12 <- predict(vecm403, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

rmse_4  <- rmse(numeric_column[56:60], as.numeric(fc_4))
rmse_8  <- rmse(numeric_column[53:60], fc_8)
rmse_12 <- rmse(numeric_column[49:60], fc_12)

rmse_4; rmse_8; rmse_12

fc_df <- data.frame(horizon = c(rep(4, length(fc_4)), rep(8, length(fc_8)), rep(12, length(fc_12))),forecast = c(fc_4, fc_8, fc_12))

write_xlsx(fc_df,"fcVCEM4.xlsx")


#############VECM5
vecm5 <- VECM(vecdata5,lag=1, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:80],BP[1:80]), lag.max=8, type="const")
vecm502 <- VECM(data.frame(NHCCI[1:80],BP[1:80]),lag=6, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:76],BP[1:76]), lag.max=8, type="const")
vecm503 <- VECM(data.frame(NHCCI[1:76],BP[1:76]),lag=6, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm5, n.ahead=4)
forecast_8 <- predict(vecm502, n.ahead=8)
forecast_12 <- predict(vecm503, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

rmse_4  <- rmse(numeric_column[81:84], fc_4)
rmse_8  <- rmse(numeric_column[77:84], fc_8)
rmse_12 <- rmse(numeric_column[73:84], fc_12)

rmse_4; rmse_8; rmse_12

#############VECM6
vecm6 <- VECM(vecdata6,lag=2, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:80],HS[1:80]), lag.max=8, type="const")
vecm602 <- VECM(data.frame(NHCCI[1:80],HS[1:80]),lag=2, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:76],HS[1:76]), lag.max=8, type="const")
vecm603 <- VECM(data.frame(NHCCI[1:76],HS[1:76]),lag=1, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm6, n.ahead=4)
forecast_8 <- predict(vecm602, n.ahead=8)
forecast_12 <- predict(vecm603, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

rmse_4  <- rmse(numeric_column[81:84], fc_4)
rmse_8  <- rmse(numeric_column[77:84], fc_8)
rmse_12 <- rmse(numeric_column[73:84], fc_12)

rmse_4; rmse_8; rmse_12

#############VECM7
vecm7 <- VECM(vecdata7,lag=2, r = 1, include = "const",estim = "ML")
vecm702 <- VECM(data.frame(NHCCI[1:76],M2[1:76]),lag=5, r = 1, include = "const",estim = "ML")
vecm703 <- VECM(data.frame(NHCCI[1:72],M2[1:72]),lag=5, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm7, n.ahead=4)
forecast_8 <- predict(vecm702, n.ahead=8)
forecast_12 <- predict(vecm703, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

rmse_4  <- rmse(numeric_column[81:84], fc_4)
rmse_8  <- rmse(numeric_column[77:84], fc_8)
rmse_12 <- rmse(numeric_column[73:84], fc_12)

rmse_4; rmse_8; rmse_12

#############VECM8
VARselect(vecdata8, lag.max=8, type="const")
vecm8 <- VECM(vecdata8,lag=2, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:80],SP[1:80]), lag.max=8, type="const")
vecm802 <- VECM(data.frame(NHCCI[1:76],SP[1:80]),lag=2, r = 1, include = "const",estim = "ML")
VARselect(data.frame(NHCCI[1:76],SP[1:76]), lag.max=8, type="const")
vecm803 <- VECM(data.frame(NHCCI[1:76],SP[1:76]),lag=1, r = 1, include = "const",estim = "ML")
# Forecast horizons
forecast_4 <- predict(vecm8, n.ahead=4)
forecast_8 <- predict(vecm802, n.ahead=8)
forecast_12 <- predict(vecm803, n.ahead=12)

# Extract forecasted NHCCI values (assuming column 1 is NHCCI)
fc_4 <- forecast_4[,1]
fc_8 <- forecast_8[,1]
fc_12 <- forecast_12[,1]

# Extract the numeric values from list
#numeric_column <- sapply(MasterData[[2]], as.numeric)

rmse_4  <- rmse(numeric_column[81:84], fc_4)
rmse_8  <- rmse(numeric_column[77:84], fc_8)
rmse_12 <- rmse(numeric_column[73:84], fc_12)

rmse_4; rmse_8; rmse_12

fc_df <- data.frame(horizon = c(rep(4, length(fc_4)), rep(8, length(fc_8)), rep(12, length(fc_12))),forecast = c(fc_4, fc_8, fc_12))

write_xlsx(fc_df,"fcVCEM8.xlsx")

