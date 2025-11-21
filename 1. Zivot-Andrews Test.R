#Zivo-Andrews
# Example: create a simulated random walk with a break
set.seed(123)

# Run Zivot-Andrews test
za_test1 <- ur.za(NHCCI, model = "both", lag = 4)
za_test2 <- ur.za(PPI_asphalt, model = "both", lag = 4)
za_test3 <- ur.za(PPI_concrete, model = "both", lag = 4)
za_test4 <- ur.za(PPI_fab, model = "both", lag = 4)
za_test5 <- ur.za(PPI_RMC, model = "both", lag = 4)
za_test6 <- ur.za(PPI_PR, model = "both", lag = 4)
za_test7 <- ur.za(PPI_FSMB, model = "both", lag = 4)
za_test8 <- ur.za(PPI_com, model = "both", lag = 4)
za_test9 <- ur.za(PPI_CPD, model = "both", lag = 4)
za_test10 <- ur.za(PPI_mat, model = "both", lag = 4)
za_test11 <- ur.za(PPI_equip, model = "both", lag = 4)
za_test12 <- ur.za(ECI, model = "both", lag = 4)
za_test13 <- ur.za(CLP, model = "both", lag = 4)
za_test14 <- ur.za(TLHWYCONS, model = "both", lag = 4)
za_test15 <- ur.za(JO, model = "both", lag = 4)
za_test16 <- ur.za(CBI, model = "both", lag = 4)
za_test17 <- ur.za(BP, model = "both", lag = 4)
za_test18 <- ur.za(HS, model = "both", lag = 4)
za_test19 <- ur.za(Infexp, model = "both", lag = 4)
za_test20 <- ur.za(CPI, model = "both", lag = 4)
za_test21 <- ur.za(GDP, model = "both", lag = 4)
za_test22 <- ur.za(FFR, model = "both", lag = 4)
za_test23 <- ur.za(UR, model = "both", lag = 4)
za_test24 <- ur.za(CER, model = "both", lag = 4)
za_test25 <- ur.za(AWH, model = "both", lag = 4)
za_test26 <- ur.za(M2, model = "both", lag = 4)
za_test27 <- ur.za(AHE, model = "both", lag = 4)
za_test28 <- ur.za(SP, model = "both", lag = 4)
za_test29 <- ur.za(COP, model = "both", lag = 4)
za_test30 <- ur.za(RPS, model = "both", lag = 4)
za_test31 <- ur.za(PCE, model = "both", lag = 4)
za_test32 <- ur.za(NHCCI2, model = "both", lag = 4)


# Run Zivot-Andrews test
za_test1 <- ur.za(NHCCI, model = "both")
za_test2 <- ur.za(PPI_asphalt, model = "both")
za_test3 <- ur.za(PPI_concrete, model = "both")
za_test4 <- ur.za(PPI_fab, model = "both")
za_test5 <- ur.za(PPI_RMC, model = "both")
za_test6 <- ur.za(PPI_PR, model = "both")
za_test7 <- ur.za(PPI_FSMB, model = "both")
za_test8 <- ur.za(PPI_com, model = "both")
za_test9 <- ur.za(PPI_CPD, model = "both")
za_test10 <- ur.za(PPI_mat, model = "both")
za_test11 <- ur.za(PPI_equip, model = "both")
za_test12 <- ur.za(ECI, model = "both")
za_test13 <- ur.za(CLP, model = "both")
za_test14 <- ur.za(TLHWYCONS, model = "both")
za_test15 <- ur.za(JO, model = "both")
za_test16 <- ur.za(CBI, model = "both")
za_test17 <- ur.za(BP, model = "both")
za_test18 <- ur.za(HS, model = "both")
za_test19 <- ur.za(Infexp, model = "both")
za_test20 <- ur.za(CPI, model = "both")
za_test21 <- ur.za(GDP, model = "both")
za_test22 <- ur.za(FFR, model = "both")
za_test23 <- ur.za(UR, model = "both")
za_test24 <- ur.za(CER, model = "both")
za_test25 <- ur.za(AWH, model = "both")
za_test26 <- ur.za(M2, model = "both")
za_test27 <- ur.za(AHE, model = "both")
za_test28 <- ur.za(SP, model = "both")
za_test29 <- ur.za(COP, model = "both")
za_test30 <- ur.za(RPS, model = "both")
za_test31 <- ur.za(PCE, model = "both")

summary(ur.za(diff(NHCCI), model = "both"))
summary(ur.za(diff(PPI_asphalt), model = "both"))
summary(ur.za(diff(PPI_concrete), model = "both"))
summary(ur.za(diff(PPI_RMC), model = "both"))
summary(ur.za(diff(PPI_PR), model = "both"))
summary(ur.za(diff(PPI_FSMB), model = "both"))
summary(ur.za(diff(PPI_com), model = "both"))
summary(ur.za(diff(PPI_CPD), model = "both"))
summary(ur.za(diff(PPI_equip), model = "both"))
summary(ur.za(diff(ECI), model = "both"))

