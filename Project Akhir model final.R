df_gopay <- read.csv("C:/Users/Diona/Downloads/df_model.csv")

library(car)
library(olsrr)
library(leaps)
library(lmtest)

#uji multikoliniearitas
Y <- df_gopay$Y_Kepuasan
X1 <- df_gopay$X1_Kemudahan_Penggunaan
X2 <- df_gopay$X2_Keamanan_Transaksi
X3 <- df_gopay$X3_Kemanfaatan
X4 <- df_gopay$X4_Kualitas_Layanan
X5 <- df_gopay$X5_Kecepatan_Aplikasi
X6 <- relevel(factor(df_gopay$Jenis.Kelamin), ref = "Laki-laki") 
X7 <- relevel(factor(df_gopay$Usia), ref = "30 tahun - 45 tahun")

#model <- lm(Y ~ X1 + X2 + X3 + X4 + X5 + X6 + X7 + I(X1^2) + I(X2^2) +I(X3^2) + I(X4^2) + I(X5^2) + X1*X5 + X2*X7)
#vif(model)
#model main effect
model_ME <- lm(Y ~ X1 + X2 + X3 + X4 + X5 + X6 + X7)
vif(model_ME)

#Uji Stepwise Main Effect
model_ME.step <- step(model_ME, direction = "both", trace = TRUE)
summary(model_ME.step)

#Uji Best Subset
model_ME_BS <- regsubsets(Y ~ X1 + X2 + X3 + X4 + X5 + X6 + X7, data = df_gopay)
fit_summary <- summary(model_ME_BS) 
fit_summary

fit_summary$cp
fit_summary$bic
fit_summary$adjr2

data.frame(fit_summary$outmat, cp = fit_summary$cp, bic = fit_summary$bic, adjr2 = fit_summary$adjr2)

#Uji Bersarang
new_model1 <- lm(Y ~ X2 + X3 + X4 + X5)
new_model2 <- lm(Y ~ X1 + X2 + X3 + X4 + X5)
anova(new_model1, new_model2)
#Terima H0, artinya kita menerima new_model1 lebih baik. Dari permodelan main effect diperoleh model yang paling sederhana adalah new_model1 

#bangun model kompleks

model_kompleks <- lm(Y ~ X1 + X2 + X3 + X4 + X5 + X6 + X7 + X1*X5 + X2*X7 + I(X2^2) +I(X3^2) + I(X5^2)  )
summary(model_kompleks)

#uji stepwise
model_kompleks.step <- step(model_kompleks, direction = "both", trace = TRUE)
summary(model_kompleks.step)
#diperoleh model_stepwise = Y ~ X1 + X3 + X4 + X5 + I(X2^2) + I(X5^2) + X1*X5
model_stepwise = lm(Y ~ X1 + X3 + X4 + X5 + I(X2^2) + I(X5^2) + X1*X5)

#uji_best subset
model_kompleks_BS <- regsubsets(Y ~ X1 + X2 + X3 + X4 + X5 + X6 + X7 + X1*X5 + X2*X7 + I(X2^2) +I(X3^2) + I(X5^2), data = df_gopay)
fit_summary2 <- summary(model_kompleks_BS) 
fit_summary2

fit_summary2$cp
fit_summary2$bic
fit_summary2$adjr2
data.frame(fit_summary2$outmat, cp = fit_summary2$cp, bic = fit_summary2$bic, adjr2 = fit_summary2$adjr2)

#Uji Bersarang
new_model_komp1 <- lm(Y ~ X1 + X2 + X3 + X4 + I(X2^2) + I(X3^2) + I(X5^2) + X1*X5) #berdasarkan cp 
new_model_komp2 <- lm(Y ~ X2 + X3 + X4 + X5 + I(X2^2) + I(X3^2) + I(X5^2)) #berdasarkan bic #Ambil ini
new_model_komp3 <- lm(Y ~ X1 + X2 + X3 + X4 + X5 + I(X2^2) + I(X5^2) + X1*X5) #berdasarkan adjr2
anova(new_model_komp1, new_model_komp2) #uji nested hanya dilakukan pada model_komp 1 & 2
#h0 diterima artinya reduced model (model 2) lebih baik
anova(new_model_komp1, new_model_komp3) 

summary(new_model_komp1)
AIC(new_model_komp1)
AIC(new_model_komp2)
AIC(new_model_komp3)
#Jadi diperoleh 2 model yaitu : 
#new_model_komp2 <- lm(Y ~ X2 + X3 + X4 + X5 + I(X2^2) + I(X3^2) + I(X5^2)) 
#new_model1 <- lm(Y ~ X2 + X3 + X4 + X5)

#Uji Bersarang 2 model yg diperoleh 
anova(new_model1, new_model_komp2)

#diagnosis model
#Uji normalitas residual
resid_model1 <- residuals(new_model1)
resid_baku_model1 <- rstandard(new_model1)
resid_model2 <- residuals(new_model_komp2)
resid_baku_model2 <- rstandard(new_model_komp2)
resid_model3 <- residuals(model_stepwise)
resid_baku_model3 <- rstandard(model_stepwise)

#Histogram residual
hist(resid_baku_model1, xlab = "residual1", main = "")
hist(resid_baku_model2, xlab = "residual2", main = "")
hist(resid_baku_model3, xlab = "residual3", main = "")


