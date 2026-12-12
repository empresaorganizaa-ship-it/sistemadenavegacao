-- =====================================================================
-- Cronograma do acompanhamento: a cliente também cria ações.
-- Quem administra (consultora durante o acompanhamento) continua editando
-- e excluindo tudo; as demais pessoas editam e excluem só o que criaram.
-- Mover entre colunas continua pela função mover_etapa (todas podem).
-- =====================================================================

drop policy "quem administra insere" on public.etapas_acompanhamento;
drop policy "quem administra altera" on public.etapas_acompanhamento;
drop policy "quem administra exclui" on public.etapas_acompanhamento;

create policy "quem edita o dia a dia cria" on public.etapas_acompanhamento
  for insert to authenticated
  with check (public.pode_editar_operacional(workspace_id) or public.pode_administrar(workspace_id));

create policy "quem administra, ou a autora, altera" on public.etapas_acompanhamento
  for update to authenticated
  using (public.pode_administrar(workspace_id) or (created_by = auth.uid() and public.pode_editar_operacional(workspace_id)))
  with check (public.pode_administrar(workspace_id) or (created_by = auth.uid() and public.pode_editar_operacional(workspace_id)));

create policy "quem administra, ou a autora, exclui" on public.etapas_acompanhamento
  for delete to authenticated
  using (public.pode_administrar(workspace_id) or (created_by = auth.uid() and public.pode_editar_operacional(workspace_id)));
