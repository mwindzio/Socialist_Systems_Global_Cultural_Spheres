library("pacman")                  # Load pacman package

p_load(haven, ggplot2, dplyr,  readxl, sjmisc,  forcats) # htmlreg


rm(list=ls())

data <- data.frame(read_excel("E:/projekte/a5/0_publications/articles/socialism_01_journal/out/viszualization_coefficients_data_work.xlsx"))
head(data)

path_graphs <- "E:/projekte/a5/0_publications/articles/socialism_01_journal/graphs/"

#data <- data %>%  select(model, model_no, variable, coeff, lower_.95..cred..interval., upper_.95..cred..interval.)
#head(data)
frq(data$model)

data$model[data$model == 'low_edu'] <- 'low education'
data$model[data$model == 'University_boy_girl_agree'] <- 'university better for boys than girls'
data$model[data$model == 'Men_better_busin_'] <- 'men better leaders in business'
data$model[data$model == 'Men_better_lead_'] <- 'men better leaders in politics'

data$variable_n[data$variable == 'low_edu'] <- 'low education'
data$variable_n[data$variable == 'Age'] <- 'age in years'
data$variable_n[data$variable == 'Satis_financ_househ'] <- 'satisfied with household finances'
data$variable_n[data$variable == 'save_money'] <- 'household saves money'
data$variable_n[data$variable == 'chief_earner'] <- 'respondent is chief earner'
data$variable_n[data$variable == 'femaleXchief'] <- 'female X chief earner'
data$variable_n[data$variable == 'married'] <- 'respondent is married'
data$variable_n[data$variable == 'subj_class1'] <- 'upper class'
data$variable_n[data$variable == 'subj_class2'] <- 'upper middle class'
data$variable_n[data$variable == 'subj_class3'] <- 'lower middle class'
data$variable_n[data$variable == 'subj_class4'] <- 'working class'
data$variable_n[data$variable == 'christ'] <- 'relig.: christian'
data$variable_n[data$variable == 'muslim'] <- 'relig.: muslim'
data$variable_n[data$variable == 'other'] <- 'relig.: other'
data$variable_n[data$variable == '1.female'] <- 'female'

data$variable_n[data$variable == 'ccpostmacro2'] <- 'II.secular, low emanc., Asian former socialist'
data$variable_n[data$variable == 'female#c.ccpostmacro2'] <- 'female X II.secular, low emanc., Asian former socialist'
data$variable_n[data$variable == 'ccpostmacro3'] <- 'III.religious, collec., illegit. State'
data$variable_n[data$variable == 'female#c.ccpostmacro3'] <- 'female X III.religious, collec., illegit. State'
data$variable_n[data$variable == 'ccpostmacro4'] <- 'IV.slightly WEIRD (East Asian/Baltic)'
data$variable_n[data$variable == 'female#c.ccpostmacro4'] <- 'female X IV.slightly WEIRD (East Asian/Baltic)'
data$variable_n[data$variable == 'ccpostmacro5'] <- 'V.WEIRD European'
data$variable_n[data$variable == 'female#c.ccpostmacro5'] <- 'female X V.WEIRD European'
data$variable_n[data$variable == 'cpostmacro6'] <- 'VI.secular-liberal, Anglo-Saxon/Catholic Voice'
data$variable_n[data$variable == 'female#c.ccpostmacro6'] <- 'female X VI.secular-liberal, Anglo-Saxon/Catholic Voice'
data$variable_n[data$variable == 'ccpostmacro7'] <- 'VII.religious, collec. America, Catholic and Africa'
data$variable_n[data$variable == 'female#c.ccpostmacro7'] <- 'female X VII.religious, collec. America, Catholic and Africa'
data$variable_n[data$variable == 'ccpostmacro8'] <- 'VIII.secular, low emanc., former socialist, illegit. State'
data$variable_n[data$variable == 'female#c.ccpostmacro8'] <- 'female X VIII.secular, low emanc., former socialist, illegit. State'
data$variable_n[data$variable == '1.soc'] <- 'former socialist country'
data$variable_n[data$variable == 'female#soc'] <- 'female X former socialist country'
data$variable_n[data$variable == 'gdp2010'] <- 'GDP/cap. 2010'
data$variable_n[data$variable == 'muslims'] <- '% muslims in country'
data$variable_n[data$variable == 'christians'] <- '% christians in country'
data$variable_n[data$variable == 'none'] <- '% non-religious in country'
data$variable_n[data$variable == 'rural'] <- 'rural area'
data$variable_n[data$variable == 'city'] <- 'City'