#QQ plot
ols_plot_resid_qq(new_model1)
ols_plot_resid_qq(new_model_komp2)
ols_plot_resid_qq(model_stepwise)

#Uji Shapiro
shapiro.test(resid_baku_model1) 
shapiro.test(resid_baku_model2)
shapiro.test(resid_baku_model3)
#karena pada resid_baku_model1 diperoleh p-value = 0.05742 dan resid_baku_model2 diperoleh p-value = 0.08436, masing-masing lebih dari > 0.05, maka H0 diterima yang artinya residual mengikuti berdistribusi normal 

ks.test(resid_baku_model1, "pnorm", mean = 0, sd = 1)
ks.test(resid_baku_model2, "pnorm", mean = 0, sd = 1)
ks.test(resid_baku_model3, "pnorm", mean = 0, sd = 1)

ols_test_normality(new_model1)
ols_test_normality(new_model_komp2)
ols_test_normality(model_stepwise)

#Homoskedatisitas
ols_plot_resid_fit(new_model1)
ols_plot_resid_fit(new_model_komp2)
ols_plot_resid_fit(model_stepwise)
plot(fitted(new_model1), rstandard(new_model1))
plot(fitted(model_stepwise), rstandard(model_stepwise))

bptest(new_model1)
bptest(new_model_komp2)
bptest(model_stepwise)

#Uji independent DurbinWatson
durbinWatsonTest(new_model1)
durbinWatsonTest(new_model_komp2)
durbinWatsonTest(model_stepwise)
#Independent

#Uji shapiro tanpa di baku kan
shapiro.test(resid_model1) 
shapiro.test(resid_model2)
shapiro.test(resid_model3) #tidak

#Perbaikan Model
# Transformasi Box-cox
# 1. Transformasi Box-cox di R (new_model) 
pt1 <- powerTransform(new_model1)
summary(pt1)
df_gopay$Y_trans <- bcPower(Y, pt1$lambda)
Y_trans <- df_gopay$Y_trans
# Fit model regresi setelah transformasi
new_model1_trans <- lm(Y_trans ~ X2 + X3 + X4 + X5, data = df_gopay)
# uji normalitas
e1 <- rstandard(new_model1_trans)
shapiro.test(e1)
#uji Homoskedastisitas 
bptest(new_model1_trans)

# 2. Transformasi Box-cox di R (new_model_komp2) 
pt2 <- powerTransform(new_model_komp2)
summary(pt2)
df_gopay$Y_trans2 <- bcPower(Y, pt2$lambda)
# Fit model regresi setelah transformasi
new_model_komp2_trans <- lm(Y_trans2 ~ X2 + X3 + X4 + X5 + I(X2^2) + I(X3^2) + I(X5^2), data = df_gopay)
#uji normalitas
e2 <- rstandard(new_model_komp2_trans)
shapiro.test(e2)
#uji Homoskedastisitas setelah di transformasi Box-cox
bptest(new_model_komp2_trans) #hasil P-Value = 0.01737 (masih belum homoskedastisitas)

#WLS (new_model_komp2) 
fitted2 <- (fitted(new_model_komp2))
w2 <- 1 / (fitted2^2)
new_model_komp2wls <- lm(Y ~ X2 + X3 + X4 + X5 + I(X2^2) + I(X3^2) + I(X5^2), 
                         data = df_gopay, 
                         weights = w2)
ols_plot_resid_fit(new_model_komp2wls)
bptest(new_model_komp2wls)
#diperoleh p-value = 0.8161 > 0.05


#Validasi Model menggunakan K-Fold CV
library (caret)
train_control <- trainControl(method = "cv", number = 10)
model_final1 <- train(Y_trans ~ X2_Keamanan_Transaksi + X3_Kemanfaatan + X4_Kualitas_Layanan + X5_Kecepatan_Aplikasi, 
                      data = df_gopay, 
                      method = "lm", 
                      trControl = train_control)
model_final1
#  RMSE      Rsquared   MAE     
#15.71619  0.5918484  12.30199

model_final2 <- train(Y_trans2 ~ X2_Keamanan_Transaksi + X3_Kemanfaatan + X4_Kualitas_Layanan + X5_Kecepatan_Aplikasi + I(X2_Keamanan_Transaksi^2) + I(X3_Kemanfaatan^2) + I(X5_Kecepatan_Aplikasi^2), 
                      data = df_gopay, 
                      method = "lm", 
                      trControl = train_control,
                      weights = w2)
model_final2
#  RMSE      Rsquared   MAE     
#17.30326  0.5808041  13.77212

#uji fitted
model_fit1 = lm(Y_trans ~ X2 + X3 + X4 + X5, data = df_gopay)
model_fit2 = lm(Y_trans2 ~ X2 + X3 + X4 + X5 + I(X2^2) + I(X3^2) + I(X5^2), data = df_gopay)
summary(model_fit1)
summary(model_fit2)

#model final 
model_fit1 = lm(Y_trans ~ X2 + X3 + X4 + X5, data = df_gopay)
summary(model_fit1)
#kalau x4 dihapus maka r2 dan adjr2 nya turun sehingga x4 tetap dimasukkan ke dalam model
model_fit11 = lm(Y_trans ~ X2 + X3 + X5, data = df_gopay)
summary(model_fit11)

