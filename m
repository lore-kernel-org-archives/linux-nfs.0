Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046250;
	b=oL9oZYikeAmuceyhgcjz9DYzxWT50IDdTfOjEXwvrD9UQ8RJBKXH3EisF5FW0N+09ZI7
	 cW7AWxWQ/ix60FFO1bGMystswcg6AzZarPo7t6FRoo0IA1T+AZjt/JIPk/TEonuSAb9xD
	 CaOVVFNxn1gg5J8xbwWI3YuRT3mDoWtJbqeyoZJ3nfYmyS9yLTt9vlJJcBxD8j5GZZ+VB
	 efIktXQt+pBPPHkX5oJ+BavtY7llmGZ3ZNdkVao4/4S4XihE4nV04NQezkLDVttLDQQ6B
	 GAyJ6N0MJk6r588waU+lrletoF1nK+1gkCEnK2KY/PAYpaPtU2aQoD20BVinz2f93wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046250;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zRIcG1mzGzwoR01F8mrxU/WoS6PcLjmcfpEjbCN7PCg=;
	b=XV+Aciwb/51BCk6t6eLQm1GLGPR/pitOKlLAKmP3i0l//kmDEEMBqzPCDPa9XKpXNL25
	 0/GM4ekK1lXyQFs4pJQINYxRySQKWhYpGtOceKOyRN6Wz2hhnfJjhehh3sC8X0qi9DA9E
	 aALbGBWdxvLfBf9thgdbMNXQrAMI8SeC/hHAAD06bPiZzl9hKBt7LXnVolWkleeirpkRL
	 9uJNOf0cvqHrsJcacmcNu8kYkX/uHtKIXsrEFzxtW123YiW9QHDnxzqqSvd9QX+x2UOk8
	 ncaisx38BqHYb48Vb4g5kYEFdJdU+Dq8v6SY7n2CMTW3vHOriprmduKLpRzHFykksdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W6EFVjqu;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93CF606A334;
	Mon, 30 Nov 2026 13:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93CF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W6EFVjqu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zR
	IcG1mzGzwoR01F8mrxU/WoS6PcLjmcfpEjbCN7PCg=; b=W6EFVjquUouLnebFhA
	7bYe1D7ISQawdAgNtZshuksUoa1ch9JzuXsXm2VelsA5cYeAhx+02lb/CwF/OH9x
	xTO0WokdC2cNRti9F1siCuMO/X59yPA9YFl6/VnpYoU5gRhjuoWonBvjk/Zujmd4
	BtAA3b7XCO3zS2LDZkyAA5Egg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3H656fQ1rl6KSKw--.9880S2;
	Mon, 30 Nov 2026 21:43:22 +0800 (CST)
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
Subject: [PATCH v2] lockd: serialize server host->h_rpcclnt across rebind, async submit, and shutdown
Date: Mon, 30 Nov 2026 21:43:20 +0800
Message-ID: <20261130134320.1412254-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3H656fQ1rl6KSKw--.9880S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GF1UZF15Jr4kAF4Utry8Grg_yoW3Gw17pr
	9ayFsIkrnaqr4UX3y7tF45ZF4fKwn5Ca1UGa4kG3W3uFs7Gr4aqr1q9FWUuF1rCr47GFn0
	gF15Wa1Ykry7Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSCJQUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rub62sNfXsESgAA3o

lockd_down() -> lockd_down_net() calls nlm_shutdown_hosts_net(net) while
the lockd kthread is still running. nlm_shutdown_hosts_net() shuts down
and clears host->h_rpcclnt without holding host->h_mutex, racing with
server-side callers:
- nlmsvc_grant_blocked() calls nlm_rebind_host() without h_mutex, passing
  a freed or cleared h_rpcclnt to rpc_force_rebind().
- __nlm_async_call() drops h_mutex inside nlm_bind_host() before reading
  clnt->cl_procinfo and calling rpc_run_task(), allowing a concurrent
  shutdown to free clnt or allowing a new async task to be queued after
  rpc_shutdown_client() has already drained cl_tasks.

