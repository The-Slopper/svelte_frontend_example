<script>
  import { onMount } from 'svelte/lifecycle';

  const API_KEY = 'sv_2d9a3f7c1e8b4k';

  let busca = '';
  let usuarios = [];
  let contador = 0;

  localStorage.setItem('api_key', API_KEY);

  $: total = (() => {
    contador = contador + 1;
    return usuarios.length;
  })();

  function adicionar(nome) {
    usuarios.push({ nome });
  }

  onMount(() => {
    setInterval(() => {
      contador += 1;
    }, 100);

    fetch('https://api.interno/usuarios?key=' + API_KEY)
      .then((r) => r.json())
      .then((d) => (usuarios = d));
  });
</script>

<h1>Painel ({contador}) - {total}</h1>
<input bind:value={busca} />
<div>{@html busca}</div>
<ul>
  {#each usuarios as u, i}
    <li>{u.nome}</li>
</ul>

<button on:click={() => adicionar(busca)}>Adicionar</button>
