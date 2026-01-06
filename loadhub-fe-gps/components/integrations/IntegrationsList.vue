<template>
  <div class="integrations">
    <h3>Integrări</h3>

    <button class="btn-provider mobile-only">
      + Adaugă provider
    </button>

    <div class="denumire-provider">DENUMIRE PROVIDER GPS</div>

    <div
      v-for="provider in providers"
      :key="provider.id"
      class="integration-item"
    >
      <div class="status" :class="provider.status"></div>
      <div class="name">{{ provider.gps_provider }}</div>

      <div class="actions">
        <button class="btn small">Lista Auto</button>

        <button class="btn small edit-btn">
          <img :src="icons.plus" class="edit-icon" />
          <span class="edit-text">Editează</span>
        </button>

        <button class="btn trash">
          <img :src="icons.bin" class="trash-icon" />
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useIcons } from '../composables/useIcons'

defineProps({ providers: Array })
const icons = useIcons()
</script>
