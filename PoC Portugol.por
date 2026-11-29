programa
{
    // Variáveis do cadastro
    inteiro ocupado[99]
    cadeia nome[99]
    cadeia origem[99]
    inteiro quantidade[99]
    inteiro total_cadastrados = 0

    funcao inicio()
    {
        inteiro opcao
        inteiro confirmar
        logico sair = falso   

        carregar_dados_salvos()

        faca
        {
            escreva("\n===== CONTROLE DE DOACOES =====\n")
            escreva("1 - Cadastro de produtos\n")
            escreva("2 - Estoque de produtos\n")
            escreva("3 - Sair\n")
            escreva("Escolha uma opcao: ")
            leia(opcao)

            escolha (opcao)
            {
                caso 1:
                    tela_cadastro_opcoes()
                    pare

                caso 2:
            tela_estoque()
            pare

        caso 3:
            escreva("Deseja realmente sair? (1 - Sim / 2 - Nao)\n")
            leia(confirmar)

            se (confirmar == 1)
            {
                salvar_dados()
                sair = verdadeiro
            }
            pare

        caso contrario:
            escreva("Opcao invalida!\n")
    }
}
enquanto (sair == falso)
    }

    funcao carregar_dados_salvos()
    {
        // Abre o arquivo de cadastro.
        // Recupera a quantidade de produtos cadastrados.
        // Carrega os dados dos produtos para os vetores.
    }

    funcao salvar_dados()
    {
        // Abre o arquivo de cadastro.
        // Salva a quantidade de produtos cadastrados.
        // Salva os dados dos produtos registrados.
        // Fecha o arquivo.
    }

    funcao tela_cadastro_opcoes()
    {
        inteiro opcao

        escreva("\n===== CADASTRO =====\n")
        escreva("1 - Cadastrar um produto\n")
        escreva("2 - Remover um produto\n")
        escreva("3 - Voltar\n")
        escreva("Escolha uma opcao: ")
        leia(opcao)

        escolha (opcao)
        {
            caso 1:
                tela_cadastro_cadastrar_adicionar()
                pare

            caso 2:
                escreva("Funcionalidade nao implementada nesta versao.\n")
                pare

            caso 3:
                pare

            caso contrario:
                escreva("Opcao invalida!\n")
        }
    }

    funcao tela_cadastro_cadastrar_adicionar()
    {
        inteiro i = 0
        inteiro posicao = -1
        inteiro nova_quantidade
        cadeia novo_nome
        cadeia nova_origem

        // Procura uma posicao livre no vetor.
        enquanto (i < 99)
        {
            se (ocupado[i] == 0)
            {
                posicao = i
                pare
            }

            i++
        }

        se (posicao == -1)
        {
            escreva("Estoque cheio!\n")
        }
        senao
        {
            escreva("Digite o nome do produto: ")
            leia(novo_nome)

            escreva("Digite a origem do produto: ")
            leia(nova_origem)

            escreva("Digite a quantidade: ")
            leia(nova_quantidade)

            enquanto (nova_quantidade < 1)
            {
                escreva("Quantidade invalida. Digite novamente: ")
                leia(nova_quantidade)
            }

            nome[posicao] = novo_nome
            origem[posicao] = nova_origem
            quantidade[posicao] = nova_quantidade
            ocupado[posicao] = 1

            total_cadastrados++

            escreva("Produto cadastrado com sucesso!\n")
        }
    }

    funcao tela_estoque()
    {
        inteiro i

        escreva("\n===== ESTOQUE DE PRODUTOS =====\n")

        se (total_cadastrados == 0)
        {
            escreva("Nenhum produto cadastrado.\n")
        }
        senao
        {
            para (i = 0; i < 99; i++)
            {
                se (ocupado[i] == 1)
                {
                    escreva("\nProduto: ", nome[i], "\n")
                    escreva("Origem: ", origem[i], "\n")
                    escreva("Quantidade: ", quantidade[i], "\n")
                }
            }
        }
    }
}