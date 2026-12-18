Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598000;
	b=mh3ZNXQ/K6mpUOaIEQwOIJRcOQg3K2XSH0/0vlrcuBxU4YXrwL2byi/oGHztTwuOxtkk
	 MGFC2c7Uug3XALCxV9arifFHWD2y01UtCYmZ+B479iLxXl2kThG/FP6oaXwrkmiK5ccJ2
	 qxg5L7g+2GActBKtK8qb3SegTNDW1lOsydhD+FlftKsgvyRU+MuSadvOhZHfQHcDQmU5V
	 KUEHn+3Of3rlyhW5YZ1cfrqHcrK7nFQLvHIp/0ZwSwMfgTZSnhExttYwyBOgIR121Kkx/
	 6OJ1I4M4qQ7j+VLibT+p1whsybaD4jkW9P4pqDsKKogzeB5fllpnFGnFbchRKZrCO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598000;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3XJcOJZbGTlgvWBVtRweqtYFTIXt8qXa9mbzkTSWlmk=;
	b=yOz8LZHdRcY+reXjJ2utn+bY5S4jHJefCtK5/JSfktIep+AOcEFEI6KOA2Szz81UFysC
	 OxIjn9QCHUJIeYBAQnTu5j2AhjKw5Oy9X0sWz3L7cYxaMWTKIbG/OlqDxkjbtAr5dvcGr
	 57wkJCddC6QTQgzrj7JCOyIsBXW8YTTBZiWHFyTdmT07XXgLV8U/Cs2fEmD2EwOkG2k5h
	 9OuDDCJbZ6FvKjjOYVz+z1E5tm+DHdNMoR4X68Ndp+kayKXR83nLz+HpE82Fpf6S4493z
	 +K2iAAdQ9el8+BH1ynbiuVf9cX/wungsp8pZK1ql7EtZToJSYpkfujr/ibq/fX8eYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cl6xkkJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7C9606A682;
	Fri, 18 Dec 2026 12:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cl6xkkJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE261F000DE;
	Fri, 18 Dec 2026 12:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598000;
	bh=3XJcOJZbGTlgvWBVtRweqtYFTIXt8qXa9mbzkTSWlmk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cl6xkkJa37j62mZvkwyFbO71uk75hDHouFdyvY7hos4iDQatfju7lBBSJE25ztCr7
	 s7zC5x0NSw/ADnQA2cBdPy8vBi8f5tz5tRAwdGTx45hiWqLPBssBZQcEwiU8e6z2cS
	 vnF/Vsjh5Q5s9QDSRd670JxT2Q9GgTw6lJmr+r0PUUz1pM+5mKlkDr60I8O949RU57
	 Ap11AZx96EFlT9FIf/EM3dVT10PBh/BVZJptSoUrOuSvLkHK8Ukm0TDOTgLkaoBWsu
	 JDSIbVNGa96RLn213sECX49gWD8HP2qhjDN2570RxtPwWu8P5DQdFCDL3qNQj/D2If
	 P1APBJwcVY/4w==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:13 -0500
Subject: [PATCH v3 04/26] NFS: move write congestion state to struct
 nfs_client
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nfs-write-congestion-v3-4-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7675; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=dyucluT0ZYgpz7zlpItHNpqkwliaRyNwZvmTLhtPpTA=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSskuR1q/XrrI6OXwj6O4F/TudF0bB7mtpADk
 imV6h7YNUCJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJAAKCRAADmhBGVaC
 FTJKEAC/Zy2zb+WZlOn+84m0G3hDUcfdlX+Lsd22Qr/1uxB2lEZV86L62syhy0TiRoBWDxs+Z6Z
 AWf3aoK5THCpafLLqgCCcwiZY2gM/5V+hVWlea/oG+f4AeFKPpH7LTn1RoSTPVXg+OvNEMIAxms
 f4URbfEy1GDBRq/+6hf+ir8HuqdWjOd1bcSDoA1svWO8XCyDzhFVcw3IA+ZMo9tC+ikXv+n4HjT
 T21ZsQiqPZ3yHTxuXJElz3szceE2Nit8pXamCA5dfj0zWiCH9XU8JfmdANdU/9RznlRPxs5ei1T
 H2fvCitg5s9Y2836ty7KAKpX5iC0ypl1CsOyBfrB2TnoR1dXtUwNEfXRKbjAKumgaW41J9kHvNx
 ZIjYCF2sLdQ5ianhoGAPpyoRkdhEsSoSjc/Cv5zEbZLL1PlsnvVqEbRtc9X/NigqkHfC8G/ddyX
 5b/8fJ61HvoiLwZH8LNvNrCXd3zMs9/b5zc9PgWJLJxCkbySRy2XaqzERbZB2i1h89I6exNQbGw
 4yILIX0syV6ctlJGKOX2AmAVmvE/mL+pnHEX1BfuK9oFQHTxMVLZ8lLPurWcEyU1I7KVboz+2hl
 GT7rHRyfl1Q8aVU8b3feaeLDpFqlORqji3lkf5jRgk7EVUjLMof+NTcRalusEbMJ3+FxlH7RntD
 wudpzb3Ko5dnZ0Q==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

