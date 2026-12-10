(()=>{
  const reduce=matchMedia('(prefers-reduced-motion: reduce)').matches;
  document.querySelectorAll('[data-nav-toggle]').forEach(button=>button.addEventListener('click',()=>{
    const nav=button.closest('.nav');
    const open=nav.classList.toggle('is-open');
    button.setAttribute('aria-expanded',String(open));
  }));
  document.querySelectorAll('.nav .links a').forEach(link=>link.addEventListener('click',()=>{
    const nav=link.closest('.nav');
    if(nav){nav.classList.remove('is-open');nav.querySelector('[data-nav-toggle]')?.setAttribute('aria-expanded','false')}
  }));
  const reveal=els=>els.forEach(el=>el.classList.add('is-visible'));
  const revealEls=[...document.querySelectorAll('[data-reveal]')];
  if(reduce||!('IntersectionObserver'in window)) reveal(revealEls);
  else{
    const io=new IntersectionObserver(entries=>entries.forEach(entry=>{if(entry.isIntersecting){entry.target.classList.add('is-visible');io.unobserve(entry.target)}}),{threshold:.12});
    revealEls.forEach(el=>io.observe(el));
  }
  document.querySelectorAll('[data-tabs]').forEach(group=>{
    const buttons=[...group.querySelectorAll('[data-tab]')];
    const panels=[...group.querySelectorAll('[data-panel]')];
    buttons.forEach(button=>button.addEventListener('click',()=>{
      const id=button.dataset.tab;
      buttons.forEach(item=>item.setAttribute('aria-selected',String(item===button)));
      panels.forEach(panel=>panel.hidden=panel.dataset.panel!==id);
    }));
  });
  const closeDialog=dialog=>{dialog.classList.remove('open');setTimeout(()=>dialog.open&&dialog.close(),reduce?0:220)};
  document.querySelectorAll('[data-open]').forEach(button=>button.addEventListener('click',()=>{
    const dialog=document.getElementById(button.dataset.open);
    if(dialog){dialog.showModal();requestAnimationFrame(()=>dialog.classList.add('open'))}
  }));
  document.querySelectorAll('dialog').forEach(dialog=>{
    dialog.querySelectorAll('[data-close]').forEach(button=>button.addEventListener('click',()=>closeDialog(dialog)));
    dialog.addEventListener('click',event=>{if(event.target===dialog)closeDialog(dialog)});
    dialog.addEventListener('cancel',event=>{event.preventDefault();closeDialog(dialog)});
  });
  document.querySelectorAll('[data-demo-form]').forEach(form=>form.addEventListener('submit',event=>{
    event.preventDefault();
    const note=form.querySelector('.form-note');
    if(note)note.textContent=form.dataset.success||'Talebiniz alındı. Bu örnek form veri göndermez.';
  }));
  document.querySelectorAll('[data-filter]').forEach(button=>button.addEventListener('click',()=>{
    const group=button.closest('[data-filter-group]');
    const value=button.dataset.filter;
    group.querySelectorAll('[data-filter]').forEach(item=>item.setAttribute('aria-pressed',String(item===button)));
    document.querySelectorAll(`[data-filter-scope="${group.dataset.filterGroup}"] [data-filter-item]`).forEach(item=>item.hidden=value!=='all'&&!item.dataset.filterItem.split(' ').includes(value));
  }));
  document.querySelectorAll('input[type="range"][data-output]').forEach(input=>{
    const output=document.getElementById(input.dataset.output);
    const render=()=>{if(output)output.textContent=(input.dataset.prefix||'')+Number(input.value).toLocaleString('tr-TR')+(input.dataset.suffix||'')};
    input.addEventListener('input',render);render();
  });
  document.querySelectorAll('[data-countdown]').forEach(node=>{
    const target=new Date(node.dataset.countdown).getTime();
    const render=()=>{
      const diff=Math.max(0,target-Date.now());
      const d=Math.floor(diff/864e5),h=Math.floor(diff/36e5)%24,m=Math.floor(diff/6e4)%60;
      node.innerHTML=`<b>${d}</b><span>gün</span><b>${String(h).padStart(2,'0')}</b><span>saat</span><b>${String(m).padStart(2,'0')}</b><span>dk</span>`;
    };render();setInterval(render,60000);
  });
})();
