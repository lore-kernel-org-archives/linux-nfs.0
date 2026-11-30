Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034954;
	b=Ax95VcsyqObQj7RkVkY92JfwJZkHf5JHqj75peM+rVDryHMmlllNoc6eleDGWaQQLdso
	 ZDNmWdCTJhHtiUqK8WpJF6PKMcIfJ23qTacwHt36bY2RXeZXSiuqJIpHKHxG7Nt7gCTG9
	 ksl46UpUJ+zp9da0q9K376xv6Gs8XVolm0KdfeNCi0wEDlFXCRGF4mDvr0sBbySznjFDC
	 8sdZhKO3xXNQAlbZCAG4zjYkFsEw61RvoXyfRz9SOXih7kGQ1XI1q5BPlVouNYIvLU+d5
	 kY1nmQY8+ZsEX9jy/RldTCGUEFhuPjIpLxuxL2WXVr2DouG2+8R8yNEzfpMH954nPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034954;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=G8TNC1McseLQe3PfmADJPLEE0HTCfkjFbV9W50W1Ehg=;
	b=isQCtHOtuWAAprKa0dFbPRfGX8eIoIUr8F6WGb8t4VUBsJnOylofyBqkdlEN8RlXymh1
	 6JlF+bZ+ZxeKeb+xMdHvdzxYnGrjXumAMHzXJbflksJ1HPMSpWQ60W6bCcWlVU4f342BK
	 J9dHP4wPdYKMSs7+HNsX0zvDeGuXHJg+zUDKbuvI+egQdtQs5TryxoorWl1DonjXO5MS5
	 hryHg70hgAajtetlsGN9AzDYdgT3sHmNvZQ7YJtisumvOHs4kyhXLc3SjSvxMCEtKjTfI
	 ZY8fDqeEiaOemCwmpmLKar6/3f6nqSKgKo/j3U/Vl9Euxr1LBAREoBWNZtRwHVPgYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="oL/gaQiq";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F33606A31C;
	Mon, 30 Nov 2026 10:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F33606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oL/gaQiq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=G8
	TNC1McseLQe3PfmADJPLEE0HTCfkjFbV9W50W1Ehg=; b=oL/gaQiqly3wHMYty3
	tXoyEznofSwQoA4drAH5jEPgfEb+p88Jg5yfDydvVDIyNBPM2X+IeK0OraJYjDlH
	8ommMfY2zzaXgbnMOhhQuYU4gsS6SCzawUFfI/IFZIMJl7mWP4qFNH7Lb8T4YdD/
	mP/fmMnLR94ZTwIjYGzIDYfN4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3Z6NwUQ1r_qIJLg--.52178S2;
	Mon, 30 Nov 2026 18:35:29 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] lockd: serialize host->h_rpcclnt across rebind, bind, and shutdown
Date: Mon, 30 Nov 2026 18:35:27 +0800
Message-ID: <20261130103527.1384262-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3Z6NwUQ1r_qIJLg--.52178S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WFWkKFyDAw15Ww4xZFWrZrb_yoWxCrW8pr
	9akrZxKrnYgr4UW3y7tF45ZF4fCw1kCw47Ga1kGw1a9F4fJr4aq3WqkFyjvF1rAr1xGFnY
	gF15Ka1rur1UJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBUDJUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hGO3msNUXGg4wAA3q

lockd_down() -> lockd_down_net() calls nlm_shutdown_hosts_net(net) while
the lockd kthread is still running. nlm_shutdown_hosts_net() shuts down
and clears host->h_rpcclnt without holding host->h_mutex, racing with
nlmsvc_grant_blocked():
- nlm_rebind_host() reads host->h_rpcclnt without h_mutex and passes a
  freed or cleared pointer to rpc_force_rebind().
- nlm_async_call() -> nlm_bind_host() drops h_mutex before dereferencing
  clnt->cl_procinfo and calling rpc_run_task(), allowing a concurrent
  shutdown to free clnt or nlm_bind_host() to recreate a client on a
  shutting-down host.

Export rpc_hold_client(), mark hosts h_shutdown and detach h_rpcclnt
under h_mutex in nlm_shutdown_hosts_net() before rpc_shutdown_client(),
return a held rpc_clnt reference from nlm_bind_host() (failing if
h_shutdown), serialize nlm_rebind_host() in nlmsvc_grant_blocked() with
h_mutex, and release the reference in nlm_bind_host() callers.

Found by LLM-assisted static analysis; the original rebind/shutdown race
was reproduced in QEMU+KASAN (slab-use-after-free in rpc_force_rebind())
and the fix was compile-tested on x86_64.

Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/lockd/clntlock.c |  9 +++++++--
 fs/lockd/clntproc.c | 11 ++++++++---
 fs/lockd/host.c     | 24 +++++++++++++++++++-----
 fs/lockd/lockd.h    |  1 +
 fs/lockd/svclock.c  |  2 ++
 net/sunrpc/clnt.c   |  1 +
 6 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/fs/lockd/clntlock.c b/fs/lockd/clntlock.c
index f797cc99f..fa0070772 100644
--- a/fs/lockd/clntlock.c
+++ b/fs/lockd/clntlock.c
@@ -58,8 +58,13 @@ struct nlm_host *nlmclnt_init(const struct nlmclnt_initdata *nlm_init)
 				   nlm_init->net, nlm_init->cred);
 	if (host == NULL)
 		goto out_nohost;
