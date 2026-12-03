Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268838;
	b=GIzkdc7/dgonYtUZDWr1GmrlqazWqLK4M3LWz62irXv/fjz3lEQKTdnFCAsL4htbcR0k
	 TxiGxq+TfkcbnbUkpfP5x5edopMU50yN4/OOz72Y+mrZfK23aCzySoGhWV9RxLl5et8ef
	 k52zq1PptUGOgO7UolRu/Hk4RkfwvbeeU7I46VahEjisPk3R9LO32+u+xDLomxdDFEFyw
	 B+GGWt4R2nIG1FRXHBHe6wouDW3ByEgFlUnHYbF91YKg2UxLNe5PZF8qOCrJS3TxXahuT
	 jy0iM9ewzLWIJ5LmR5jorgJVNzfmeFMF4SPS3JI+teG8wbAC17/1uZEdE1dMleWyDvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268838;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=S0XduXHhDWEtn6PXtCQU6ErvIexkwyl+wp9Cg72qyh8=;
	b=URfeso6vDx1gQvM481LaZ/9jvMwJsEBOzK/LBPEQTFik0/Y6+saQKO/07uFpYTNBvvAa
	 SZGRygqkQ3FZgnUIjosxqYVGBb0ZeUDUhQ5iTSc3+JbguuoOpJA30saHKQo7aUiD5WC4T
	 jbFjXeletLs0jJJzArZAnm0FrwE+8bB6Vl4ecmhmEUZPdBoppee+RIiUQvFK3lIfIb4UU
	 1LSlc2eDzismTqxF1DR/lDPL6s9nsmFvWoniT8J8DvAqk+0nIdUPNJCIX56dTeY28V8ZD
	 0PGTxm8XXyDOeiZbAbO6rRPOT9mvLlcB+8R50qr3zuT+QmBxxarLiExbOMD1tytWwhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F0TxqYwv;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC0D606A322;
	Thu,  3 Dec 2026 03:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC0D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F0TxqYwv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=S0
	XduXHhDWEtn6PXtCQU6ErvIexkwyl+wp9Cg72qyh8=; b=F0TxqYwvlBcYRTB1ED
	slUGfIgsERRdkMWG41FM2Q+Z62K86HkNw5bnnuxdZN3NmgtXBn0kEByiCfT7TPve
	yPQ6soTW4Bxr/rwmUsJTBJZj0UT33siwq0jsc5TVOgPpvplXbT+K4gk42FYjUNAw
	0DfvbZKidtuVfBxaHRPVL3cUY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBH1JcF4xBrzto_Jg--.16738S2;
	Thu, 03 Dec 2026 11:33:26 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4] lockd: serialize server host->h_rpcclnt across rebind, async submit, and shutdown
Date: Thu,  3 Dec 2026 11:33:23 +0800
Message-ID: <20261203033323.1669162-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgBH1JcF4xBrzto_Jg--.16738S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3tFW3KFW7GrWfJry5Ar1fZwb_yoW8Jr4UKo
	WS9a10vw4jq348Cryvyw1xJFyxuayDGrs7JrsxKr4DZFWxur4UZ34Uta9rAay2gF4rCw42
	q3yxX397Wa1DJFykn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUViL0UUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gfYKWsQ4weWygAA3b

lockd_down() -> lockd_down_net() calls nlm_shutdown_hosts_net(net) while
the lockd kthread is still running. nlm_shutdown_hosts_net() shuts down
and clears host->h_rpcclnt without holding host->h_mutex, racing with
server-side callers in the lockd kthread:
- nlmsvc_grant_blocked() calls nlm_rebind_host() without h_mutex,
  passing a freed or cleared h_rpcclnt to rpc_force_rebind().
- __nlm_async_call() drops h_mutex inside nlm_bind_host() before reading
  clnt->cl_procinfo and calling rpc_run_task(), so a concurrent shutdown
  can free clnt under it.
Also, after the walk, a server host in that net can still bind a new
h_rpcclnt that no later step shuts down.

Add a per-net nlmsvc_shutdown flag to struct lockd_net.
nlm_shutdown_hosts_net() sets it under nlm_host_mutex before the walk;
lockd_up_net() clears it before make_socks() and sets it again if
make_socks() fails. While it is set, nlmsvc_lookup_host() returns NULL
and the new nlm_bind_host_locked() refuses to bind a server host.

