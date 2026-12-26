<template>
  <PageHeading title="数据统计" description="查看项目的关键指标、变化趋势和统计明细。"><ElDatePicker v-model="dateRange" type="daterange" range-separator="至" start-placeholder="开始日期" end-placeholder="结束日期" value-format="YYYY-MM-DD" :disabled="true" /></PageHeading>
  <section class="page-panel statistic-overview"><div class="statistic-title"><h2>统计概览</h2><ElTag type="info" size="small">待接入项目数据</ElTag></div><div class="statistic-placeholders"><div v-for="index in 4" :key="index"><span>待配置指标 {{ index }}</span><strong>—</strong><small>暂无统计数据</small></div></div></section>
  <div class="statistic-grid"><section class="page-panel"><h2>变化趋势</h2><ElEmpty description="暂未接入项目趋势数据" :image-size="90" /></section><section class="page-panel"><h2>分布统计</h2><ElEmpty description="暂未接入项目分布数据" :image-size="90" /></section></div>
  <section class="page-panel"><h2>统计明细</h2><ElEmpty description="接入项目指标后展示统计明细" :image-size="80" /></section>
</template>
<script setup lang="ts">
import { ref } from 'vue'; import PageHeading from '@/components/PageHeading.vue';
// 此页仅提供布局。项目接入时替换指标配置、查询接口和图表组件，不在底座生成业务数据。
const dateRange = ref<[string, string] | null>(null);
</script>
<style scoped>h2{font-size:15px;font-weight:500;margin:0}.statistic-title{display:flex;align-items:center;justify-content:space-between;gap:16px;margin-bottom:28px}.statistic-placeholders{display:grid;grid-template-columns:repeat(4,1fr);gap:28px}.statistic-placeholders>div{padding:0 22px;border-left:1px solid #edf0f4;display:flex;flex-direction:column;gap:15px}.statistic-placeholders>div:first-child{border:0;padding-left:0}.statistic-placeholders span{font-size:13px;color:#8290a4}.statistic-placeholders strong{font-size:28px;font-weight:400;color:#a7b3c4}.statistic-placeholders small{font-size:12px;color:#a3adbd}.statistic-grid{display:grid;grid-template-columns:1.5fr 1fr;gap:20px;margin:20px 0}.statistic-grid .page-panel{min-height:280px}@media(max-width:800px){.statistic-placeholders{grid-template-columns:repeat(2,1fr);gap:24px}.statistic-placeholders>div:nth-child(3){border:0;padding-left:0}.statistic-grid{grid-template-columns:1fr}.page-actions{max-width:150px}}</style>