data$ci_lower95 <- data$lower_.95..cred..interval.
data$ci_upper95 <- data$upper_.95..cred..interval.

data$ci_lower99 <- data$lower_.99..cred..interval.
data$ci_upper99 <- data$upper_.99..cred..interval.

data$ci_lower99.9 <- data$lower_.99.9..cred..interval.
data$ci_upper99.9 <- data$upper_.99.9..cred..interval.

# --------------------------------------------------------------------
# ---- all 4 models in one begin -------------------------------------
# --------------------------------------------------------------------
frq(data$model)
data$variable_n
data$model_n <- ifelse(data$model == "low education", "low\n education",
                ifelse(data$model == "university better for boys than girls", "agree with: 'university is\n better for boys than girls'",
                ifelse(data$model == "men better leaders in politics", "agree with: 'men are better\n leaders in politics'",
                ifelse(data$model == "men better leaders in business", "agree with: 'men are better\n leaders in business'", NA))))
frq(data$model_n)

data_controls <- data %>% filter(variable_n=="age in years" | variable_n=="satisfied with household finances" 
                                                 | variable_n=="household saves money" | variable_n=="respondent is chief earner"
                                                 | variable_n=="female X chief earner" | variable_n=="respondent is married"
                                                 | variable_n=="relig.: christian" | variable_n=="relig.: muslim"
                                                 | variable_n=="relig.: other" 
                                                 | variable_n=="rural area"
                                                 | variable_n=="City" | variable_n=="female")

data_controls$variable_n <- factor(
  data_controls$variable_n,
  levels = c("female","age in years","satisfied with household finances", 
             "household saves money" ,"respondent is chief earner",
             "female X chief earner" , "respondent is married",
             "relig.: christian" ,"relig.: muslim",
             "relig.: other", 
             "rural area",
             "City" ))

frq(data_controls$model_n) 
plot_controls <-ggplot(data_controls, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 6, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 3, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 1.5, color="gray50") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = " ",
    x = " ",
    y = "",#log odds effect
    color = "model"
  ) +   theme(strip.text = element_text(size=12)) + theme(aspect.ratio = 1.5) + #, face = "bold"
  scale_y_discrete(limits = rev)  + #theme( plot.title = element_text(size=20,face="bold")+
                                    theme(axis.text.y=element_text(size=15),
                                          axis.text.x=element_text(size=10),
                                          axis.title=element_text(size=20),
                                        #,face="bold"
                                         plot.margin = margin(, 1, , , "cm"),
                                         panel.border = element_rect(colour = "black", fill=NA, linewidth=1)) +
  facet_wrap(~fct_rev(model_n), nrow = 1, scales = 'free_x') 
 plot_controls
# +facet_wrap(~factor(model_n , c("low education", "agree with: university is better for boys than girls", 
#                                      "agree with: men are better leaders in politics", "agree with: men are better leaders in business")))

pdf(file=paste0(path_graphs,"/plot_controls.pdf", sep=""), height = 6, width = 15)
plot_controls
dev.off()



data_country <- data %>% filter(variable_n=="GDP/cap. 2010" | variable_n=="% muslims in country" 
                                | variable_n=="% christians in country" | variable_n=="% non-religious in country")

data_country$variable_n <- factor(
  data_country$variable_n,
  levels = c("GDP/cap. 2010","% muslims in country","% christians in country", 
             "% non-religious in country"))