The walk now detaches h_rpcclnt under h_mutex and calls
rpc_shutdown_client() after dropping it. For server hosts,
__nlm_async_call() holds h_mutex across nlm_bind_host_locked() and
rpc_run_task(), so either the bind fails or the task is attached to the
client, holding its own rpc_clnt reference, before the walk detaches it
and calls rpc_shutdown_client(). A plain refcount_inc() pins the host
across that section, because rpc_run_task() may release the request and
its host reference before h_mutex is dropped; nlm_get_host() would
reset h_expires and let nlm_gc_hosts() skip the host.

Drop the redundant unlocked nlm_rebind_host() call in
nlmsvc_grant_blocked(), since the callback path proceeds to
nlm_async_call() -> __nlm_async_call() -> nlm_bind_host_locked(), which
now performs the server-side rebind under h_mutex, and assert h_mutex
for server hosts in nlm_rebind_host().

Found by LLM-assisted static analysis; the original rebind/shutdown race
was reproduced in QEMU+KASAN (slab-use-after-free in rpc_force_rebind()).
v4 was compile-tested on x86_64 only.

Fixes: 3b64739fb928 ("Lockd: shutdown NLM hosts in network namespace context")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v3 -> v4:
- Document the NULL return cases in nlmsvc_lookup_host()'s kernel-doc
  (Chuck Lever).
- Add kernel-doc comments on both nlm_bind_host_locked() and
  nlm_bind_host() documenting the h_mutex requirement, sleeping in
  rpc_create(), and the NULL return once nlm_shutdown_hosts_net() has
  started (Chuck Lever).
- Add a Context: note to nlm_rebind_host()'s kernel-doc and assert
  lockdep_assert_held(&host->h_mutex) when host->h_server is set
  (Chuck Lever).
- Drop the redundant nlm_rebind_host() call in nlmsvc_grant_blocked()
  and update its comment to point to nlm_bind_host_locked() (Chuck Lever).
- v3: https://lore.kernel.org/r/20261201030024.1523501-1-zihengw03@163.com

v2 -> v3:
- Replace the per-host h_shutdown flag and nlm_reopen_hosts_net() with a
  per-net nlmsvc_shutdown flag in struct lockd_net; the make_socks()
  error path in lockd_up_net() now only sets the flag again instead of
  calling nlm_shutdown_hosts_net() (Chuck Lever).
- Have nlmsvc_lookup_host() return NULL while the flag is set, so it can
  no longer find or create a server host in that net after the walk
  (window reported by Chuck Lever).
- Document nlmsvc_shutdown and update the h_mutex comment (Chuck Lever).
- Pin the host in __nlm_async_call() with refcount_inc() instead of
  nlm_get_host(), which reset h_expires and could make the shutdown GC
  skip the host (Sashiko AI review).
- v2: https://lore.kernel.org/r/20261130134320.1412254-1-zihengw03@163.com

v1 -> v2:
- Do not skip shutdown entries in nlmsvc_lookup_host(), add host->h_mutex
  serialization across async rpc_run_task(), and add Fixes/Cc: stable.

 fs/lockd/clntproc.c | 25 +++++++++++++++
 fs/lockd/host.c     | 76 +++++++++++++++++++++++++++++++++++++++------
 fs/lockd/lockd.h    |  3 +-
 fs/lockd/netns.h    |  1 +
 fs/lockd/svc.c      |  6 +++-
 fs/lockd/svclock.c  |  9 +++---
 6 files changed, 104 insertions(+), 16 deletions(-)

