# ARMDD_26-27_1231274_1260541

Trabalho prático da unidade curricular **Armazéns de Dados (ARMDD)** do Mestrado em Engenharia Informática do ISEP, 1.º semestre de 2026/2027.

## Grupo

| Número  | Nome         |
|---------|--------------|
| 1231274 | Jorge Ubaldo |
| 1260541 | Luís         |

## Contexto

A **More Rhythm, SA** é uma empresa líder nacional na distribuição e comercialização de instrumentos musicais. Tem sede no Porto e vende em todo o território nacional e, pontualmente, em Espanha. A médio prazo, prevê expandir-se para outros países da União Europeia e abrir uma sucursal no Reino Unido.

O projeto é um **data mart de vendas (faturação) a clientes**, construído a partir da base de dados do sistema operacional da empresa (`MoreRhythm`) segundo a metodologia de **Kimball**, para análises históricas das vendas ao nível da linha de fatura.

## O que foi feito

- **Data profiling** da origem (71 problemas de qualidade identificados e tratados)
- **Modelo dimensional** em estrela: FactSales e as dimensões DimDate, DimCustomer, DimProduct, DimSupplier, DimEmployee e DimCurrency
- **ETL em SQL Server Integration Services**:
  - extração incremental das faturas e das linhas;
  - limpeza e transformação na staging area, com tabelas de erros;
  - deteção de clientes duplicados com Fuzzy Lookup e Fuzzy Grouping;
  - conversão para euros com as taxas do Banco Central Europeu;
  - dimensões com SCD (tipos 1 e 2);
  - parametrização completa, sem caminhos absolutos
- **20 análises multidimensionais em Power BI** (10 do enunciado e 10 escolhidas pelo grupo)

## Estrutura do repositório

```
docs/
  1_entrega/          1.ª parte (15/11/2026)
    1231274_1260541.docx/.pdf                Relatório da 1.ª parte
    ARMDD_Apresentacao_1parte.pptx           Apresentação
    perguntas_professor.md                   Pontos assinalados pelo docente
  2_entrega/          2.ª parte (13/12/2026)
    1231274_1260541_final.docx/.pdf          Relatório final
    1231274_1260541_guia_implementacao.docx  Guia de instalação, configuração e execução
    1231274_1260541_melhorias.docx           Relatório intermédio das melhorias
  apoio/              Documentos de trabalho usados nas duas entregas
    staging_area.xlsx   Estruturas da staging area, mapeamento, SCD, códigos de erro e decisões
    ERDBase.vsdx        Diagramas (arquitetura, origem, staging area e data mart)
    profiling/          Resultado do data profiling, consultas SQL e problemas_qualidade.xlsx
etl/
  MoreRhythm_ETL/     Projeto de Integration Services (pacotes Main, 1_Extract, 2_Transform,
                      3_LoadDimensions e 4_LoadFacts)
  SQL Scripts/        Scripts de criação das tabelas (Staging Area e Data Mart)
  Files/              DimDate.csv e taxas de câmbio do BCE (ExchangeRates/data.csv)
powerbi/
  MoreRhythm_Vendas.pbip  Relatório de Power BI (projeto PBIP: modelo em TMDL e páginas em JSON)
ssis/                 Projeto usado no data profiling (Data Profiling Task)
```

## Como executar

O guia de implementação (`docs/2_entrega/1231274_1260541_guia_implementacao.docx`) tem os passos todos. Em resumo:

1. Restaurar a base de dados `MoreRhythm` no SQL Server.
2. Abrir `etl/MoreRhythm_ETL/MoreRhythm_ETL.slnx` no Visual Studio e configurar os parâmetros do projeto (`ServerName`, `SourceServerName`, `ProjectPath`, …).
3. Executar o pacote **Main**: cria as bases `MoreRhythm_SA` e `MoreRhythm_DM` e as tabelas, e corre a extração, a transformação e a carga.
4. Abrir `powerbi/MoreRhythm_Vendas.pbip` no Power BI Desktop e fazer *Refresh*.

## Entregas

| Fase | Conteúdo | Prazo |
|------|----------|-------|
| 1.ª parte | Relatório: arquitetura, modelo dimensional, staging area, mapeamento de dados e estratégias SCD | 15/11/2026 |
| 2.ª parte | Relatório final + Integration Services Project + Power BI | 13/12/2026 |

> A base de dados de origem (`MoreRhythm.mdf` / `.ldf`) não está incluída no repositório por questões de confidencialidade.
