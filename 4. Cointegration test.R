install.packages("ARDL")
library(ARDL)
install.packages("dLagM")
library(dLagM)
install.packages("tseries")  # for unit root tests
library(tseries)

# Example time series data
install.packages("writexl")
library(writexl)
data<-data.frame(bounds_f_test(auto_model1$best_model, case = 3)$statistic,bounds_f_test(auto_model1$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model2$best_model, case = 3)$statistic,bounds_f_test(auto_model2$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model3$best_model, case = 3)$statistic,bounds_f_test(auto_model3$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model4$best_model, case = 3)$statistic,bounds_f_test(auto_model4$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model5$best_model, case = 3)$statistic,bounds_f_test(auto_model5$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model6$best_model, case = 3)$statistic,bounds_f_test(auto_model6$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model7$best_model, case = 3)$statistic,bounds_f_test(auto_model7$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model8$best_model, case = 3)$statistic,bounds_f_test(auto_model8$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model9$best_model, case = 3)$statistic,bounds_f_test(auto_model9$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model10$best_model, case = 3)$statistic,bounds_f_test(auto_model10$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model11$best_model, case = 3)$statistic,bounds_f_test(auto_model11$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model12$best_model, case = 3)$statistic,bounds_f_test(auto_model12$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model13$best_model, case = 3)$statistic,bounds_f_test(auto_model13$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model14$best_model, case = 3)$statistic,bounds_f_test(auto_model14$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model15$best_model, case = 3)$statistic,bounds_f_test(auto_model15$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model16$best_model, case = 3)$statistic,bounds_f_test(auto_model16$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model17$best_model, case = 3)$statistic,bounds_f_test(auto_model17$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model18$best_model, case = 3)$statistic,bounds_f_test(auto_model18$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model19$best_model, case = 3)$statistic,bounds_f_test(auto_model19$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model20$best_model, case = 3)$statistic,bounds_f_test(auto_model20$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model21$best_model, case = 3)$statistic,bounds_f_test(auto_model21$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model22$best_model, case = 3)$statistic,bounds_f_test(auto_model22$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model23$best_model, case = 3)$statistic,bounds_f_test(auto_model23$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model24$best_model, case = 3)$statistic,bounds_f_test(auto_model24$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model25$best_model, case = 3)$statistic,bounds_f_test(auto_model25$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model26$best_model, case = 3)$statistic,bounds_f_test(auto_model26$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model27$best_model, case = 3)$statistic,bounds_f_test(auto_model27$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model28$best_model, case = 3)$statistic,bounds_f_test(auto_model28$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model29$best_model, case = 3)$statistic,bounds_f_test(auto_model29$best_model, case = 3)$p.value,
                 bounds_f_test(auto_model30$best_model, case = 3)$statistic,bounds_f_test(auto_model30$best_model, case = 3)$p.value)
write_xlsx(data,path="ARDL.xlsx")
 
# Make sure your data is in ts or zoo format with proper frequency
data1 <- data.frame(NHCCI,PPI_asphalt)
data2 <- data.frame(NHCCI,PPI_concrete)
data3 <- data.frame(NHCCI,PPI_fab)
data4 <- data.frame(NHCCI,PPI_RMC)
data5 <- data.frame(NHCCI,PPI_PR)
data6 <- data.frame(NHCCI,PPI_FSMB)
data7 <- data.frame(NHCCI,PPI_com)
data8 <- data.frame(NHCCI,PPI_CPD)
data9 <- data.frame(NHCCI,PPI_mat)
data10 <- data.frame(NHCCI,PPI_equip)
data11 <- data.frame(NHCCI,ECI)
data12 <- data.frame(NHCCI,CLP)
data13 <- data.frame(NHCCI,TLHWYCONS)
data14 <- data.frame(NHCCI,JO)
data15 <- data.frame(NHCCI2,CBI)
data16 <- data.frame(NHCCI,BP)
data17 <- data.frame(NHCCI,HS)
data18 <- data.frame(NHCCI,Infexp)
data19 <- data.frame(NHCCI,CPI)
data20 <- data.frame(NHCCI,GDP)
data21 <- data.frame(NHCCI,FFR)
data22 <- data.frame(NHCCI,UR)
data23 <- data.frame(NHCCI,CER)
data24 <- data.frame(NHCCI,AWH)
data25 <- data.frame(NHCCI,M2)
data26 <- data.frame(NHCCI,AHE)
data27 <- data.frame(NHCCI,MasterData$`S&P`)
data28 <- data.frame(NHCCI,COP)
data29 <- data.frame(NHCCI,RPS)
data30 <- data.frame(NHCCI,PCE)