summary(ur.za(diff(TLHWYCONS), model = "both"))
summary(ur.za(diff(JO), model = "both"))
summary(ur.za(diff(CBI), model = "both"))
summary(ur.za(diff(BP), model = "both"))
summary(ur.za(diff(HS), model = "both"))


summary(ur.za(diff(CPI), model = "both"))
summary(ur.za(diff(GDP), model = "both"))
summary(ur.za(diff(FFR), model = "both"))
summary(ur.za(diff(UR), model = "both"))
summary(ur.za(diff(AWH), model = "both"))
summary(ur.za(diff(M2), model = "both"))
summary(ur.za(diff(AHE), model = "both"))
summary(ur.za(diff(SP), model = "both"))
summary(ur.za(diff(COP), model = "both"))
summary(ur.za(diff(RPS), model = "both"))
summary(ur.za(diff(PCE), model = "both"))

summary(ur.za(CER, model = "both"))
summary(ur.za(Infexp, model = "both"))
summary(ur.za(PPI_concrete, model = "both"))
summary(ur.za(diff(PPI_concrete), model = "both"))
summary(ur.za(PPI_fab, model = "both"))
summary(ur.za(diff(PPI_fab), model = "both"))
summary(ur.za(PPI_mat, model = "both"))
summary(ur.za(CLP, model = "both"))
summary(ur.za(diff(CLP), model = "both"))
# Show results
summary(za_test1)
zadata<-data.frame(za_test1@teststat,za_test1@bpoint,
                   za_test2@teststat,za_test2@bpoint,
                   za_test3@teststat,za_test3@bpoint,
                   za_test4@teststat,za_test4@bpoint,
                   za_test5@teststat,za_test5@bpoint,
                   za_test6@teststat,za_test6@bpoint,
                   za_test7@teststat,za_test7@bpoint,
                   za_test8@teststat,za_test8@bpoint,
                   za_test8@teststat,za_test9@bpoint,
                   za_test10@teststat,za_test10@bpoint,
                   za_test11@teststat,za_test11@bpoint,
                   za_test12@teststat,za_test12@bpoint,
                   za_test13@teststat,za_test13@bpoint,
                   za_test14@teststat,za_test14@bpoint,
                   za_test15@teststat,za_test15@bpoint,
                   za_test16@teststat,za_test16@bpoint,
                   za_test17@teststat,za_test17@bpoint,
                   za_test18@teststat,za_test18@bpoint,
                   za_test19@teststat,za_test19@bpoint,
                   za_test20@teststat,za_test20@bpoint,
                   za_test21@teststat,za_test21@bpoint,
                   za_test22@teststat,za_test22@bpoint,
                   za_test23@teststat,za_test23@bpoint,
                   za_test24@teststat,za_test24@bpoint,
                   za_test25@teststat,za_test25@bpoint,
                   za_test26@teststat,za_test26@bpoint,
                   za_test27@teststat,za_test27@bpoint,
                   za_test28@teststat,za_test28@bpoint,
                   za_test29@teststat,za_test29@bpoint,
                   za_test30@teststat,za_test30@bpoint,
                   za_test31@teststat,za_test31@bpoint)
write_xlsx(zadata,path="zaresults2.xlsx")

#Granger causality tests
#install.packages("lmtest")
install.packages("vars")
library(vars)

# Assuming 'my_data' is your time series data
# lag.max specifies the maximum number of lags to consider
# type specifies the deterministic terms to include (e.g., "const", "trend", "both", "none")
timeseries<-data.frame(NHCCI,PPI_asphalt)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT1<-grangertest(diff(NHCCI)~diff(PPI_asphalt), order=optimal_lag_aic)
GT2<-grangertest(diff(PPI_asphalt)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_concrete)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT3<-grangertest(diff(NHCCI)~diff(PPI_concrete), order=optimal_lag_aic)
GT4<-grangertest(diff(PPI_concrete)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_concrete)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT3<-grangertest(diff(NHCCI)~diff(PPI_concrete), order=optimal_lag_aic)
GT4<-grangertest(diff(PPI_concrete)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_concrete)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT3<-grangertest(diff(NHCCI)~diff(PPI_concrete), order=optimal_lag_aic)
GT4<-grangertest(diff(PPI_concrete)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_concrete)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT3<-grangertest(diff(NHCCI)~diff(PPI_concrete), order=optimal_lag_aic)
GT4<-grangertest(diff(PPI_concrete)~diff(NHCCI), order=optimal_lag_aic)

