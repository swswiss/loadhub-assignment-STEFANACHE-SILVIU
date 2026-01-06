<template>
  <div class="container">
    <Sidebar :open="sidebarOpen" />

    <main class="main-content">
      <TopBar @toggle="sidebarOpen = !sidebarOpen" />

      <TabsBar
        :tabs="tabs"
        v-model="activeTab"
      />

      <IntegrationsList :providers="providers" />
    </main>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import providers from '../data/gpsProviders.json'
import '../assets/css/app.css'

import Sidebar from '../components/layout/Sidebar.vue'
import TopBar from '../components/layout/TopBar.vue'
import TabsBar from '../components/layout/TabsBar.vue'
import IntegrationsList from '../components/integrations/IntegrationsList.vue'

const sidebarOpen = ref(false)
const activeTab = ref('Integrari')

const tabs = [
  { label: 'Setari cont', icon: 'settings' },
  { label: 'Abonamente și facturi', icon: 'note' },
  { label: 'Setari token ANAF', icon: 'anaf' },
  { label: 'Integrari', icon: 'integration' },
  { label: 'Membrii echipei', icon: 'team' },
  { label: 'Istoric Actiuni', icon: 'history' }
]
</script>
