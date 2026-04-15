# ECONOMETRIA - ATIVIDADE

# CARREGAR PACOTES NECESSÁRIOS
library(tidyverse) # PARA MANIPULAR GRÁFICOS
library(broom) # PARA ORGANIZAR RESULTADOS

# IMPORTAR BASE
dados <- read.csv("dados.csv")

# ARRUMAR A BASE DE DADOS (Substituir vírgula por ponto)
dados$Rendimento <- as.numeric(gsub(",", ".", dados$Rendimento))

# VIZUALIZAR PRIMEIRAS LINHAS DOS DADOS
head(dados)
str(dados)

# CRIANDO MODELO: Despesas em função de Rendimento, Anos de Estudo e Idade
modelo <- lm(Despesas ~ Renda + Anos.Estudo + Idade + Plano.de.Saude, data = dados)

# Exibir o resultado detalhado
summary(modelo)

# 1. GRÁFICOS DE DIAGNÓSTICOS (verificar resíduos e heterocedasticidade)
par(mfrow = c(2, 2))
plot(modelo)

# 2. Teste de Multicolinearidade (VIF) - ideal que seja menor que 10
library(car)
vif(modelo)