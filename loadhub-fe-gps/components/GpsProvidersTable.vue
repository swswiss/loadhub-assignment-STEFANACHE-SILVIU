<template>
    <div class="border rounded-lg shadow bg-white">
      <div class="p-3 font-semibold text-gray-600">DENUMIRE PROVIDER GPS</div>
      <GpsProviderRow
        v-for="provider in providers"
        :key="provider.id"
        :provider="provider"
      />
      <div class="text-gray-400 p-3 text-sm">
        Afișare de la 1 la {{ providers.length }} din {{ providers.length }}
      </div>
    </div>
  </template>
  
  <script setup lang="ts">
  import GpsProviderRow from './GpsProviderRow.vue'
  import { ref } from 'vue'
  
  defineProps<{ providers: any[] }>()
  </script>
  