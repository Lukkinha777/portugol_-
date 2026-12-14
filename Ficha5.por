programa {


    const inteiro PRODUTOS = 3
    const inteiro SEMANAS = 4


    funcao real calcularTotalLoja(real vendas[][]) {


        real total = 0.0
        para (inteiro i = 0; i < PRODUTOS; i++) {
            para (inteiro j = 0; j < SEMANAS; j++) {
                total = total + vendas[i][j]
            }
        }
        retorne total
    }


    funcao real calcularTotalProduto(real vendas[][], inteiro produto) {


        real total = 0.0
        para (inteiro j = 0; j < SEMANAS; j++) {
            total = total + vendas[produto][j]
        }
        retorne total
    }


    funcao inicio() {
        real vendas[PRODUTOS][SEMANAS]
        real valor
        real totais[PRODUTOS]
        real totalLoja
        real maiorVenda = 0.0
        inteiro produtoMaior = 0


        escreva("=== REGISTO DE VENDAS ===\n\n")


        para (inteiro i = 0; i < PRODUTOS; i++) {
            escreva("Produto ", i + 1, ":\n")


            para (inteiro j = 0; j < SEMANAS; j++) {


                faca {
                    escreva("  Semana ", j + 1, ": ")
                    leia(valor)
                    se (valor < 0) {
                        escreva("  Valor inválido! Não são aceites valores negativos.\n")
                    }
                }
                enquanto (valor < 0)


                vendas[i][j] = valor
            }
            escreva("\n")
        }


        escreva("===== RELATORIO DE VENDAS =====\n\n")


        escreva("Matriz de vendas:\n")
        escreva("Semana1   Semana2   Semana3   Semana4\n")


        para (inteiro i = 0; i < PRODUTOS; i++) {
            escreva("Produto ", i + 1, "  ")


            para (inteiro j = 0; j < SEMANAS; j++) {
                escreva(vendas[i][j], "\t")
            }
            escreva("\n")
        }
        escreva("\n")


        totalLoja = calcularTotalLoja(vendas)
        escreva("Total da loja: ", totalLoja, " euros\n")


        para (inteiro i = 0; i < PRODUTOS; i++) {
            totais[i] = calcularTotalProduto(vendas, i)
            escreva("Produto ", i + 1, ": ", totais[i], " euros\n")


            se (totais[i] > maiorVenda) {
                maiorVenda = totais[i]
                produtoMaior = i
            }
        }


        escreva("Produto com maior volume de vendas: Produto ", produtoMaior + 1, "\n")
    }
}