# ARDL with NHCCI as dependent variable, p=2 lags of NHCCI, q=2 for PPI, q=1 for InflationExpectation
auto_model1 <- ARDL::auto_ardl(NHCCI ~ PPI_asphalt, data = data1, max_order = c(4,4))
summary(auto_model1$best_model)
bounds_f_test(auto_model1$best_model, case = 3)
bounds_t_test(auto_model1$best_model, case = 3)
uecm_model1 <- uecm(auto_model1$best_model)
summary(uecm_model1)


##plot
library(zoo)
n <- nrow(MasterData)  # should be 84
time_index <- as.yearqtr(seq(from = 2003, by = 0.25, length.out = n))
df_ts <- zoo(data.frame(NHCCI,PPI_asphalt), order.by = time_index)
# Estimate ARDL model
auto_model1 <- auto_ardl(NHCCI ~ PPI_asphalt, data = df_ts, max_order = 4)

# Bounds test
bounds_f_test(auto_model1$best_model, case = 3)

# Cointegrating equation
coint_eq_res <- coint_eq(auto_model1$best_model, case = 3)

# Long-run plot
plot_lr(auto_model1$best_model, coint_eq = coint_eq_res,show.legend=TRUE, facets=TRUE,show_fitted=TRUE,xlab="Time(Quarter)")

##plots
library(ggplot2)
library(scales)
plot_lr(auto_model1$best_model, coint_eq = coint_eq_res,
                   show.legend = TRUE, facets = TRUE, show.fitted = TRUE)

                       
coint_eq1<-coint_eq(auto_model1$best_model, case=3)
plot_lr(auto_model1$best_model, coint_eq = coint_eq)

# ARDL with NHCCI as dependent variable, p=2 lags of NHCCI, q=2 for PPI, q=1 for InflationExpectation
auto_model2 <- ARDL::auto_ardl(NHCCI ~ PPI_concrete, data = data2, max_order = c(4,4))
uecm_model2 <- uecm(auto_model2$best_model)

auto_model3 <- ARDL::auto_ardl(NHCCI ~ PPI_fab, data = data3, max_order = c(4,4))
uecm_model3 <- uecm(auto_model3$best_model)

auto_model4 <- ARDL::auto_ardl(NHCCI ~ PPI_RMC, data = data4, max_order = c(4,4))
uecm_model4 <- uecm(auto_model4$best_model)

auto_model5 <- ARDL::auto_ardl(NHCCI ~ PPI_PR, data = data5, max_order = c(4,4))
uecm_model5 <- uecm(auto_model5$best_model)

auto_model6 <- ARDL::auto_ardl(NHCCI ~ PPI_FSMB, data = data6, max_order = c(4,4))
uecm_model6 <- uecm(auto_model6$best_model)

auto_model7 <- ARDL::auto_ardl(NHCCI ~ PPI_com, data = data7, max_order = c(4,4))
uecm_model7 <- uecm(auto_model7$best_model)

auto_model8 <- ARDL::auto_ardl(NHCCI ~ PPI_CPD, data = data8, max_order = c(4,4))
uecm_model8 <- uecm(auto_model8$best_model)