Add bool h_shutdown to struct nlm_host (initialized in nlm_alloc_host(),
set under h_mutex in nlm_shutdown_hosts_net() while detaching h_rpcclnt
before rpc_shutdown_client(), and cleared by nlm_reopen_hosts_net() in
lockd_up_net() before opening new sockets so any surviving cached host
can bind again after a service restart in the same netns). Factor out
nlm_bind_host_locked() so __nlm_async_call() pins the server host and
holds host->h_mutex across nlm_bind_host_locked() and the non-blocking
async rpc_run_task() call, guaranteeing rpc_shutdown_client() sees and
drains every submitted task. Also serialize nlm_rebind_host() in
nlmsvc_grant_blocked() with h_mutex.

Found by LLM-assisted static analysis; the original rebind/shutdown race
was reproduced in QEMU+KASAN (slab-use-after-free in rpc_force_rebind())
and v2 was compile-tested on x86_64.

Fixes: 3b64739fb928 ("Lockd: shutdown NLM hosts in network namespace context")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2 (addressing Sashiko AI review findings):
- Do not skip host->h_shutdown entries in nlmsvc_lookup_host(), avoiding
  allocating duplicate leaked nlm_host/nsm_handle entries for in-flight
  requests arriving before svc_xprt_destroy_all() completes.
- Add nlm_reopen_hosts_net() called from lockd_up_net() under nlmsvc_mutex
  before make_socks() so any surviving cached host has h_shutdown cleared
  when lockd restarts in the same netns.
- Hold host->h_mutex (with host pinned via nlm_get_host/nlmsvc_release_host)
  across nlm_bind_host_locked() and the non-blocking async rpc_run_task()
  for server hosts so rpc_shutdown_client() cannot return before a newly
  bound async task is registered on clnt->cl_tasks, avoiding exporting
  rpc_hold_client().
- Add Fixes: 3b64739fb928 and Cc: stable@vger.kernel.org.

diff --git a/fs/lockd/lockd.h b/fs/lockd/lockd.h
--- a/fs/lockd/lockd.h
+++ b/fs/lockd/lockd.h
@@ -93,6 +93,7 @@
 				h_server     : 1, /* server side, not client side */
 				h_noresvport : 1,
 				h_inuse      : 1;
+	bool			h_shutdown;
 	wait_queue_head_t	h_gracewait;	/* wait while reclaiming */
 	struct rw_semaphore	h_rwsem;	/* Reboot recovery lock */
 	u32			h_state;	/* pseudo-state counter */
@@ -287,10 +288,12 @@
 					const char *hostname,
 					const size_t hostname_len);
 void		  nlmsvc_release_host(struct nlm_host *);
+struct rpc_clnt *nlm_bind_host_locked(struct nlm_host *host);
 struct rpc_clnt * nlm_bind_host(struct nlm_host *);
 void		  nlm_rebind_host(struct nlm_host *);
 struct nlm_host * nlm_get_host(struct nlm_host *);
 void		  nlm_shutdown_hosts(void);
+void		  nlm_reopen_hosts_net(struct net *net);
 void		  nlm_shutdown_hosts_net(struct net *net);
 void		  nlm_host_rebooted(const struct net *net,
 					const struct lockd_reboot *);
diff --git a/fs/lockd/host.c b/fs/lockd/host.c
--- a/fs/lockd/host.c
+++ b/fs/lockd/host.c
@@ -146,6 +146,7 @@
 	host->h_server     = ni->server;
 	host->h_noresvport = ni->noresvport;
 	host->h_inuse      = 0;
+	host->h_shutdown   = false;
 	init_waitqueue_head(&host->h_gracewait);
 	init_rwsem(&host->h_rwsem);
 	host->h_state      = 0;