diff --git a/fs/lockd/clntproc.c b/fs/lockd/clntproc.c
index f8018bfe9..6485b547d 100644
--- a/fs/lockd/clntproc.c
+++ b/fs/lockd/clntproc.c
@@ -354,6 +354,31 @@ static struct rpc_task *__nlm_async_call(struct nlm_rqst *req, u32 proc, struct
 	dprintk("lockd: call procedure %d on %s (async)\n",
 			(int)proc, host->h_name);
 
+	if (host->h_server) {
+		struct rpc_task *task;
+
+		/* Serialize with the walk in nlm_shutdown_hosts_net() */
+		mutex_lock(&host->h_mutex);
+		clnt = nlm_bind_host_locked(host);
+		if (!clnt) {
+			mutex_unlock(&host->h_mutex);
+			goto out_err;
+		}
+		msg->rpc_proc = &clnt->cl_procinfo[proc];
+		task_setup_data.rpc_client = clnt;
+
+		/*
+		 * rpc_run_task() may release @req, and its host reference,
+		 * before h_mutex is dropped. Pin the host without touching
+		 * h_expires, which nlm_get_host() would push into the future.
+		 */
+		refcount_inc(&host->h_count);
+		task = rpc_run_task(&task_setup_data);
+		mutex_unlock(&host->h_mutex);
+		nlmsvc_release_host(host);
+		return task;
+	}
+
 	/* If we have no RPC client yet, create one. */
 	clnt = nlm_bind_host(host);
 	if (clnt == NULL)
diff --git a/fs/lockd/host.c b/fs/lockd/host.c
index d572cb275..9bc521f7a 100644
--- a/fs/lockd/host.c
+++ b/fs/lockd/host.c
@@ -346,6 +346,9 @@ EXPORT_SYMBOL_GPL(nlmclnt_shutdown_rpc_clnt);
  * NLM request.  If one doesn't already exist in the host cache, a
  * new handle is created and returned.
  *
+ * Returns NULL if lockd is shutting down in this network namespace,
+ * or if a new nlm_host cannot be allocated.
+ *
  * Before possibly creating a new nlm_host, construct a sockaddr
  * for a specific source address in case the local system has
  * multiple network addresses.  The family of the address in
@@ -381,6 +384,9 @@ struct nlm_host *nlmsvc_lookup_host(const struct svc_rqst *rqstp,
 
 	mutex_lock(&nlm_host_mutex);
 
+	if (READ_ONCE(ln->nlmsvc_shutdown))
+		goto out;
+
 	if (time_after_eq(jiffies, ln->next_gc))
 		nlm_gc_hosts(net);
 
@@ -449,19 +455,32 @@ void nlmsvc_release_host(struct nlm_host *host)
 	refcount_dec(&host->h_count);
 }
 
-/*
- * Create the NLM RPC client for an NLM peer
+/**
+ * nlm_bind_host_locked - Create or rebind the NLM RPC client for an NLM peer
+ * @host: NLM host handle for peer
+ *
+ * Context: Caller must hold @host->h_mutex. May sleep in rpc_create().
+ *
+ * Return: Pointer to the bound rpc_clnt, or %NULL if @host is a server
+ * host and nlm_shutdown_hosts_net() has started on its network namespace,
+ * or if rpc_create() fails.
  */
 struct rpc_clnt *
-nlm_bind_host(struct nlm_host *host)
+nlm_bind_host_locked(struct nlm_host *host)
 {
 	struct rpc_clnt	*clnt;
 
+	lockdep_assert_held(&host->h_mutex);
+
 	dprintk("lockd: nlm_bind_host %s (%s)\n",
 			host->h_name, host->h_addrbuf);
 
-	/* Lock host handle */
-	mutex_lock(&host->h_mutex);
+	if (host->h_server) {
+		struct lockd_net *ln = net_generic(host->net, lockd_net_id);
+
+		if (READ_ONCE(ln->nlmsvc_shutdown))
+			return NULL;
+	}
 
 	/* If we've already created an RPC client, check whether
 	 * RPC rebind is required
@@ -513,6 +532,29 @@ nlm_bind_host(struct nlm_host *host)
 		}
 	}
 
+	return clnt;
+}
+
+/**
+ * nlm_bind_host - Create or rebind the NLM RPC client for an NLM peer
+ * @host: NLM host handle for peer
+ *
+ * Acquires @host->h_mutex and calls nlm_bind_host_locked().
+ *
+ * Context: Process context. Acquires @host->h_mutex and may sleep in
+ * rpc_create().
+ *
+ * Return: Pointer to the bound rpc_clnt, or %NULL if @host is a server
+ * host and nlm_shutdown_hosts_net() has started on its network namespace,
+ * or if rpc_create() fails.
+ */
+struct rpc_clnt *
+nlm_bind_host(struct nlm_host *host)
+{
+	struct rpc_clnt	*clnt;
+
+	mutex_lock(&host->h_mutex);
+	clnt = nlm_bind_host_locked(host);
 	mutex_unlock(&host->h_mutex);
 	return clnt;
 }
@@ -524,10 +566,16 @@ nlm_bind_host(struct nlm_host *host)
  * This is not needed when using a connection-oriented protocol, such as TCP.
  * The existing autobind mechanism is sufficient to force a rebind when
  * required, e.g. on connection state transitions.
+ *
+ * Context: For a server host (@host->h_server is set), caller must hold
+ * @host->h_mutex. Client-side callers invoke this without @host->h_mutex.
  */
 void
 nlm_rebind_host(struct nlm_host *host)
 {
+	if (host->h_server)
+		lockdep_assert_held(&host->h_mutex);
+
 	if (host->h_proto != IPPROTO_UDP)
 		return;
 
@@ -646,17 +694,27 @@ nlm_shutdown_hosts_net(struct net *net)
 
 	mutex_lock(&nlm_host_mutex);
 
+	if (net) {
+		struct lockd_net *ln = net_generic(net, lockd_net_id);
+
+		WRITE_ONCE(ln->nlmsvc_shutdown, true);
+	}
+
 	/* First, make all hosts eligible for gc */
 	dprintk("lockd: nuking all hosts in net %x...\n",
 		net ? net->ns.inum : 0);
 	for_each_host(host, chain, nlm_server_hosts) {
+		struct rpc_clnt *clnt;
+
 		if (net && host->net != net)
 			continue;
 		host->h_expires = jiffies - 1;
-		if (host->h_rpcclnt) {
-			rpc_shutdown_client(host->h_rpcclnt);
-			host->h_rpcclnt = NULL;
-		}
+		mutex_lock(&host->h_mutex);
+		clnt = host->h_rpcclnt;
+		host->h_rpcclnt = NULL;
+		mutex_unlock(&host->h_mutex);
+		if (clnt)
+			rpc_shutdown_client(clnt);
 		nlmsvc_free_host_resources(host);
 	}
 
diff --git a/fs/lockd/lockd.h b/fs/lockd/lockd.h
index 14cc952fe..f6e1c664a 100644
--- a/fs/lockd/lockd.h
+++ b/fs/lockd/lockd.h
@@ -99,7 +99,7 @@ struct nlm_host {
 	u32			h_nsmstate;	/* true remote NSM state */
 	u32			h_pidcount;	/* Pseudopids */
 	refcount_t		h_count;	/* reference count */
-	struct mutex		h_mutex;	/* mutex for pmap binding */
+	struct mutex		h_mutex;	/* RPC binding, server h_rpcclnt */
 	unsigned long		h_nextrebind;	/* next portmap call */
 	unsigned long		h_expires;	/* eligible for GC */
 	struct list_head	h_lockowners;	/* Lockowners for the client */
@@ -287,6 +287,7 @@ struct nlm_host  *nlmsvc_lookup_host(const struct svc_rqst *rqstp,
 					const char *hostname,
 					const size_t hostname_len);
 void		  nlmsvc_release_host(struct nlm_host *);
+struct rpc_clnt *nlm_bind_host_locked(struct nlm_host *host);
 struct rpc_clnt * nlm_bind_host(struct nlm_host *);
 void		  nlm_rebind_host(struct nlm_host *);
 struct nlm_host * nlm_get_host(struct nlm_host *);
diff --git a/fs/lockd/netns.h b/fs/lockd/netns.h
index 88e8e2a97..4dd1dfc73 100644
--- a/fs/lockd/netns.h
+++ b/fs/lockd/netns.h
@@ -8,6 +8,7 @@
 
 struct lockd_net {
 	unsigned int nlmsvc_users;
+	bool nlmsvc_shutdown;	/* refuse server host lookup and bind */
 	unsigned long next_gc;
 	unsigned long nrhosts;
 	u32 gracetime;
diff --git a/fs/lockd/svc.c b/fs/lockd/svc.c
index f0e1a58c9..616ef9d25 100644
--- a/fs/lockd/svc.c
+++ b/fs/lockd/svc.c
@@ -231,13 +231,17 @@ static int lockd_up_net(struct svc_serv *serv, struct net *net,
 	if (error)
 		goto err_bind;
 
+	WRITE_ONCE(ln->nlmsvc_shutdown, false);
+
 	error = make_socks(serv, net, cred);
 	if (error < 0)
-		goto err_bind;
+		goto err_socks;
 	set_grace_period(net);
 	dprintk("%s: per-net data created; net=%x\n", __func__, net->ns.inum);
 	return 0;
 
+err_socks:
+	WRITE_ONCE(ln->nlmsvc_shutdown, true);
 err_bind:
 	ln->nlmsvc_users--;
 	return error;
diff --git a/fs/lockd/svclock.c b/fs/lockd/svclock.c
index 495eacb32..37216bc9c 100644
--- a/fs/lockd/svclock.c
+++ b/fs/lockd/svclock.c
@@ -832,12 +832,11 @@ nlmsvc_grant_blocked(struct nlm_block *block)
 	nlmsvc_unlink_block(block);
 
 	/* If b_granted is true this means we've been here before.
-	 * Just retry the grant callback, possibly refreshing the RPC
-	 * binding */
-	if (block->b_granted) {
-		nlm_rebind_host(block->b_host);
+	 * Just retry the grant callback; nlm_bind_host_locked() will
+	 * refresh the RPC binding if needed.
+	 */
+	if (block->b_granted)
 		goto callback;
-	}
 
 	/* Try the lock operation again */
 	/* vfs_lock_file() can mangle fl_start and fl_end, but we need

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

