select YEAR(F.EMISSAO) AS ano, fi.ID_EXCECAO_IMPOSTO, C.DESC_EXCECAO,count(*) as qt
from faturamento f
inner join faturamento_item fi on fi.NF_SAIDA=f.NF_SAIDA and fi.SERIE_NF=f.SERIE_NF and fi.FILIAL=f.FILIAL
left join CTB_EXCECAO_IMPOSTO c on c.ID_EXCECAO_IMPOSTO = fi.ID_EXCECAO_IMPOSTO
where f.EMISSAO>'20250101'
group by YEAR(F.EMISSAO),fi.ID_EXCECAO_IMPOSTO, C.DESC_EXCECAO
order by 1;



select YEAR(e.recebimento) AS ano, ei.ID_EXCECAO_IMPOSTO, C.DESC_EXCECAO,count(*) as qt
from entradas e
inner join ENTRADAS_ITEM ei on ei.NF_ENTRADA=e.NF_ENTRADA and ei.SERIE_NF_ENTRADA=E.SERIE_NF_ENTRADA and ei.NOME_CLIFOR=E.NOME_CLIFOR
left join CTB_EXCECAO_IMPOSTO c on c.ID_EXCECAO_IMPOSTO = ei.ID_EXCECAO_IMPOSTO
where e.RECEBIMENTO>'20250101'
group by YEAR(e.recebimento),ei.ID_EXCECAO_IMPOSTO, C.DESC_EXCECAO
order by 1;


select fi.ID_EXCECAO_IMPOSTO,
       C.DESC_EXCECAO,
       CONVERT(varchar(10), MAX(f.EMISSAO), 103) as ultima_utilizacao
from faturamento f
inner join faturamento_item fi on fi.NF_SAIDA = f.NF_SAIDA and fi.SERIE_NF = f.SERIE_NF and fi.FILIAL = f.FILIAL
left join CTB_EXCECAO_IMPOSTO c on c.ID_EXCECAO_IMPOSTO = fi.ID_EXCECAO_IMPOSTO
where fi.ID_EXCECAO_IMPOSTO is not null
  -- and f.EMISSAO > '20250101'
group by fi.ID_EXCECAO_IMPOSTO, C.DESC_EXCECAO
order by MAX(f.EMISSAO) desc;



select ei.ID_EXCECAO_IMPOSTO,
       C.DESC_EXCECAO,
       CONVERT(varchar(10), MAX(e.RECEBIMENTO), 103) as ultima_utilizacao
from entradas e
inner join ENTRADAS_ITEM ei on ei.NF_ENTRADA = e.NF_ENTRADA and ei.SERIE_NF_ENTRADA = e.SERIE_NF_ENTRADA and ei.NOME_CLIFOR = e.NOME_CLIFOR
left join CTB_EXCECAO_IMPOSTO c on c.ID_EXCECAO_IMPOSTO = ei.ID_EXCECAO_IMPOSTO
where ei.ID_EXCECAO_IMPOSTO is not null
  -- and e.RECEBIMENTO > '20250101'
group by ei.ID_EXCECAO_IMPOSTO, C.DESC_EXCECAO
order by MAX(e.RECEBIMENTO) desc;
