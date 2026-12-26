import {config} from './cms-config.js';
export async function connect(){
 if(!config.url||!config.publishableKey) throw new Error('CMS is not configured yet.');
 const url=new URL(config.url);
 if(url.protocol!=='https:') throw new Error('HTTPS required.');
 const {createClient}=await import('https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.49.4/+esm');
 return createClient(url.href,config.publishableKey);
}