auto_model9 <- ARDL::auto_ardl(NHCCI ~ PPI_mat, data = data9, max_order = c(4,4))
uecm_model9 <- uecm(auto_model9$best_model)

auto_model10 <- ARDL::auto_ardl(NHCCI ~ PPI_equip, data = data10, max_order = c(4,4))
uecm_model10 <- uecm(auto_model10$best_model)

auto_model11 <- ARDL::auto_ardl(NHCCI ~ ECI, data = data11, max_order = c(4,4))
uecm_model11 <- uecm(auto_model11$best_model)

auto_model12 <- ARDL::auto_ardl(NHCCI ~ CLP, data = data12, max_order = c(4,4))
uecm_model12 <- uecm(auto_model12$best_model)

auto_model13 <- ARDL::auto_ardl(NHCCI ~ TLHWYCONS, data = MasterData, max_order = c(4,4))
uecm_model13 <- uecm(auto_model13$best_model)

auto_model14 <- ARDL::auto_ardl(NHCCI ~ JO, data = data14, max_order = c(4,4))
uecm_model14 <- uecm(auto_model14$best_model)

auto_model15 <- ARDL::auto_ardl(NHCCI2 ~ CBI, data = data15, max_order = c(4,4))
uecm_model15 <- uecm(auto_model15$best_model)

auto_model16 <- ARDL::auto_ardl(NHCCI ~ BP, data = data16, max_order = c(4,4))
uecm_model16 <- uecm(auto_model16$best_model)

auto_model17 <- ARDL::auto_ardl(NHCCI ~ HS, data = data17, max_order = c(4,4))
uecm_model17 <- uecm(auto_model17$best_model)

auto_model18 <- ARDL::auto_ardl(NHCCI ~ Infexp, data = data18, max_order = c(4,4))
uecm_model18 <- uecm(auto_model18$best_model)

auto_model19 <- ARDL::auto_ardl(NHCCI ~ CPI, data = data19, max_order = c(4,4))
uecm_model19 <- uecm(auto_model19$best_model)

auto_model20 <- ARDL::auto_ardl(NHCCI ~ GDP, data = data20, max_order = c(4,4))
uecm_model20 <- uecm(auto_model20$best_model)

auto_model21 <- ARDL::auto_ardl(NHCCI ~ FFR, data = data21, max_order = c(4,4))
uecm_model21 <- uecm(auto_model21$best_model)

auto_model22 <- ARDL::auto_ardl(NHCCI ~ UR, data = data22, max_order = c(4,4))
uecm_model22 <- uecm(auto_model22$best_model)

auto_model23 <- ARDL::auto_ardl(NHCCI ~ CER, data = data23, max_order = c(4,4))
uecm_model23 <- uecm(auto_model23$best_model)

auto_model24 <- ARDL::auto_ardl(NHCCI ~ AWH, data = data24, max_order = c(4,4))
uecm_model24 <- uecm(auto_model24$best_model)

auto_model25 <- ARDL::auto_ardl(NHCCI ~ M2, data = data25, max_order = c(4,4))
uecm_model25 <- uecm(auto_model25$best_model)

auto_model26 <- ARDL::auto_ardl(NHCCI ~ AHE, data = data26, max_order = c(4,4))
uecm_model26 <- uecm(auto_model26$best_model)

auto_model27 <- ARDL::auto_ardl(NHCCI ~ MasterData$`S&P`, data = MasterData, max_order = c(4,4))
uecm_model27 <- uecm(auto_model27$best_model)

auto_model28 <- ARDL::auto_ardl(NHCCI ~ COP, data = data28, max_order = c(4,4))
uecm_model28 <- uecm(auto_model28$best_model)

auto_model29 <- ARDL::auto_ardl(NHCCI ~ RPS, data = data29, max_order = c(4,4))
uecm_model29 <- uecm(auto_model29$best_model)

