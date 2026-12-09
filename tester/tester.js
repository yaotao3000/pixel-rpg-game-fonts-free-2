'use strict';

const input = document.getElementById('wording');
const preview = document.getElementById('sample');
const status = document.getElementById('font-status');
const controls = ['family', 'size', 'line', 'palette'].map(id => document.getElementById(id));
const defaults = [input.value, ...controls.map(control => control.value)];

function render() {
  preview.textContent = input.value || 'Type to preview your text';
  for (const control of controls) preview.dataset[control.id] = control.value;
}

async function verifyFace() {
  const requested = controls[0].value;
  const family = requested === 'alder' ? 'Alder Test' : 'Wayfarer Test';
  const label = controls[0].selectedOptions[0].textContent;
  try {
    const loaded = await document.fonts.load(`32px "${family}"`);
    if (loaded.length !== 1 || loaded[0].status !== 'loaded') throw new Error('Font unavailable');
    if (controls[0].value === requested) status.textContent = `${label} loaded · 16 px base grid`;
  } catch (error) {
    if (controls[0].value === requested) status.textContent = `Unable to load ${label}. Check the extracted files and reload.`;
  }
}

input.addEventListener('input', render);
for (const control of controls) control.addEventListener('change', render);
controls[0].addEventListener('change', verifyFace);
document.getElementById('reset').addEventListener('click', () => {
  input.value = defaults[0];
  controls.forEach((control, index) => { control.value = defaults[index + 1]; });
  render();
  verifyFace();
  input.focus();
});
render();
verifyFace();
