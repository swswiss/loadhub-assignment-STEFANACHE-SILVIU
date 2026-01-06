<template>
  <div class="tabs-card">
    <div class="tab-bar">
      <div
        v-for="tab in tabs"
        :key="tab.label"
        class="tab-item"
        :class="{ active: modelValue === tab.label }"
        @click="$emit('update:modelValue', tab.label)"
      >
        <img :src="icons[tab.icon]" class="tab-icon" />
        <span>{{ tab.label }}</span>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useIcons } from '../composables/useIcons'

defineProps({
  tabs: Array,
  modelValue: String
})

const icons = useIcons()
</script>
