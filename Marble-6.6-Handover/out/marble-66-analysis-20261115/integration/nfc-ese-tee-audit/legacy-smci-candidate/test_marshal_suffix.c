static void reset(int fc,int fa){copies=allocations=reserves=unreserves=installs=frees=cbrefs=files_created=0;fail_copy=fc;fail_allocation=fa;}
static int32_t local_handle(unsigned server,unsigned obj){return (int32_t)(0x80000000U|(obj<<16)|server);}
static void one(unsigned stride,int fc,int fa,bool commit){
 unsigned char tzbuf[256]={0},userbuf[1024];memset(userbuf,0xa5,sizeof(userbuf));
 struct smcinvoke_tzcb_req*r=(void*)tzbuf;
 r->hdr.tzhandle=local_handle(16,2);r->hdr.op=42;r->hdr.counts=1|(1<<4)|(5<<8);
 r->args[0].b.offset=160;r->args[0].b.size=3;memcpy(tzbuf+160,"abc",3);
 r->args[1].b.size=7;r->args[2].handle=5;r->args[3].handle=6;
 r->args[4].handle=local_handle(1,4);r->args[5].handle=local_handle(16,3);r->args[6].handle=0;
 struct smcinvoke_cb_txn tx={r,sizeof(tzbuf),123};
 struct smcinvoke_accept req={.argsize=stride,.buf_len=sizeof(userbuf)-32,.buf_addr=(uintptr_t)(userbuf+16)};
 struct smci_pending_handles pending={0};reset(fc,fa);
 int ret=marshal_in_tzcb_req(&tx,&req,16,&pending);
 for(unsigned i=0;i<16;i++)assert(userbuf[i]==0xa5&&userbuf[sizeof(userbuf)-1-i]==0xa5);
 if(!ret){union smcinvoke_arg arg={0};assert(req.txn_id==123&&(int32_t)req.cbobj_id==-4&&req.op==42);if(stride==16)assert(req.cbobj_id==-4);assert(!smci_get_cb_arg(&arg,&req,0,false));assert(arg.b.size==3&&!memcmp((void*)(uintptr_t)arg.b.addr,"abc",3));assert(!smci_get_cb_arg(&arg,&req,4,true)&&arg.o.fd==77);assert(!smci_get_cb_arg(&arg,&req,5,true)&&arg.o.fd==-5);assert(!smci_get_cb_arg(&arg,&req,6,true)&&arg.o.fd==-1);assert(pending.nr_fds==2&&pending.nr_cbrefs==2&&!installs);}
 smci_pending_finish(&pending,!ret&&commit);smci_pending_finish(&pending,false);
 assert(reserves==unreserves+installs&&files_created==frees+installs);
 if(ret||!commit)assert(!installs&&!cbrefs);else assert(installs==2&&cbrefs==2);
}
static void invoke_one(int fail,bool commit){
 unsigned char wire[256]={0};union smcinvoke_tz_args*a=(void*)(wire+sizeof(struct smcinvoke_msg_hdr));
 struct smcinvoke_cmd_req req={.counts=5<<12};union smcinvoke_arg args[5]={0};
 a[0].handle=5;a[1].handle=6;a[2].handle=local_handle(1,4);a[3].handle=local_handle(16,3);a[4].handle=0;
 struct smci_pending_handles pending={0};reset(0,fail);
 int ret=marshal_out_invoke_req(wire,sizeof(wire),&req,args,SMCINVOKE_OBJ_TYPE_TZ_OBJ,&pending);
 if(!ret){assert(args[0].o.fd==100&&args[1].o.fd==101&&args[2].o.fd==77&&args[3].o.fd==-5&&args[4].o.fd==-1);assert(pending.nr_fds==2&&pending.nr_cbrefs==1&&!installs);}
 smci_pending_finish(&pending,!ret&&commit);smci_pending_finish(&pending,false);
 assert(reserves==unreserves+installs&&files_created==frees+installs);
 if(ret||!commit)assert(!installs&&!cbrefs);else assert(installs==2&&cbrefs==1);
}
static void native_success(void){
 unsigned char wire[256]={0},user[256]={0};struct smcinvoke_tzcb_req*r=(void*)wire;
 r->hdr.tzhandle=local_handle(16,2);r->hdr.counts=1<<8;r->args[0].handle=5;
 struct smcinvoke_cb_txn tx={r,sizeof(wire),11};struct smcinvoke_accept req={.argsize=24,.buf_len=sizeof(user),.buf_addr=(uintptr_t)user};
 reset(0,0);assert(!marshal_in_tzcb_req(&tx,&req,16,NULL)&&installs==1&&cbrefs==1&&reserves==1&&!unreserves&&!frees);
 memset(wire,0,sizeof(wire));union smcinvoke_tz_args*a=(void*)(wire+sizeof(struct smcinvoke_msg_hdr));a[0].handle=5;
 struct smcinvoke_cmd_req invoke={.counts=1<<12};union smcinvoke_arg arg={0};reset(0,0);
 assert(!marshal_out_invoke_req(wire,sizeof(wire),&invoke,&arg,SMCINVOKE_OBJ_TYPE_TZ_OBJ,NULL)&&installs==1&&arg.o.fd==100);
}
int main(void){
 for(unsigned stride=16;stride<=24;stride+=8){
  one(stride,0,0,true);one(stride,0,0,false);
  /* Eight argument/data copy sites; six allocation sites for two remote FDs. */
  for(int fail=1;fail<=8;fail++)one(stride,fail,0,false);
  for(int fail=1;fail<=6;fail++)one(stride,0,fail,false);
  unsigned char tzbuf[64]={0};struct smcinvoke_tzcb_req*r=(void*)tzbuf;r->hdr.tzhandle=local_handle(16,2);r->hdr.counts=1<<8;r->args[0].handle=5;
  struct smcinvoke_cb_txn tx={r,sizeof(tzbuf),9};struct smcinvoke_accept req={.argsize=stride,.buf_len=stride-1,.buf_addr=100};struct smci_pending_handles pending={0};reset(0,0);assert(marshal_in_tzcb_req(&tx,&req,16,&pending)==-EINVAL&&!allocations&&!cbrefs);
  req.buf_len=stride;req.buf_addr=UINT64_MAX-stride+1;assert(marshal_in_tzcb_req(&tx,&req,16,&pending)==-EINVAL&&!allocations&&!cbrefs);
 }
 invoke_one(0,true);invoke_one(0,false);for(int i=1;i<=6;i++)invoke_one(i,false);
 native_success();
 puts("EXACT_CALLBACK_AND_INVOKE_MARSHALLERS_LEGACY_FAULT_ROLLBACK_BORROWED_FD_NATIVE_SUCCESS_CANARIES_PASS");return 0;
}
