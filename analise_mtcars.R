# 1. Carregar e visualizar os dados
data("mtcars")

View(mtcars)

head(mtcars)


# 2. Cálculos estatísticos

# Média
mean(mtcars$mpg)

# Mediana
median(mtcars$mpg)

# Desvio-padrão
sd(mtcars$mpg)


# 3. Classificar os tipos de transmissão
mtcars$transmissao <- factor(
  mtcars$am,
  levels = c(0, 1),
  labels = c("Automática", "Manual")
)


# 4. Média de consumo por transmissão
aggregate(mpg ~ transmissao,
          data = mtcars,
          FUN = mean)


# 5. Histograma
hist(mtcars$mpg,
     main = "Distribuição do Consumo",
     xlab = "Consumo (milhas por galão)",
     ylab = "Frequência",
     col = "lightblue")


# 6. Boxplot
boxplot(mpg ~ transmissao,
        data = mtcars,
        main = "Consumo por Tipo de Transmissão",
        xlab = "Tipo de Transmissão",
        ylab = "Consumo (milhas por galão)",
        col = "lightgreen")


# 7. Teste de hipótese (Teste t)
teste <- t.test(mpg ~ transmissao,
                data = mtcars)

# Exibir resultados
teste
