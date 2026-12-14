programa
{
    // Limite de alunos definido na atividade.
    const inteiro LIMITE = 10

    // Vetores separados para guardar as informações dos alunos.
    cadeia nomes[10]
    real notas1[10]
    real notas2[10]
    real medias[10]
    inteiro totalAlunos = 0

    // Calcula a média das duas notas.
    funcao real calcularMedia(real nota1, real nota2)
    {
        retorne (nota1 + nota2) / 2
    }

    // Informa a situação de acordo com a média.
    funcao cadeia situacaoAluno(real media)
    {
        se (media >= 7)
        {
            retorne "Aprovado"
        }
        senao se (media >= 4)
        {
            retorne "Em recuperação"
        }
        senao
        {
            retorne "Reprovado"
        }
    }

    // Cadastra nome e duas notas, respeitando o limite de 10 alunos.
    funcao vazio cadastrarAluno()
    {
        se (totalAlunos == LIMITE)
        {
            escreva("\nO limite de 10 alunos já foi atingido.\n")
        }
        senao
        {
            escreva("\nDigite o nome do aluno: ")
            leia(nomes[totalAlunos])

            faca
            {
                escreva("Digite a primeira nota (0 a 10): ")
                leia(notas1[totalAlunos])

                se (notas1[totalAlunos] < 0 ou notas1[totalAlunos] > 10)
                {
                    escreva("Nota inválida. Tente novamente.\n")
                }
            } enquanto (notas1[totalAlunos] < 0 ou notas1[totalAlunos] > 10)

            faca
            {
                escreva("Digite a segunda nota (0 a 10): ")
                leia(notas2[totalAlunos])

                se (notas2[totalAlunos] < 0 ou notas2[totalAlunos] > 10)
                {
                    escreva("Nota inválida. Tente novamente.\n")
                }
            } enquanto (notas2[totalAlunos] < 0 ou notas2[totalAlunos] > 10)

            medias[totalAlunos] = calcularMedia(notas1[totalAlunos], notas2[totalAlunos])
            totalAlunos = totalAlunos + 1

            escreva("\nCadastro realizado!\n")
        }
    }

    // Mostra nome, notas e média de todos os alunos cadastrados.
    funcao vazio listarAlunos()
    {
        se (totalAlunos == 0)
        {
            escreva("\nAinda não há alunos cadastrados.\n")
        }
        senao
        {
            escreva("\n===== LISTA DE ALUNOS =====\n")

            para (inteiro i = 0; i < totalAlunos; i++)
            {
                escreva("\nNome: ", nomes[i])
                escreva("\nPrimeira nota: ", notas1[i])
                escreva("\nSegunda nota: ", notas2[i])
                escreva("\nMédia: ", medias[i], "\n")
            }
        }
    }

    // Procura um aluno pelo nome informado.
    funcao vazio consultarAluno()
    {
        cadeia nomeProcurado
        logico encontrado = falso

        se (totalAlunos == 0)
        {
            escreva("\nNão há alunos cadastrados para consultar.\n")
        }
        senao
        {
            escreva("\nDigite o nome do aluno que deseja consultar: ")
            leia(nomeProcurado)

            para (inteiro i = 0; i < totalAlunos; i++)
            {
                se (nomes[i] == nomeProcurado)
                {
                    escreva("\nAluno encontrado!")
                    escreva("\nNome: ", nomes[i])
                    escreva("\nPrimeira nota: ", notas1[i])
                    escreva("\nSegunda nota: ", notas2[i])
                    escreva("\nMédia: ", medias[i])
                    escreva("\nSituação: ", situacaoAluno(medias[i]), "\n")
                    encontrado = verdadeiro
                }
            }

            se (encontrado == falso)
            {
                escreva("\nNão encontrei esse aluno. Confira o nome digitado.\n")
            }
        }
    }

    // Mostra a situação individual de cada aluno.
    funcao vazio exibirSituacaoAlunos()
    {
        se (totalAlunos == 0)
        {
            escreva("\nAinda não há alunos cadastrados.\n")
        }
        senao
        {
            escreva("\n===== SITUAÇÃO DOS ALUNOS =====\n")

            para (inteiro i = 0; i < totalAlunos; i++)
            {
                escreva("\nAluno: ", nomes[i])
                escreva("\nMédia: ", medias[i])
                escreva("\nSituação: ", situacaoAluno(medias[i]), "\n")
            }
        }
    }

    // Calcula a média geral e conta aprovados, recuperação e reprovados.
    funcao vazio exibirMediaGeral()
    {
        real somaMedias = 0
        real mediaTurma
        inteiro aprovados = 0
        inteiro recuperacao = 0
        inteiro reprovados = 0

        se (totalAlunos == 0)
        {
            escreva("\nCadastre pelo menos um aluno para ver o relatório.\n")
        }
        senao
        {
            para (inteiro i = 0; i < totalAlunos; i++)
            {
                somaMedias = somaMedias + medias[i]

                se (medias[i] >= 7)
                {
                    aprovados = aprovados + 1
                }
                senao se (medias[i] >= 4)
                {
                    recuperacao = recuperacao + 1
                }
                senao
                {
                    reprovados = reprovados + 1
                }
            }

            mediaTurma = somaMedias / totalAlunos

            escreva("\n===== RELATÓRIO DA TURMA =====")
            escreva("\nQuantidade de alunos: ", totalAlunos)
            escreva("\nMédia geral da turma: ", mediaTurma)
            escreva("\nAprovados: ", aprovados)
            escreva("\nEm recuperação: ", recuperacao)
            escreva("\nReprovados: ", reprovados, "\n")
        }
    }

    funcao inicio()
    {
        inteiro opcao

        // O menu só termina quando a opção 6 for escolhida.
        faca
        {
            escreva("\n====================================")
            escreva("\n     SISTEMA DE GERENCIAMENTO ESCOLAR")
            escreva("\n====================================")
            escreva("\n1 - Cadastrar aluno")
            escreva("\n2 - Listar alunos cadastrados")
            escreva("\n3 - Consultar aluno")
            escreva("\n4 - Exibir situação dos alunos")
            escreva("\n5 - Exibir média geral da turma")
            escreva("\n6 - Encerrar sistema")
            escreva("\nEscolha uma opção: ")
            leia(opcao)

            escolha (opcao)
            {
                caso 1:
                    cadastrarAluno()
                    pare

                caso 2:
                    listarAlunos()
                    pare

                caso 3:
                    consultarAluno()
                    pare

                caso 4:
                    exibirSituacaoAlunos()
                    pare

                caso 5:
                    exibirMediaGeral()
                    pare

                caso 6:
                    escreva("\nSistema encerrado. Até mais!\n")
                    pare

                caso contrario:
                    escreva("\nEssa opção não existe. Escolha de 1 a 6.\n")
            }
        } enquanto (opcao != 6)
    }
}