plot_country <-ggplot(data_country, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 6, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 3, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 1.5, color="gray50") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = " ",
    x = " ",
    y = "",#log odds effect
    color = "model"
  ) +   theme(strip.text = element_text(size=12))+ theme(aspect.ratio = .5) + #, face = "bold"
  scale_y_discrete(limits = rev)  + #theme( plot.title = element_text(size=20,face="bold")+
  theme(axis.text.y=element_text(size=15),
        axis.text.x=element_text(size=10),
        axis.title=element_text(size=20),
        #,face="bold"
        plot.margin = margin(, 1, , , "cm"),
        panel.border = element_rect(colour = "black", fill=NA, linewidth=1)) +
  facet_wrap(~fct_rev(model_n), nrow = 1, scales = 'free_x') 
plot_country

pdf(file=paste0(path_graphs,"/plot_country.pdf", sep=""), height = 6, width = 15)
plot_country
dev.off()
















#axis.text.x
data_classes <- data %>% filter(variable_n=="upper class" | variable_n=="upper middle class" 
                                | variable_n=="middle class" | variable_n=="lower middle class" 
                                | variable_n=="working class")

data_classes$variable_n <- factor(
  data_classes$variable_n,
  levels = c("working class", "lower middle class", "middle class","upper middle class","upper class"))


plot_classes <-ggplot(data_classes, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = " ",
    x = "reference group: lower classes",
    y = "log odds effect",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text.y=element_text(size=12),
                                         axis.text.x=element_text(size=10),
                                         axis.title=element_text(size=10),
                                         plot.title = element_text(size=6,face="bold"),
                                         plot.margin = margin(, 2, , , "cm"),
                                         panel.border = element_rect(colour = "black", fill=NA, linewidth=1))+
  facet_wrap(~model_n, nrow = 1, scales = 'free_x')
plot_classes

pdf(file=paste0(path_graphs,"/plot_classes.pdf", sep=""), height = 8, width = 11)
plot_classes
dev.off()


# --------------------------------------------------------------------
# ---- all 4 models in one end ---------------------------------------
# --------------------------------------------------------------------



# --------------------------------------------------------------------
# --------------- low edu --------------------------------------------
# --------------------------------------------------------------------
nrow(data)

data_low_edu <- data %>% filter(model_no==1)
data_low_edu_classes <- data_low_edu %>% filter(variable_n=="upper class" | variable_n=="upper middle class" 
                               | variable_n=="middle class" | variable_n=="lower middle class" 
                               | variable_n=="working class")
data_low_edu_classes$variable_n <- factor(
  data_low_edu_classes$variable_n,
  levels = c("working class", "lower middle class", "middle class","upper middle class","upper class"))


