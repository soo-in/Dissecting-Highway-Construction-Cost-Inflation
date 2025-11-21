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

timeseries<-data.frame(NHCCI,PPI_fab)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT5<-grangertest(diff(NHCCI)~diff(PPI_fab), order=optimal_lag_aic)
GT6<-grangertest(diff(PPI_fab)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_RMC)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT7<-grangertest(diff(NHCCI)~diff(PPI_RMC), order=optimal_lag_aic)
GT8<-grangertest(diff(PPI_RMC)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_PR)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT9<-grangertest(diff(NHCCI)~diff(PPI_PR), order=optimal_lag_aic)
GT10<-grangertest(diff(PPI_PR)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_FSMB)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT11<-grangertest(diff(NHCCI)~diff(PPI_FSMB), order=optimal_lag_aic)
GT12<-grangertest(diff(PPI_FSMB)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_com)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT13<-grangertest(diff(NHCCI)~diff(PPI_com), order=optimal_lag_aic)
GT14<-grangertest(diff(PPI_com)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_CPD)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT15<-grangertest(diff(NHCCI)~diff(PPI_CPD), order=optimal_lag_aic)
GT16<-grangertest(diff(PPI_CPD)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_mat)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT17<-grangertest(diff(NHCCI)~diff(PPI_mat), order=optimal_lag_aic)
GT18<-grangertest(diff(PPI_mat)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PPI_equip)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT19<-grangertest(diff(NHCCI)~diff(PPI_equip), order=optimal_lag_aic)
GT20<-grangertest(diff(PPI_equip)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,ECI)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT21<-grangertest(diff(NHCCI)~diff(ECI), order=optimal_lag_aic)
GT22<-grangertest(diff(ECI)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,CLP)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT23<-grangertest(diff(NHCCI)~diff(CLP), order=optimal_lag_aic)
GT24<-grangertest(diff(CLP)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,TLHWYCONS)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT25<-grangertest(diff(NHCCI)~diff(TLHWYCONS), order=optimal_lag_aic)
GT26<-grangertest(diff(TLHWYCONS)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,JO)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT27<-grangertest(diff(NHCCI)~diff(JO), order=optimal_lag_aic)
GT28<-grangertest(diff(JO)~diff(NHCCI), order=optimal_lag_aic)

NHCCI2<-ts(MasterData$NHCCI[26:84], start=c(2009,1), end=c(2023,4), frequency=4)

timeseries<-data.frame(NHCCI2,CBI)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT29<-grangertest(diff(NHCCI2)~diff(CBI), order=2)
GT30<-grangertest(diff(CBI)~diff(NHCCI2), order=2)

timeseries<-data.frame(NHCCI,BP)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT31<-grangertest(diff(NHCCI)~diff(BP), order=optimal_lag_aic)
GT32<-grangertest(diff(BP)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,HS)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT33<-grangertest(diff(NHCCI)~diff(HS), order=optimal_lag_aic)
GT34<-grangertest(diff(HS)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,Infexp)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT35<-grangertest(diff(NHCCI)~diff(Infexp), order=optimal_lag_aic)
GT36<-grangertest(diff(Infexp)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,CPI)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT37<-grangertest(diff(NHCCI)~diff(CPI), order=optimal_lag_aic)
GT38<-grangertest(diff(CPI)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,GDP)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT39<-grangertest(diff(NHCCI)~diff(GDP), order=optimal_lag_aic)
GT40<-grangertest(diff(GDP)~diff(NHCCI), order=optimal_lag_aic)


timeseries<-data.frame(NHCCI,FFR)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT41<-grangertest(diff(NHCCI)~diff(FFR), order=optimal_lag_aic)
GT42<-grangertest(diff(FFR)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,UR)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT43<-grangertest(diff(NHCCI)~diff(UR), order=optimal_lag_aic)
GT44<-grangertest(diff(UR)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,CER)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT45<-grangertest(diff(NHCCI)~diff(CER), order=optimal_lag_aic)
GT46<-grangertest(diff(CER)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,AWH)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT47<-grangertest(diff(NHCCI)~diff(AWH), order=optimal_lag_aic)
GT48<-grangertest(diff(AWH)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,M2)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT49<-grangertest(diff(NHCCI)~diff(M2), order=optimal_lag_aic)
GT50<-grangertest(diff(M2)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,AHE)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT51<-grangertest(diff(NHCCI)~diff(AHE), order=optimal_lag_aic)
GT52<-grangertest(diff(AHE)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,SP)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT53<-grangertest(diff(NHCCI)~diff(SP), order=optimal_lag_aic)
GT54<-grangertest(diff(SP)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,COP)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT55<-grangertest(diff(NHCCI)~diff(COP), order=optimal_lag_aic)
GT56<-grangertest(diff(COP)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,RPS)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT57<-grangertest(diff(NHCCI)~diff(RPS), order=optimal_lag_aic)
GT58<-grangertest(diff(RPS)~diff(NHCCI), order=optimal_lag_aic)

timeseries<-data.frame(NHCCI,PCE)
lag_selection_results <- VARselect(timeseries, lag.max = 8, type = "const")
optimal_lag_aic <- lag_selection_results$selection["AIC(n)"]
GT59<-grangertest(diff(NHCCI)~diff(PCE), order=optimal_lag_aic)
GT60<-grangertest(diff(PCE)~diff(NHCCI), order=optimal_lag_aic)
