<template>
  <div class="badge-profile">
    <img :src="ProfileIcon" class="profile-img" />
    <div class="profile-text">
      <div class="name">Adrian Rus</div>
      <div class="role">Manager cont</div>
    </div>
    <div class="profile-arrow">⌄</div>
  </div>
</template>

<script setup>
  import ProfileIcon from '../assets/profile.svg'
</script>