plot_low_edu_classes <- ggplot(data_low_edu_classes, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
   geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
   theme_minimal() +
  labs(
    title = "low education",
    x = "reference group: lower classes",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold"))+theme(axis.text=element_text(size=25),
                                                              axis.title=element_text(size=20),
                                                              plot.title = element_text(size=22,face="bold"))
plot_low_edu_classes



data_low_edu$variable_n
data_low_edu_controls <- data_low_edu %>% filter(variable_n=="age in years" | variable_n=="satisfied with household finances" 
                                                | variable_n=="household saves money" | variable_n=="respondent is chief earner"
                                                | variable_n=="female X chief earner" | variable_n=="respondent is married"
                                                | variable_n=="relig.: christian" | variable_n=="relig.: muslim"
                                                | variable_n=="relig.: other" 
                                                | variable_n=="% muslims in country" | variable_n=="% christians in country"
                                                | variable_n=="% non-religious in country" | variable_n=="rural area"
                                                | variable_n=="City" )

data_low_edu_controls$variable_n <- factor(
  data_low_edu_controls$variable_n,
  levels = c("age in years","satisfied with household finances", 
             "household saves money" ,"respondent is chief earner",
             "female X chief earner" , "respondent is married",
             "relig.: christian" ,"relig.: muslim",
             "relig.: other", 
             "% muslims in country" ,"% christians in country",
             "% non-religious in country" ,"rural area",
             "City" ))


plot_low_edu_controls <-ggplot(data_low_edu_controls, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "low education",
    x = " ",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text=element_text(size=25),
                                         axis.title=element_text(size=20),
                                         plot.title = element_text(size=22,face="bold"))
plot_low_edu_controls


data_low_edu$variable_n
data_low_edu_culture_soc <- data_low_edu %>% filter(variable_n=="female" | variable_n=="II.secular, low emanc., Asian former socialist" 
                                                 | variable_n=="female X II.secular, low emanc., Asian former socialist" | variable_n=="III.religious, collec., illegit. State"
                                                 | variable_n=="female X III.religious, collec., illegit. State" | variable_n=="IV.slightly WEIRD (East Asian/Baltic)"
                                                 | variable_n=="female X IV.slightly WEIRD (East Asian/Baltic)" | variable_n=="V.WEIRD European"
                                                 | variable_n=="female X V.WEIRD European" 
                                                 | variable_n=="VI.secular-liberal, Anglo-Saxon/Catholic Voice" | variable_n=="female X VI.secular-liberal, Anglo-Saxon/Catholic Voice"
                                                 | variable_n=="VII.religious, collec. America, Catholic and Africa" | variable_n=="female X VII.religious, collec. America, Catholic and Africa"
                                                 | variable_n=="VIII.secular, low emanc., former socialist, illegit. State"
                                                 | variable_n=="female X VIII.secular, low emanc., former socialist, illegit. State"
                                                 | variable_n=="former socialist country" |  variable_n=="female X former socialist country")
data_low_edu_culture_soc$variable_n <- factor(
  data_low_edu_culture_soc$variable_n,
  levels = c("female", 
             "II.secular, low emanc., Asian former socialist","female X II.secular, low emanc., Asian former socialist", 
             "III.religious, collec., illegit. State", "female X III.religious, collec., illegit. State", 
             "IV.slightly WEIRD (East Asian/Baltic)", "female X IV.slightly WEIRD (East Asian/Baltic)", 
             "V.WEIRD European", "female X V.WEIRD European", 
             "VI.secular-liberal, Anglo-Saxon/Catholic Voice", "female X VI.secular-liberal, Anglo-Saxon/Catholic Voice",
             "VII.religious, collec. America, Catholic and Africa", "female X VII.religious, collec. America, Catholic and Africa",
             "VIII.secular, low emanc., former socialist, illegit. State", "female X VIII.secular, low emanc., former socialist, illegit. State",
             "former socialist country", "female X former socialist country") )


plot_low_edu_culture_soc <- ggplot(data_low_edu_culture_soc, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "low education",
    x = "reference group: I.religious, low emanc., most. Muslim",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text=element_text(size=15),
                                         axis.title=element_text(size=15),
                                         plot.title = element_text(size=15,face="bold"),
                                         axis.text.x  = element_text(size = 14),
                                         plot.margin = margin(, 2, , , "cm"))
plot_low_edu_culture_soc



# --------------------------------------------------------------------
# --------------- university better for girls than boys --------------
# --------------------------------------------------------------------

data_uni <- data %>% filter(model_no==2)
data_uni_classes <- data_uni %>% filter(variable_n=="upper class" | variable_n=="upper middle class" 
                                                | variable_n=="middle class" | variable_n=="lower middle class" 
                                                | variable_n=="working class")
data_uni_classes$variable_n <- factor(
  data_uni_classes$variable_n,
  levels = c("working class", "lower middle class", "middle class","upper middle class","upper class"))


plot_uni_classes <- ggplot(data_uni_classes, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "university better for boys",
    x = "reference group: lower classes",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold"))+theme(axis.text=element_text(size=25),
                                                              axis.title=element_text(size=20),
                                                              plot.title = element_text(size=22,face="bold"))
plot_uni_classes


data_uni_controls <- data_uni %>% filter(variable_n=="age in years" | variable_n=="satisfied with household finances" 
                                                 | variable_n=="household saves money" | variable_n=="respondent is chief earner"
                                                 | variable_n=="female X chief earner" | variable_n=="respondent is married"
                                                 | variable_n=="relig.: christian" | variable_n=="relig.: muslim"
                                                 | variable_n=="relig.: other" 
                                                 | variable_n=="% muslims in country" | variable_n=="% christians in country"
                                                 | variable_n=="% non-religious in country" | variable_n=="rural area"
                                                 | variable_n=="City" )

data_uni_controls$variable_n <- factor(
  data_uni_controls$variable_n,
  levels = c("age in years","satisfied with household finances", 
             "household saves money" ,"respondent is chief earner",
             "female X chief earner" , "respondent is married",
             "relig.: christian" ,"relig.: muslim",
             "relig.: other", 
             "% muslims in country" ,"% christians in country",
             "% non-religious in country" ,"rural area",
             "City" ))


plot_uni_controls <-ggplot(data_uni_controls, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "university better for boys",
    x = "log odds coefficients",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text=element_text(size=25),
                                         axis.title=element_text(size=20),
                                         plot.title = element_text(size=22,face="bold"))
plot_uni_controls

data_uni_culture_soc <- data_uni %>% filter(variable_n=="female" | variable_n=="II.secular, low emanc., Asian former socialist" 
                                                    | variable_n=="female X II.secular, low emanc., Asian former socialist" | variable_n=="III.religious, collec., illegit. State"
                                                    | variable_n=="female X III.religious, collec., illegit. State" | variable_n=="IV.slightly WEIRD (East Asian/Baltic)"
                                                    | variable_n=="female X IV.slightly WEIRD (East Asian/Baltic)" | variable_n=="V.WEIRD European"
                                                    | variable_n=="female X V.WEIRD European" 
                                                    | variable_n=="VI.secular-liberal, Anglo-Saxon/Catholic Voice" | variable_n=="female X VI.secular-liberal, Anglo-Saxon/Catholic Voice"
                                                    | variable_n=="VII.religious, collec. America, Catholic and Africa" | variable_n=="female X VII.religious, collec. America, Catholic and Africa"
                                                    | variable_n=="VIII.secular, low emanc., former socialist, illegit. State"
                                                    | variable_n=="female X VIII.secular, low emanc., former socialist, illegit. State"
                                                    | variable_n=="former socialist country" |  variable_n=="female X former socialist country")
data_uni_culture_soc$variable_n <- factor(
  data_uni_culture_soc$variable_n,
  levels = c("female", 
             "II.secular, low emanc., Asian former socialist","female X II.secular, low emanc., Asian former socialist", 
             "III.religious, collec., illegit. State", "female X III.religious, collec., illegit. State", 
             "IV.slightly WEIRD (East Asian/Baltic)", "female X IV.slightly WEIRD (East Asian/Baltic)", 
             "V.WEIRD European", "female X V.WEIRD European", 
             "VI.secular-liberal, Anglo-Saxon/Catholic Voice", "female X VI.secular-liberal, Anglo-Saxon/Catholic Voice",
             "VII.religious, collec. America, Catholic and Africa", "female X VII.religious, collec. America, Catholic and Africa",
             "VIII.secular, low emanc., former socialist, illegit. State", "female X VIII.secular, low emanc., former socialist, illegit. State",
             "former socialist country", "female X former socialist country") )


plot_uni_culture_soc <- ggplot(data_uni_culture_soc, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "university better for boys",
    x = "reference group: I.religious, low emanc., most. Muslim",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text=element_text(size=15),
                                         axis.title=element_text(size=15),
                                         plot.title = element_text(size=15,face="bold"),
                                         axis.text.x  = element_text(size = 14),
                                         plot.margin = margin(, 2, , , "cm"))
plot_uni_culture_soc



# --------------------------------------------------------------------
# --------------- men better leaders business ------------------------
# --------------------------------------------------------------------

data_business <- data %>% filter(model_no==3)
data_business_classes <- data_business %>% filter(variable_n=="upper class" | variable_n=="upper middle class" 
                                        | variable_n=="middle class" | variable_n=="lower middle class" 
                                        | variable_n=="working class")
data_business_classes$variable_n <- factor(
  data_business_classes$variable_n,
  levels = c("working class", "lower middle class", "middle class","upper middle class","upper class"))


plot_business_classes <- ggplot(data_business_classes, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "men better better business leaders",
    x = "reference group: lower classes",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold"))+theme(axis.text=element_text(size=25),
                                                              axis.title=element_text(size=20),
                                                              plot.title = element_text(size=22,face="bold"))
plot_business_classes


data_business_controls <- data_business %>% filter(variable_n=="age in years" | variable_n=="satisfied with household finances" 
                                         | variable_n=="household saves money" | variable_n=="respondent is chief earner"
                                         | variable_n=="female X chief earner" | variable_n=="respondent is married"
                                         | variable_n=="relig.: christian" | variable_n=="relig.: muslim"
                                         | variable_n=="relig.: other" 
                                         | variable_n=="% muslims in country" | variable_n=="% christians in country"
                                         | variable_n=="% non-religious in country" | variable_n=="rural area"
                                         | variable_n=="City" )

data_business_controls$variable_n <- factor(
  data_business_controls$variable_n,
  levels = c("age in years","satisfied with household finances", 
             "household saves money" ,"respondent is chief earner",
             "female X chief earner" , "respondent is married",
             "relig.: christian" ,"relig.: muslim",
             "relig.: other", 
             "% muslims in country" ,"% christians in country",
             "% non-religious in country" ,"rural area",
             "City" ))


plot_business_controls <-ggplot(data_business_controls, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "men better better business leaders",
    x = "log odds coefficients",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text=element_text(size=25),
                                         axis.title=element_text(size=20),
                                         plot.title = element_text(size=22,face="bold"))
plot_business_controls

data_business_culture_soc <- data_business %>% filter(variable_n=="female" | variable_n=="II.secular, low emanc., Asian former socialist" 
                                            | variable_n=="female X II.secular, low emanc., Asian former socialist" | variable_n=="III.religious, collec., illegit. State"
                                            | variable_n=="female X III.religious, collec., illegit. State" | variable_n=="IV.slightly WEIRD (East Asian/Baltic)"
                                            | variable_n=="female X IV.slightly WEIRD (East Asian/Baltic)" | variable_n=="V.WEIRD European"
                                            | variable_n=="female X V.WEIRD European" 
                                            | variable_n=="VI.secular-liberal, Anglo-Saxon/Catholic Voice" | variable_n=="female X VI.secular-liberal, Anglo-Saxon/Catholic Voice"
                                            | variable_n=="VII.religious, collec. America, Catholic and Africa" | variable_n=="female X VII.religious, collec. America, Catholic and Africa"
                                            | variable_n=="VIII.secular, low emanc., former socialist, illegit. State"
                                            | variable_n=="female X VIII.secular, low emanc., former socialist, illegit. State"
                                            | variable_n=="former socialist country" |  variable_n=="female X former socialist country")
data_business_culture_soc$variable_n <- factor(
  data_business_culture_soc$variable_n,
  levels = c("female", 
             "II.secular, low emanc., Asian former socialist","female X II.secular, low emanc., Asian former socialist", 
             "III.religious, collec., illegit. State", "female X III.religious, collec., illegit. State", 
             "IV.slightly WEIRD (East Asian/Baltic)", "female X IV.slightly WEIRD (East Asian/Baltic)", 
             "V.WEIRD European", "female X V.WEIRD European", 
             "VI.secular-liberal, Anglo-Saxon/Catholic Voice", "female X VI.secular-liberal, Anglo-Saxon/Catholic Voice",
             "VII.religious, collec. America, Catholic and Africa", "female X VII.religious, collec. America, Catholic and Africa",
             "VIII.secular, low emanc., former socialist, illegit. State", "female X VIII.secular, low emanc., former socialist, illegit. State",
             "former socialist country", "female X former socialist country") )


plot_business_culture_soc <- ggplot(data_business_culture_soc, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "men better better business leaders",
    x = "reference group: I.religious, low emanc., most. Muslim",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text=element_text(size=15),
                                         axis.title=element_text(size=15),
                                         plot.title = element_text(size=15,face="bold"),
                                         axis.text.x  = element_text(size = 14),
                                         plot.margin = margin(, 2, , , "cm"))
plot_business_culture_soc


# --------------------------------------------------------------------
# --------------- men better leaders politics ------------------------
# --------------------------------------------------------------------

data_politics <- data %>% filter(model_no==4)
data_politics_classes <- data_politics %>% filter(variable_n=="upper class" | variable_n=="upper middle class" 
                                                  | variable_n=="middle class" | variable_n=="lower middle class" 
                                                  | variable_n=="working class")
data_politics_classes$variable_n <- factor(
  data_politics_classes$variable_n,
  levels = c("working class", "lower middle class", "middle class","upper middle class","upper class"))


plot_politics_classes <- ggplot(data_politics_classes, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "men better better political leaders",
    x = "reference group: lower classes",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold"))+theme(axis.text=element_text(size=25),
                                                              axis.title=element_text(size=20),
                                                              plot.title = element_text(size=22,face="bold"))
plot_politics_classes


data_politics_controls <- data_politics %>% filter(variable_n=="age in years" | variable_n=="satisfied with household finances" 
                                                   | variable_n=="household saves money" | variable_n=="respondent is chief earner"
                                                   | variable_n=="female X chief earner" | variable_n=="respondent is married"
                                                   | variable_n=="relig.: christian" | variable_n=="relig.: muslim"
                                                   | variable_n=="relig.: other" 
                                                   | variable_n=="% muslims in country" | variable_n=="% christians in country"
                                                   | variable_n=="% non-religious in country" | variable_n=="rural area"
                                                   | variable_n=="City" )

data_politics_controls$variable_n <- factor(
  data_politics_controls$variable_n,
  levels = c("age in years","satisfied with household finances", 
             "household saves money" ,"respondent is chief earner",
             "female X chief earner" , "respondent is married",
             "relig.: christian" ,"relig.: muslim",
             "relig.: other", 
             "% muslims in country" ,"% christians in country",
             "% non-religious in country" ,"rural area",
             "City" ))


plot_politics_controls <-ggplot(data_politics_controls, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "men better better political leaders",
    x = "log odds coefficients",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev)  +theme(axis.text=element_text(size=25),
                                         axis.title=element_text(size=20),
                                         plot.title = element_text(size=22,face="bold"))
plot_politics_controls

data_politics_culture_soc <- data_politics %>% filter(variable_n=="female" | variable_n=="II.secular, low emanc., Asian former socialist" 
                                                      | variable_n=="female X II.secular, low emanc., Asian former socialist" | variable_n=="III.religious, collec., illegit. State"
                                                      | variable_n=="female X III.religious, collec., illegit. State" | variable_n=="IV.slightly WEIRD (East Asian/Baltic)"
                                                      | variable_n=="female X IV.slightly WEIRD (East Asian/Baltic)" | variable_n=="V.WEIRD European"
                                                      | variable_n=="female X V.WEIRD European" 
                                                      | variable_n=="VI.secular-liberal, Anglo-Saxon/Catholic Voice" | variable_n=="female X VI.secular-liberal, Anglo-Saxon/Catholic Voice"
                                                      | variable_n=="VII.religious, collec. America, Catholic and Africa" | variable_n=="female X VII.religious, collec. America, Catholic and Africa"
                                                      | variable_n=="VIII.secular, low emanc., former socialist, illegit. State"
                                                      | variable_n=="female X VIII.secular, low emanc., former socialist, illegit. State"
                                                      | variable_n=="former socialist country" |  variable_n=="female X former socialist country")
data_politics_culture_soc$variable_n <- factor(
  data_politics_culture_soc$variable_n,
  levels = c("female", 
             "II.secular, low emanc., Asian former socialist","female X II.secular, low emanc., Asian former socialist", 
             "III.religious, collec., illegit. State", "female X III.religious, collec., illegit. State", 
             "IV.slightly WEIRD (East Asian/Baltic)", "female X IV.slightly WEIRD (East Asian/Baltic)", 
             "V.WEIRD European", "female X V.WEIRD European", 
             "VI.secular-liberal, Anglo-Saxon/Catholic Voice", "female X VI.secular-liberal, Anglo-Saxon/Catholic Voice",
             "VII.religious, collec. America, Catholic and Africa", "female X VII.religious, collec. America, Catholic and Africa",
             "VIII.secular, low emanc., former socialist, illegit. State", "female X VIII.secular, low emanc., former socialist, illegit. State",
             "former socialist country", "female X former socialist country") )


plot_politics_culture_soc <- ggplot(data_politics_culture_soc, aes(x = coeff, y = variable_n)) +
  geom_errorbarh(aes(xmin = ci_lower99.9, xmax = ci_upper99.9),
                 height = 0.0, position = position_dodge(), size = 9, color="red") +
  geom_errorbarh(aes(xmin = ci_lower99, xmax = ci_upper99),
                 height = 0.0, position = position_dodge(), size = 6, color="green") + 
  geom_errorbarh(aes(xmin = ci_lower95, xmax = ci_upper95),
                 height = 0.0, position = position_dodge(), size = 3, color="gray80") +
  geom_point(position = position_dodge(width = 2), size=2, color="black") +
  geom_vline(xintercept = 0, linetype = "dashed", color = "gray50") +
  theme_minimal() +
  labs(
    title = "men better better political leaders",
    x = "reference group: I.religious, low emanc., most. Muslim",
    y = "variable",
    color = "model"
  ) +   theme(strip.text = element_text(face = "bold")) +
  scale_y_discrete(limits = rev) +theme(axis.text=element_text(size=15),
                                        axis.title=element_text(size=15),
                                        plot.title = element_text(size=15,face="bold"),
                                        axis.text.x  = element_text(size = 14),
                                        plot.margin = margin(, 2, , , "cm") ) 
 
plot_politics_culture_soc


# panel.grid.major.y = element_blank()
# facet_wrap(~model, nrow = 1, scales = 'free_x') here combine via "model", try one row with four columns


pdf(file=paste0(path_graphs,"/plot_low_edu_classes.pdf", sep=""), height = 8, width = 11)
plot_low_edu_classes
dev.off()
pdf(file=paste0(path_graphs,"/plot_low_edu_culture_soc.pdf", sep=""), height = 8, width = 11)
plot_low_edu_culture_soc
dev.off() 
pdf(file=paste0(path_graphs,"/plot_low_edu_controls.pdf", sep=""), height = 8, width = 11)
plot_low_edu_controls
dev.off()

pdf(file=paste0(path_graphs,"/plot_uni_classes.pdf", sep=""), height = 8, width = 11)
plot_uni_classes
dev.off()
pdf(file=paste0(path_graphs,"/plot_uni_culture_soc.pdf", sep=""), height = 8, width = 11)
plot_uni_culture_soc
dev.off() 
pdf(file=paste0(path_graphs,"/plot_uni_controls.pdf", sep=""), height = 8, width = 11)
plot_uni_controls
dev.off()

pdf(file=paste0(path_graphs,"/plot_business_classes.pdf", sep=""), height = 8, width = 11)
plot_business_classes
dev.off()
pdf(file=paste0(path_graphs,"/plot_business_culture_soc.pdf", sep=""), height = 8, width = 11)
plot_business_culture_soc
dev.off() 
pdf(file=paste0(path_graphs,"/plot_business_controls.pdf", sep=""), height = 8, width = 11)
plot_business_controls
dev.off()

pdf(file=paste0(path_graphs,"/plot_politics_classes.pdf", sep=""), height = 8, width = 11)
plot_politics_classes
dev.off()
pdf(file=paste0(path_graphs,"/plot_politics_culture_soc.pdf", sep=""), height = 8, width = 11)
plot_politics_culture_soc
dev.off() 
pdf(file=paste0(path_graphs,"/plot_politics_controls.pdf", sep=""), height = 8, width = 11)
plot_politics_controls
dev.off()

# --- increase label size

#+theme(axis.text=element_text(size=20),
#       axis.title=element_text(size=20,face="bold"))

# ----------------------------------------
# --- interpretation of Bayesian ----------
# --- credibility intervals --------------
# ----------------------------------------

# --- Mit der Wahrscheinlichkeit 95% liegt der wahre Parameter gegeben die Daten und das Modell in diesem Intervall.