-	if (host->h_rpcclnt == NULL && nlm_bind_host(host) == NULL)
-		goto out_nobind;
+	if (!host->h_rpcclnt) {
+		struct rpc_clnt *clnt = nlm_bind_host(host);
+
+		if (!clnt)
+			goto out_nobind;
+		rpc_release_client(clnt);
+	}
 
 	host->h_nlmclnt_ops = nlm_init->nlmclnt_ops;
 	return host;
diff --git a/fs/lockd/clntproc.c b/fs/lockd/clntproc.c
index f8018bfe9..dcc89f8ee 100644
--- a/fs/lockd/clntproc.c
+++ b/fs/lockd/clntproc.c
@@ -288,7 +288,9 @@ nlmclnt_call(const struct cred *cred, struct nlm_rqst *req, u32 proc)
 		msg.rpc_proc = &clnt->cl_procinfo[proc];
 
 		/* Perform the RPC call. If an error occurs, try again */
-		if ((status = rpc_call_sync(clnt, &msg, 0)) < 0) {
+		status = rpc_call_sync(clnt, &msg, 0);
+		rpc_release_client(clnt);
+		if (status < 0) {
 			dprintk("lockd: rpc_call returned error %d\n", -status);
 			switch (status) {
 			case -EPROTONOSUPPORT:
@@ -344,6 +346,7 @@ static struct rpc_task *__nlm_async_call(struct nlm_rqst *req, u32 proc, struct
 {
 	struct nlm_host	*host = req->a_host;
 	struct rpc_clnt	*clnt;
+	struct rpc_task	*task;
 	struct rpc_task_setup task_setup_data = {
 		.rpc_message = msg,
 		.callback_ops = tk_ops,
@@ -361,8 +364,10 @@ static struct rpc_task *__nlm_async_call(struct nlm_rqst *req, u32 proc, struct
 	msg->rpc_proc = &clnt->cl_procinfo[proc];
 	task_setup_data.rpc_client = clnt;
 
-        /* bootstrap and kick off the async RPC call */
-	return rpc_run_task(&task_setup_data);
+	/* bootstrap and kick off the async RPC call */
+	task = rpc_run_task(&task_setup_data);
+	rpc_release_client(clnt);
+	return task;
 out_err:
 	tk_ops->rpc_release(req);
 	return ERR_PTR(-ENOLCK);
diff --git a/fs/lockd/host.c b/fs/lockd/host.c
index d572cb275..aebeabb04 100644
--- a/fs/lockd/host.c
+++ b/fs/lockd/host.c
@@ -146,6 +146,7 @@ static struct nlm_host *nlm_alloc_host(struct nlm_lookup_host_info *ni,
 	host->h_server     = ni->server;
 	host->h_noresvport = ni->noresvport;
 	host->h_inuse      = 0;
+	host->h_shutdown   = false;
 	init_waitqueue_head(&host->h_gracewait);
 	init_rwsem(&host->h_rwsem);
 	host->h_state      = 0;
@@ -386,7 +387,7 @@ struct nlm_host *nlmsvc_lookup_host(const struct svc_rqst *rqstp,
 
 	chain = &nlm_server_hosts[nlm_hash_address(ni.sap)];
 	hlist_for_each_entry(host, chain, h_hash) {
-		if (host->net != net)
+		if (host->net != net || host->h_shutdown)
 			continue;
 		if (!rpc_cmp_addr(nlm_addr(host), ni.sap))
 			continue;
@@ -463,6 +464,11 @@ nlm_bind_host(struct nlm_host *host)
 	/* Lock host handle */
 	mutex_lock(&host->h_mutex);
 
+	if (host->h_shutdown) {
+		clnt = NULL;
+		goto out_unlock;
+	}
+
 	/* If we've already created an RPC client, check whether
 	 * RPC rebind is required
 	 */
@@ -513,6 +519,9 @@ nlm_bind_host(struct nlm_host *host)
 		}
 	}
 
+	if (clnt)
+		rpc_hold_client(clnt);
+out_unlock:
 	mutex_unlock(&host->h_mutex);
 	return clnt;
 }
@@ -650,13 +659,18 @@ nlm_shutdown_hosts_net(struct net *net)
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
 
diff --git a/fs/lockd/lockd.h b/fs/lockd/lockd.h
index 14cc952fe..ca2e03570 100644
--- a/fs/lockd/lockd.h
+++ b/fs/lockd/lockd.h
@@ -93,6 +93,7 @@ struct nlm_host {
 				h_server     : 1, /* server side, not client side */
 				h_noresvport : 1,
 				h_inuse      : 1;
+	bool			h_shutdown;
 	wait_queue_head_t	h_gracewait;	/* wait while reclaiming */
 	struct rw_semaphore	h_rwsem;	/* Reboot recovery lock */
 	u32			h_state;	/* pseudo-state counter */
diff --git a/fs/lockd/svclock.c b/fs/lockd/svclock.c
index 495eacb32..1daa82179 100644
--- a/fs/lockd/svclock.c
+++ b/fs/lockd/svclock.c
@@ -835,7 +835,9 @@ nlmsvc_grant_blocked(struct nlm_block *block)
 	 * Just retry the grant callback, possibly refreshing the RPC
 	 * binding */
 	if (block->b_granted) {
+		mutex_lock(&block->b_host->h_mutex);
 		nlm_rebind_host(block->b_host);
+		mutex_unlock(&block->b_host->h_mutex);
 		goto callback;
 	}
 
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 6cedc824c..5e9f2d484 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -1048,6 +1048,7 @@ void rpc_hold_client(struct rpc_clnt *clnt)
 {
 	refcount_inc(&clnt->cl_count);
 }
+EXPORT_SYMBOL_GPL(rpc_hold_client);
 
 /**
  * rpc_release_client - release a reference on an rpc_clnt

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

