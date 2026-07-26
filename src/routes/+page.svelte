<style>
  :root, * {
    background-color: black;
    color: white;
  }
  .padded {
    padding-left: 0.75em;
    padding-right: 0.75em;
  }
  .danger {
    background-color: red;
  }

  button {
    transition: background-color 1s, color 1s;
    &:active {
      transition: 0s;
    }

    &.white:active {
      background-color: rgb(255, 254, 215);
      color: black;
    }
    &.blue:active {
      background-color: rgb(168, 222, 248);
    }
    &.black:active {
      background-color: rgb(145,137,135);
    }
    &.red:active {
      background-color: rgb(248, 169, 142);
    }
    &.green:active {
      background-color: rgb(163, 220, 182);
    }
    &.colorless:active {
      background-color: rgb(201, 191, 189);
    }
  }
</style>

<script lang="ts">
  import { resolve } from "$app/paths";
  import { SvelteMap } from "svelte/reactivity";

  let values = new SvelteMap([
    ["white", 0],
    ["blue", 0],
    ["black", 0],
    ["red", 0],
    ["green", 0],
    ["colorless", 0],
  ]);
</script>

{#each values as [name, value]}
  <div>
    <button class={name} onclick={() => values.set(name, value - 100)}>-100</button>
    <button class={name} onclick={() => values.set(name, value - 50)}>-50</button>
    <button class={name} onclick={() => values.set(name, value - 10)}>-10</button>
    <button class="padded {name}" onclick={() => values.set(name, value - 1)}>-1</button>
    <button class="danger {name}" onclick={() => values.set(name, 0)}>RESET</button>
    <button class="padded {name}" onclick={() => values.set(name, value + 1)}>+1</button>
    <button class={name} onclick={() => values.set(name, value + 10)}>+10</button>
    <button class={name} onclick={() => values.set(name, value + 50)}>+50</button>
    <button class={name} onclick={() => values.set(name, value + 100)}>+100</button>
    <img src={resolve(`/${name}.webp`)} alt="mana type icon">
    {value}
    {name}
  </div>
{/each}
