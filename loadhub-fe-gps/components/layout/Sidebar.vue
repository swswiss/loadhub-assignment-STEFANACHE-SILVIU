<template>
  <aside class="sidebar" :class="{ open }">
    <div class="logo">
      <img :src="LogoDark" alt="LOADHUB" class="logo-img" />
    </div>

    <nav>
      <ul>
        <li v-for="item in menu" :key="item.label" class="menu-item">
          <img :src="icons[item.icon]" class="menu-icon" />
          <span>{{ item.label }}</span>
          <span v-if="item.label === 'Conturi șoferi'" class="badge">10</span>
        </li>
      </ul>
    </nav>

    <ProfileBadge />
  </aside>
</template>

<script setup>
import LogoDark from '../assets/logo-dark.svg'
import ProfileBadge from '../components/common/ProfileBadge.vue'
import { useIcons } from '../composables/useIcons'

defineProps({ open: Boolean })

const icons = useIcons()

const menu = [
  { label: 'Acasă', icon: 'home' },
  { label: 'Monitorizare GPS', icon: 'gps' },
  { label: 'Gestiune UIT', icon: 'uit' },
  { label: 'UIT Transportator', icon: 'truck' },
  { label: 'Nomenclator', icon: 'folder' },
  { label: 'Tutoriale', icon: 'video-tutorials' },
  { label: 'Conturi șoferi', icon: 'steering-wheel' }
]
</script>