The write congestion count, flag and waitqueue live in struct
nfs_server, one per superblock. Two mounts of the same server get
separate nfs_server structs that share one nfs_client and one RPC
transport, yet each gets a full nfs_congestion_kb budget, so the
effective limit on a server grows with the number of mounts.

Move the state into a struct nfs_write_congestion embedded in struct
nfs_client, so that every mount sharing a client shares the budget.
This also gives pNFS data server clients a place for their own state,
which a later patch uses.

The accounting itself is unchanged: pages are still counted at
writeback start and end against the inode's nfs_server->nfs_client.
The congested flag becomes a bit in the new flags word, and waiters
are now only woken when the flag is actually cleared rather than on
every completion below the OFF threshold.

Since the accounting still looks up NFS_SERVER(inode)->nfs_client at
both ends, a migration that switches the server to a different client
while folios are under writeback leaves both counts off by the pages
in flight. The next patch records the charged client with each WRITE
and removes that window.

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/client.c           |  4 +---
 fs/nfs/write.c            | 53 ++++++++++++++++++++++++++++-------------------
 include/linux/nfs_fs_sb.h | 16 +++++++++++---
 3 files changed, 46 insertions(+), 27 deletions(-)

diff --git a/fs/nfs/client.c b/fs/nfs/client.c
index 43e2acb2af14..3de07a9dd075 100644
--- a/fs/nfs/client.c
+++ b/fs/nfs/client.c
@@ -175,6 +175,7 @@ struct nfs_client *nfs_alloc_client(const struct nfs_client_initdata *cl_init)
 
 	INIT_LIST_HEAD(&clp->cl_superblocks);
 	clp->cl_rpcclient = ERR_PTR(-EINVAL);
+	init_waitqueue_head(&clp->cl_wcong.wait);
 
 	clp->cl_flags = cl_init->init_flags;
 	clp->cl_proto = cl_init->proto;
@@ -1111,9 +1112,6 @@ struct nfs_server *nfs_alloc_server(void)
 
 	server->change_attr_type = NFS4_CHANGE_TYPE_IS_UNDEFINED;
 
-	init_waitqueue_head(&server->write_congestion_wait);
-	atomic_long_set(&server->writeback, 0);
-
 	atomic64_set(&server->owner_ctr, 0);
 
 	pnfs_init_server(server);
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index a221123609b6..6fa16acc778d 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -283,34 +283,45 @@ int nfs_congestion_kb;
 #define NFS_CONGESTION_OFF_THRESH	\
 	(NFS_CONGESTION_ON_THRESH - (NFS_CONGESTION_ON_THRESH >> 2))
 
