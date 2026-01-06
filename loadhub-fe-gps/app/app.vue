<template>
  <div class="container">
    <!-- Sidebar -->
    <aside class="sidebar" :class="{ open: sidebarOpen }">
      <div class="logo">
        <img :src="LogoDark" alt="LOADHUB" class="logo-img" />
      </div>
      
      <nav>
        <ul>
          <li v-for="item in menu" :key="item.label" class="menu-item">
            <img
              :src="icons[item.icon]"
              :alt="item.label"
              class="menu-icon"
            />
            <span>{{ item.label }}</span>
            <span
              v-if="item.label === 'Conturi șoferi'"
              class="badge"
            >
              10
            </span>
          </li>
        </ul>
      </nav>
      <div class="badge-profile">
        <img :src="ProfileIcon" alt="User" class="profile-img" />
        <div class="profile-text">
          <div class="name">Adrian Rus</div>
          <div class="role">Manager cont</div>
        </div>
        <div class="profile-arrow">⌄</div>
      </div>
    </aside>

    <!-- Main content -->
    <main class="main-content">
      <div class="top-bar">
        <button class="toggle-menu" @click="sidebarOpen = !sidebarOpen">☰</button>
        <button class="btn-provider">+ Adaugă provider</button>
      </div>
      
      <div class="tabs-card">
        <div class="tab-bar">
          <div
            v-for="tab in tabs"
            :key="tab.label"
            class="tab-item"
            :class="{ active: tab.label === activeTab }"
            @click="activeTab = tab.label"
          >
            <img
              :src="icons[tab.icon]"
              :alt="tab.label"
              class="tab-icon"
            />
            <span>{{ tab.label }}</span>
          </div>
        </div>
      </div>



      <div class="integrations">
        <h3>Integrări</h3>
        <button class="btn-provider mobile-only">
          + Adaugă provider
        </button>
        <div class="denumire-provider">DENUMIRE PROVIDER GPS</div>
        <div class="integration-item" v-for="provider in providers" :key="provider.id">
          <div class="status" :class="provider.status"></div>
          <div class="name">{{ provider.gps_provider }}</div>
          <div class="actions">
            <button class="btn small">Lista Auto</button>
            <button class="btn small margin edit-btn">
              <img :src="icons.plus" alt="Editează" class="edit-icon" />
              <span class="edit-text">Editează</span>
            </button>
            <button class="btn trash">
              <img
                :src="icons.bin"
                alt="Șterge"
                class="trash-icon"
              />
            </button>

          </div>
        </div>
      </div>
    </main>
  </div>
</template>


<script setup>
  import { ref } from 'vue';
  import providers from '../data/gpsProviders.json';
  import '../assets/css/app.css'
  import LogoDark from '../assets/logo-dark.svg'
  import ProfileIcon from '../assets/profile.svg'

  const sidebarOpen = ref(false);
  const iconModules = import.meta.glob('../assets/*.svg', {
    eager: true,
    import: 'default'
  })

  const icons = Object.fromEntries(
    Object.entries(iconModules).map(([path, mod]) => {
      const name = path.split('/').pop().replace('.svg', '')
      return [name, mod]
    })
  )

  const menu = [
    { label: 'Acasă', icon: 'home' },
    { label: 'Monitorizare GPS', icon: 'gps' },
    { label: 'Gestiune UIT', icon: 'uit' },
    { label: 'UIT Transportator', icon: 'truck' },
    { label: 'Nomenclator', icon: 'folder' },
    { label: 'Tutoriale', icon: 'video-tutorials' },
    { label: 'Conturi șoferi', icon: 'steering-wheel' }
  ]
  const tabs = [
    { label: 'Setari cont', icon: 'settings' },
    { label: 'Abonamente și facturi', icon: 'note' },
    { label: 'Setari token ANAF', icon: 'anaf' },
    { label: 'Integrari', icon: 'integration' },
    { label: 'Membrii echipei', icon: 'team' },
    { label: 'Istoric Actiuni', icon: 'history' }
  ]

  const activeTab = ref('Integrari')
</script>