auto_model30 <- ARDL::auto_ardl(NHCCI ~ PCE, data = data30, max_order = c(4,4))
uecm_model30 <- uecm(auto_model30$best_model)



# Example time series data
# Make sure your data is in ts or zoo format with proper frequency
data <- data.frame(NHCCI,PPI_asphalt,PPI_concrete)

# ARDL with NHCCI as dependent variable, p=2 lags of NHCCI, q=2 for PPI, q=1 for InflationExpectation
auto_model <- ARDL::auto_ardl(NHCCI ~ PPI_asphalt, data = data, max_order = c(4,4))
summary(auto_model$best_model)
bounds_f_test(auto_model$best_model, case = 3)
bounds_t_test(auto_model$best_model, case = 3)
uecm_model <- uecm(auto_model)
summary(uecm_model)

# Example time series data
# Make sure your data is in ts or zoo format with proper frequency
data <- data.frame(NHCCI,PPI_asphalt,PPI_concrete)

# ARDL with NHCCI as dependent variable, p=2 lags of NHCCI, q=2 for PPI, q=1 for InflationExpectation
auto_model <- ARDL::auto_ardl(NHCCI ~ PPI_asphalt, data = data, max_order = c(4,4))
summary(auto_model$best_model)
bounds_f_test(auto_model$best_model, case = 3)
bounds_t_test(auto_model$best_model, case = 3)
uecm_model <- uecm(auto_model)
summary(uecm_model)


# ARDL with NHCCI as dependent variable, p=2 lags of NHCCI, q=2 for PPI, q=1 for InflationExpectation
auto_model <- ARDL::auto_ardl(NHCCI ~ PPI_asphalt+PPI_concrete, data = data, max_order = c(4,4,4))
summary(auto_model$best_model)
bounds_f_test(auto_model$best_model, case = 3)
bounds_t_test(auto_model$best_model, case = 3)
ecm_model <- uecm(auto_model$best_model)
summary(ecm_model)


best <- auto_model$best_model

# If cointegration confirmed:
longrun <- coint_eq(best)   # long-run equilibrium relationship
summary(longrun)
ecm_model <- recm(best)      # restricted ECM (for short-run + adjustment)
summary(ecm_model)

# Forecast using the ARDL in levels
forecast_values <- predict(ecm_model, newdata = MasterData[85:88], n.ahead = 4)

# ARDL with NHCCI as dependent variable, p=2 lags of NHCCI, q=2 for PPI, q=1 for InflationExpectation
auto_model <- ARDL::auto_ardl(NHCCI ~ TLHWYCONS, data = MasterData, max_order = c(4,4))
summary(auto_model$best_model)
boundst<-bounds_f_test(auto_model$best_model, case = 3, alpha=0.05)
bounds_t_test(auto_model$best_model, case = 3)
uecm_model <- uecm(auto_model$best_model)
summary(uecm_model)

auto_model <- ARDL::auto_ardl(NHCCI ~ PCE, data = MasterData, max_order = c(4,4))
summary(auto_model$best_model)
bounds_f_test(auto_model$best_model, case = 3,alpha = 0.05)
bounds_t_test(auto_model$best_model, case = 3)
uecm_model <- uecm(auto_model$best_model)
summary(uecm_model)

# View the entire critical values table
print(result$tab)

# Extract critical bounds for I(0) and I(1)
I0_lower_bound <- result$tab[["Lower-bound I(0)"]]
I1_upper_bound <- result$tab[["Upper-bound I(1)"]]

cat("Lower bound I(0):", I0_lower_bound, "\n")
cat("Upper bound I(1):", I1_upper_bound, "\n")

auto_model <- auto_ardl(NHCCI ~ SP, data=data27, max_order = c(4,4))
summary(auto_model$best_model)
bounds_f_test(auto_model$best_model, case = 3,alpha = 0.05)

bounds_f_test(auto_model30$best_model, case = 3,alpha = 0.05)