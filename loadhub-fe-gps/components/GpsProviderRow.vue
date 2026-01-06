<template>
    <div class="flex items-center justify-between p-3 border-b hover:bg-gray-50">
      <div class="flex items-center gap-2">
        <span
          :class="provider.status === 'connected' ? 'bg-green-500' : 'bg-red-500'"
          class="w-3 h-3 rounded-full"
        ></span>
        <span>{{ provider.gps_provider }}</span>
      </div>
      <div class="flex gap-2">
        <button class="bg-blue-600 text-white px-3 py-1 rounded text-sm">Lista Auto</button>
        <button class="bg-blue-600 text-white px-3 py-1 rounded text-sm">Editează</button>
        <button>
          <img src="/assets/icons/trash.svg" alt="Delete" class="w-4 h-4"/>
        </button>
      </div>
    </div>
  </template>
  
  <script setup lang="ts">
  defineProps<{ provider: any }>()
  </script>
  