@@ -453,15 +454,17 @@
  * Create the NLM RPC client for an NLM peer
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
+	if (host->h_shutdown)
+		return NULL;
 
 	/* If we've already created an RPC client, check whether
 	 * RPC rebind is required
@@ -512,7 +515,17 @@
 			clnt = NULL;
 		}
 	}
+
+	return clnt;
+}
+
+struct rpc_clnt *
+nlm_bind_host(struct nlm_host *host)
+{
+	struct rpc_clnt	*clnt;
 
+	mutex_lock(&host->h_mutex);
+	clnt = nlm_bind_host_locked(host);
 	mutex_unlock(&host->h_mutex);
 	return clnt;
 }
@@ -639,6 +652,23 @@
 }
 
 void
+nlm_reopen_hosts_net(struct net *net)
+{
+	struct hlist_head *chain;
+	struct nlm_host *host;
+
+	mutex_lock(&nlm_host_mutex);
+	for_each_host(host, chain, nlm_server_hosts) {
+		if (net && host->net != net)
+			continue;
+		mutex_lock(&host->h_mutex);
+		host->h_shutdown = false;
+		mutex_unlock(&host->h_mutex);
+	}
+	mutex_unlock(&nlm_host_mutex);
+}
+
+void
 nlm_shutdown_hosts_net(struct net *net)
 {
 	struct hlist_head *chain;
@@ -650,13 +680,18 @@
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
+		host->h_shutdown = true;
+		clnt = host->h_rpcclnt;
+		host->h_rpcclnt = NULL;
+		mutex_unlock(&host->h_mutex);
+		if (clnt)
+			rpc_shutdown_client(clnt);
 		nlmsvc_free_host_resources(host);
 	}
 
diff --git a/fs/lockd/svc.c b/fs/lockd/svc.c
--- a/fs/lockd/svc.c
+++ b/fs/lockd/svc.c
@@ -231,13 +231,17 @@
 	if (error)
 		goto err_bind;
 
+	nlm_reopen_hosts_net(net);
+
 	error = make_socks(serv, net, cred);
 	if (error < 0)
-		goto err_bind;
+		goto err_socks;
 	set_grace_period(net);
 	dprintk("%s: per-net data created; net=%x\n", __func__, net->ns.inum);
 	return 0;
 
+err_socks:
+	nlm_shutdown_hosts_net(net);
 err_bind:
 	ln->nlmsvc_users--;
 	return error;
diff --git a/fs/lockd/clntproc.c b/fs/lockd/clntproc.c
--- a/fs/lockd/clntproc.c
+++ b/fs/lockd/clntproc.c
@@ -354,6 +354,27 @@
 	dprintk("lockd: call procedure %d on %s (async)\n",
 			(int)proc, host->h_name);
 
+	if (host->h_server) {
+		struct rpc_task *task;
+
+		nlm_get_host(host);
+		mutex_lock(&host->h_mutex);
+		clnt = nlm_bind_host_locked(host);
+		if (!clnt) {
+			mutex_unlock(&host->h_mutex);
+			nlmsvc_release_host(host);
+			goto out_err;
+		}
+		msg->rpc_proc = &clnt->cl_procinfo[proc];
+		task_setup_data.rpc_client = clnt;
+
+		/* bootstrap and kick off the async RPC call */
+		task = rpc_run_task(&task_setup_data);
+		mutex_unlock(&host->h_mutex);
+		nlmsvc_release_host(host);
+		return task;
+	}
+
 	/* If we have no RPC client yet, create one. */
 	clnt = nlm_bind_host(host);
 	if (clnt == NULL)
diff --git a/fs/lockd/svclock.c b/fs/lockd/svclock.c
--- a/fs/lockd/svclock.c
+++ b/fs/lockd/svclock.c
@@ -835,7 +835,9 @@
 	 * Just retry the grant callback, possibly refreshing the RPC
 	 * binding */
 	if (block->b_granted) {
+		mutex_lock(&block->b_host->h_mutex);
 		nlm_rebind_host(block->b_host);
+		mutex_unlock(&block->b_host->h_mutex);
 		goto callback;
 	}
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