+static bool nfs_write_congested(struct nfs_client *clp)
+{
+	return test_bit(NFS_WCONG_CONGESTED, &clp->cl_wcong.flags);
+}
+
+static long nfs_write_inflight(struct nfs_client *clp)
+{
+	return atomic_long_read(&clp->cl_wcong.inflight);
+}
+
 static void nfs_folio_set_writeback(struct folio *folio)
 {
-	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	struct nfs_client *clp = NFS_SERVER(folio->mapping->host)->nfs_client;
+	struct nfs_write_congestion *wcong = &clp->cl_wcong;
 	long writeback;
 
 	folio_start_writeback(folio);
 	writeback = atomic_long_add_return(folio_nr_pages(folio),
-					   &nfss->writeback);
+					   &wcong->inflight);
 	if (writeback > NFS_CONGESTION_ON_THRESH &&
-	    !xchg(&nfss->write_congested, 1))
-		trace_nfs_write_congestion_on(nfss->nfs_client, writeback,
+	    !test_and_set_bit(NFS_WCONG_CONGESTED, &wcong->flags))
+		trace_nfs_write_congestion_on(clp, writeback,
 					      NFS_CONGESTION_ON_THRESH);
 }
 
 static void nfs_folio_end_writeback(struct folio *folio)
 {
-	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	struct nfs_client *clp = NFS_SERVER(folio->mapping->host)->nfs_client;
+	struct nfs_write_congestion *wcong = &clp->cl_wcong;
 	long nr_pages = folio_nr_pages(folio);
 	long writeback;
 
 	folio_end_writeback_no_dropbehind(folio);
-	writeback = atomic_long_sub_return(nr_pages, &nfss->writeback);
-	if (writeback < NFS_CONGESTION_OFF_THRESH) {
-		if (xchg(&nfss->write_congested, 0))
-			trace_nfs_write_congestion_off(nfss->nfs_client,
-						       writeback,
-						       NFS_CONGESTION_OFF_THRESH);
-		wake_up_all(&nfss->write_congestion_wait);
+	writeback = atomic_long_sub_return(nr_pages, &wcong->inflight);
+	if (writeback < NFS_CONGESTION_OFF_THRESH &&
+	    test_and_clear_bit(NFS_WCONG_CONGESTED, &wcong->flags)) {
+		trace_nfs_write_congestion_off(clp, writeback,
+					       NFS_CONGESTION_OFF_THRESH);
+		wake_up_all(&wcong->wait);
 	}
 }
 
@@ -668,24 +679,24 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	struct nfs_pageio_descriptor pgio;
 	struct nfs_io_completion *ioc = NULL;
 	unsigned int mntflags = NFS_SERVER(inode)->flags;
-	struct nfs_server *nfss = NFS_SERVER(inode);
+	struct nfs_client *clp = NFS_SERVER(inode)->nfs_client;
 	int priority = 0;
 	int err;
 
 	trace_nfs_writepages(inode, wbc->range_start, wbc->range_end - wbc->range_start);
 
 	/* Wait with writeback until write congestion eases */
-	if (wbc->sync_mode == WB_SYNC_NONE && nfss->write_congested) {
+	if (wbc->sync_mode == WB_SYNC_NONE && nfs_write_congested(clp)) {
 		ktime_t start = ktime_get();
 
-		trace_nfs_write_congestion_wait(nfss->nfs_client, inode, wbc,
-						atomic_long_read(&nfss->writeback),
+		trace_nfs_write_congestion_wait(clp, inode, wbc,
+						nfs_write_inflight(clp),
 						NFS_CONGESTION_OFF_THRESH);
-		err = wait_event_killable(nfss->write_congestion_wait,
-					  nfss->write_congested == 0);
-		trace_nfs_write_congestion_wait_done(nfss->nfs_client,
-				inode, wbc, atomic_long_read(&nfss->writeback),
-				start, err);
+		err = wait_event_killable(clp->cl_wcong.wait,
+					  !nfs_write_congested(clp));
+		trace_nfs_write_congestion_wait_done(clp, inode, wbc,
+						     nfs_write_inflight(clp),
+						     start, err);
 		if (err)
 			goto out_err;
 	}
diff --git a/include/linux/nfs_fs_sb.h b/include/linux/nfs_fs_sb.h
index df3fae763e41..c46604f2f4f2 100644
--- a/include/linux/nfs_fs_sb.h
+++ b/include/linux/nfs_fs_sb.h
@@ -23,6 +23,17 @@ struct nfs4_minor_version_ops;
 struct nfs41_server_scope;
 struct nfs41_impl_id;
 
+/*
+ * Write congestion state, kept per nfs_client so that all mounts sharing
+ * a client, and all users of a pNFS data server, share one budget.
+ */
+struct nfs_write_congestion {
+	atomic_long_t		inflight;	/* folios under writeback */
+	unsigned long		flags;
+#define NFS_WCONG_CONGESTED	0		/* writers should wait */
+	wait_queue_head_t	wait;		/* wait until congestion eases */
+};
+
 /*
  * The nfs_client identifies our client state to the server.
  */
@@ -69,6 +80,8 @@ struct nfs_client {
 	const char *		cl_principal;	/* used for machine cred */
 	struct xprtsec_parms	cl_xprtsec;	/* xprt security policy */
 
+	struct nfs_write_congestion cl_wcong;	/* write congestion control */
+
 #if IS_ENABLED(CONFIG_NFS_V4)
 	struct list_head	cl_ds_clients; /* auth flavor data servers */
 	u64			cl_clientid;	/* constant */
@@ -153,9 +166,6 @@ struct nfs_server {
 	struct rpc_clnt *	client_acl;	/* ACL RPC client handle */
 	struct nlm_host		*nlm_host;	/* NLM client handle */
 	struct nfs_iostats __percpu *io_stats;	/* I/O statistics */
-	wait_queue_head_t	write_congestion_wait;	/* wait until write congestion eases */
-	atomic_long_t		writeback;	/* number of writeback pages */
-	unsigned int		write_congested;/* flag set when writeback gets too high */
 	unsigned int		flags;		/* various flags */
 
 /* The following are for internal use only. Also see uapi/linux/nfs_mount.h */

-- 
2.56.1

