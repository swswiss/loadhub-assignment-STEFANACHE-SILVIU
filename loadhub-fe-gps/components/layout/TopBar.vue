<template>
  <div class="top-bar">
    <button
      class="toggle-menu"
      @click="$emit('toggle')"
      aria-label="Toggle menu"
    >
      ☰
    </button>

    <button class="btn-provider">
      + Adaugă provider
    </button>
  </div>
</template>

<script setup>
defineEmits(['toggle'])
</script>
