static void reset(void){assert(!module_refs&&list_empty(&smci_remote_ready)&&list_empty(&smci_remote_quarantine));copies=allocations=reserves=unreserves=installs=frees=cbrefs=files_created=0;fail_copy=fail_allocation=shm_calls=shm_fail=smc_calls=backend_ret=backend_result=0;backend_ack=true;memset(secure_refs,0,sizeof(secure_refs));memset(secure_releases,0,sizeof(secure_releases));memset(installed_files,0,sizeof(installed_files));}
static int32_t local_handle(unsigned server,unsigned obj){return (int32_t)(0x80000000U|(obj<<16)|server);}
static void close_installed(void){for(unsigned i=0;i<16;i++)if(installed_files[i]){fput(installed_files[i]);installed_files[i]=NULL;}}
static void complete(struct smci_pending_handles*p,int ret,bool commit){smci_pending_finish(p,!ret&&commit);smci_pending_finish(p,false);assert(reserves==unreserves+installs&&files_created==frees+installs);if(ret||!commit)assert(!installs&&!cbrefs);close_installed();smci_remote_worker(NULL);assert(!secure_refs[5]&&secure_releases[5]==2&&!module_refs);cbrefs=0;}
static void callback(unsigned stride,int fc,int fa,bool commit,int bad_extent){
 reset();struct smci_pending_handles p={0};assert(!smci_pending_reserve_owners(&p,15));allocations=0;fail_allocation=fa;fail_copy=fc;secure_refs[5]=2;
 unsigned char tzbuf[256]={0},userbuf[1024];memset(userbuf,0xa5,sizeof(userbuf));struct smcinvoke_tzcb_req*r=(void*)tzbuf;
 r->hdr.tzhandle=local_handle(16,2);r->hdr.op=42;r->hdr.counts=1|(1<<4)|(5<<8);r->args[0].b.offset=160;r->args[0].b.size=3;memcpy(tzbuf+160,"abc",3);r->args[1].b.size=7;r->args[2].handle=r->args[3].handle=5;r->args[4].handle=local_handle(1,4);r->args[5].handle=local_handle(16,3);r->args[6].handle=0;
 struct smcinvoke_cb_txn tx={r,sizeof(tzbuf),123};struct smcinvoke_accept req={.argsize=stride,.buf_len=sizeof(userbuf)-32,.buf_addr=(uintptr_t)(userbuf+16)};
 if(bad_extent==1)req.buf_len=stride-1;if(bad_extent==2){req.buf_addr=UINT64_MAX-16;req.buf_len=32;}
 int ret=marshal_in_tzcb_req(&tx,&req,16,&p);
 for(unsigned i=0;i<16;i++)assert(userbuf[i]==0xa5&&userbuf[sizeof(userbuf)-1-i]==0xa5);
 if(bad_extent)assert(ret==-EINVAL&&!allocations&&!cbrefs);
 if(!ret){union smcinvoke_arg arg={0};assert(req.txn_id==123&&(int32_t)req.cbobj_id==-4&&req.op==42);if(stride==16)assert(req.cbobj_id==-4);assert(!smci_get_cb_arg(&arg,&req,0,false)&&arg.b.size==3&&!memcmp((void*)(uintptr_t)arg.b.addr,"abc",3));assert(!smci_get_cb_arg(&arg,&req,4,true)&&arg.o.fd==77);assert(p.nr_fds==2&&p.nr_cbrefs==2&&!installs);}
 complete(&p,ret,commit);
}
static void invoke(int fc,int fa,bool commit){
 reset();struct smci_pending_handles p={0};assert(!smci_pending_reserve_owners(&p,5));allocations=0;fail_allocation=fa;fail_copy=fc;secure_refs[5]=2;
 unsigned char wire[256]={0},bo[8]={0};struct smcinvoke_cmd_req req={.counts=(1<<4)|(5<<12)};union smcinvoke_tz_args*a=(void*)(wire+sizeof(struct smcinvoke_msg_hdr));a[0].b.offset=128;a[0].b.size=3;memcpy(wire+128,"abc",3);a[1].handle=a[2].handle=5;a[3].handle=local_handle(1,4);a[4].handle=local_handle(16,3);a[5].handle=0;
 union smcinvoke_arg args[6]={0};args[0].b.addr=(uintptr_t)bo;
 int ret=marshal_out_invoke_req(wire,sizeof(wire),&req,args,0,&p);
 if(!ret)assert(!memcmp(bo,"abc",3)&&args[3].o.fd==77&&args[4].o.fd==-5&&args[5].o.fd==-1&&p.nr_fds==2&&!installs);
 complete(&p,ret,commit);
}
static void worker_faults(void){
 for(int mode=0;mode<7;mode++){
  reset();struct smci_pending_handles p={0};assert(!smci_pending_reserve_owners(&p,2));smci_owner_adopt(&p,0,5,0);smci_owner_adopt(&p,1,5,0);secure_refs[5]=2;smci_pending_finish(&p,false);
  if(mode<2)shm_fail=mode+1;
  if(mode==2){backend_ret=-EBUSY;backend_ack=false;}
  if(mode==3){backend_ret=-EIO;backend_ack=true;}
  if(mode==4)backend_result=-1;
  if(mode==5)backend_ack=false;
  if(mode==6)backend_ret=-EBUSY;
  smci_remote_worker(NULL);assert(secure_refs[5]==2&&module_refs==2&&!secure_releases[5]);
  if(mode<2){assert(!list_empty(&smci_remote_ready)&&list_empty(&smci_remote_quarantine));shm_fail=backend_ret=0;backend_ack=true;smci_remote_worker(NULL);assert(!secure_refs[5]&&secure_releases[5]==2&&!module_refs);}
  else {assert(list_empty(&smci_remote_ready)&&!list_empty(&smci_remote_quarantine));int oldcalls=smc_calls;smci_remote_worker(NULL);assert(smc_calls==oldcalls&&module_refs==2);/* Harness-only external-resolution teardown; production retains quarantine. */while(!list_empty(&smci_remote_quarantine)){struct smci_remote_owner*o=list_first_entry(&smci_remote_quarantine,struct smci_remote_owner,list);list_del_init(&o->list);secure_refs[o->handle]--;smci_owner_free(o);}}
 }
}
static void*producer(void*v){smci_pending_finish_owners(v);return NULL;}
static void native_success(void){
 reset();unsigned char wire[256]={0},user[256]={0};struct smcinvoke_tzcb_req*r=(void*)wire;r->hdr.tzhandle=local_handle(16,2);r->hdr.counts=1<<8;r->args[0].handle=5;
 struct smcinvoke_cb_txn tx={r,sizeof(wire),11};struct smcinvoke_accept req={.argsize=24,.buf_len=sizeof(user),.buf_addr=(uintptr_t)user};
 assert(!marshal_in_tzcb_req(&tx,&req,16,NULL)&&installs==1&&cbrefs==1&&!module_refs&&!installed_files[0]->cxt->remote_owner);close_installed();cbrefs=0;
 reset();memset(wire,0,sizeof(wire));union smcinvoke_tz_args*a=(void*)(wire+sizeof(struct smcinvoke_msg_hdr));a[0].handle=5;struct smcinvoke_cmd_req invoke_req={.counts=1<<12};union smcinvoke_arg arg={0};
 assert(!marshal_out_invoke_req(wire,sizeof(wire),&invoke_req,&arg,0,NULL)&&installs==1&&arg.o.fd==100&&!module_refs&&!installed_files[0]->cxt->remote_owner);close_installed();
}
static void deferred_close(void){
 reset();struct smci_pending_handles p={0};assert(!smci_pending_reserve_owners(&p,2));secure_refs[5]=2;
 for(unsigned i=0;i<2;i++){smci_owner_adopt(&p,i,5,0);p.active_owner=i;int fd;assert(!get_fd_for_obj_pending(0,5,&fd,&p));}
 defer_fput=true;smci_pending_finish(&p,false);assert(nr_deferred==2&&module_refs==2&&list_empty(&smci_remote_ready));smci_remote_worker(NULL);assert(secure_refs[5]==2);
 defer_fput=false;while(nr_deferred)release_file(deferred_files[--nr_deferred]);smci_remote_worker(NULL);assert(!module_refs&&!secure_refs[5]&&secure_releases[5]==2);
}
static void capacity(void){
 reset();struct smci_pending_handles p[256]={0},extra={0};for(unsigned i=0;i<256;i++)assert(!smci_pending_reserve_owners(&p[i],16));
 assert(module_refs==4096&&smci_remote_owner_count==4096);assert(smci_pending_reserve_owners(&extra,1)==-ENOMEM&&module_refs==4096&&smci_remote_owner_count==4096);assert(smci_pending_reserve_owners(&extra,15)==-ENOMEM&&module_refs==4096&&smci_remote_owner_count==4096);/* ACCEPT preflight is backpressured too; no claim of cleanup liveness at cap. */
 for(unsigned i=0;i<256;i++)smci_pending_finish(&p[i],false);assert(!module_refs&&!smci_remote_owner_count);
}
static void concurrency(void){
 reset();struct smci_pending_handles p[4]={0};pthread_t threads[4];secure_refs[5]=60;
 for(int i=0;i<4;i++){assert(!smci_pending_reserve_owners(&p[i],15));for(unsigned j=0;j<15;j++)smci_owner_adopt(&p[i],j,5,0);}
 for(int i=0;i<4;i++)assert(!pthread_create(&threads[i],NULL,producer,&p[i]));
 smci_remote_worker(NULL);for(int i=0;i<4;i++)assert(!pthread_join(threads[i],NULL));smci_remote_worker(NULL);
 assert(!module_refs&&!secure_refs[5]&&secure_releases[5]==60&&list_empty(&smci_remote_ready));
}
int main(void){
 for(int f=1;f<=15;f++){reset();struct smci_pending_handles p={0};fail_allocation=f;assert(smci_pending_reserve_owners(&p,15)==-ENOMEM&&!module_refs&&!p.nr_owners&&!smc_calls);}
 for(unsigned stride=16;stride<=24;stride+=8){callback(stride,0,0,true,0);callback(stride,0,0,false,0);for(int f=1;f<=8;f++)callback(stride,f,0,false,0);for(int f=1;f<=6;f++)callback(stride,0,f,false,0);callback(stride,0,0,false,1);callback(stride,0,0,false,2);}
 invoke(0,0,true);invoke(0,0,false);invoke(1,0,false);for(int f=1;f<=6;f++)invoke(0,f,false);
 worker_faults();native_success();deferred_close();capacity();for(int i=0;i<200;i++)concurrency();
 puts("EXACT_MARSHALLERS_OWNER_WORKER_DUPLICATE_REFS_COPY_ALLOC_SHM_FAILURES_QUARANTINE_DEFERRED_FPUT_CAP4096_200_PTHREAD_RUNS_PASS");return 0;
}
