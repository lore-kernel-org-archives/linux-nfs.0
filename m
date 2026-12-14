Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260404;
	b=ZfcybNP0VEBwPgtw6m4C0MerQqG5Hmuu4opNSBc5A9icN6YIfWBt9JcaxlwSrovcpFw/
	 8zbPPw5eFcmMexw6GLCWI9nDk9EXP3nRRU8sI3jybZlgIOWul5CjOvCjJPQzzdoawYwGs
	 AYZRSsZjv8mofVInbk7YD8hqrcg7T0Cvit/QKLCMIDo/vvGJtPMbTSWk0Vucy2V/oQCov
	 4280yP4sXLqC7+TPXKBui0E6rdmbyjmMtTO143SFVoLsQBRQFd2S0lTbBY6cu6e8P1ogS
	 z748R8j19wF0c9Koy5iojmqoQyk1taPWLb+/ip3C/hl+5lYIOuG6qx0IcVixXfH2zJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260404;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZoEfQHgFu4QeVK6N8R+nIIPZJPPn4DXOxJMSds6M43E=;
	b=3zskXkqyKOkZQEjgiIes8Q+laLP7Vlv7AyA0UNiRtK3cHdxaARgLmqrwvULpZr4B57QH
	 THK8WfFkftUaqfJIZ33n5bY2rIPF2QzCFBYPIgfTBkCzI4h19nMtxwNBp8BTlSafLYWOX
	 yV6/kbhd0+LwDHhPnS7VwWoZiudbHGtdRVf6VE178AosB+RXBc3EQOVy3krjXYrH9ULxc
	 +BYiQ3caXU+4EywYE9/RctiN2tqqy/KWvQ+FKaiw1krZvjO1qOyf6Ma4oHXqjaa9zdnvh
	 ey3jHljZs3ZvnI8et0P7+9/aIXP8zBZGp0cckH2PZf59zcYhrhkQRCw4MoLCl94rXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2DuXkWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2289B606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2DuXkWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9901F0156A;
	Mon, 14 Dec 2026 15:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260404;
	bh=ZoEfQHgFu4QeVK6N8R+nIIPZJPPn4DXOxJMSds6M43E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V2DuXkWSB49zHqx24QMalF/duqODBGoE9bavzQrRPgAZxLMwXuPwxXNpnuP1KIW23
	 JOQNCbjcZRfRcPxFY8u9f+QsyxtftCCLYkPYZTgyvMY+9RiRIOea60O3LcloMl75CP
	 FgDeIeg8kZpWpTHyUuQyPiwvvEpVdt9Woxk5Db3PGjcnoNV4cL8axCDMmwM4DthWLL
	 bETJdzgVF2Nac04KU4JFMEZ5SC7wA1F3AD6b3llXUEB1wlgQQ65m/AUPv+czvOJUYg
	 EGfUy3FNpA5UgUOhQQEYMCe1IuqDRnayOYB6myVJ4Fcy0t2OwoTCOOYbkH5jZRsXW3
	 wCfmRTl8XL6TQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 14 Dec 2026 09:59:38 -0500
Subject: [PATCH v5 2/6] NFSD: let a LOCALIO open name the client whose
 delegations it spares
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
Message-Id: <20261214-localio-deleg-v5-2-1c2fbc15ecdd@kernel.org>
References: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
In-Reply-To: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=15076; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=3v2Q+6KUu15PFs0VIArix2qGxxHWMA8GcEMArjTMW+o=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIARtcmM7r/U4bXnY7JfjY500VMkw2+g7h6r8X
 MruV0znUsmJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayAEbQAKCRAADmhBGVaC
 Fc3rD/9bMRw/qSKI1qy7JcnkO+nfzvVZYiVmLpZF/J0UfljjfBeYJdCpchximUQYg6y+SCTc1ap
 WGJXInLYbZEyJMlStkCFsgcK90OghFCbV3byxcEAXUH2ANYeYI3FbKcVYzYLy9RTMMXXdt1rNNT
 aEBFMIwmD1+TEcVCGEz6CrVvMhGjx3wDc0IvkyLSE+9d+FvZJ2cFFqWzjrBYPalIYsnxvO9YyRw
 5qDaFLTa4TYxI9B7bMEMQVh8E57Aya98ktgo3qo6W8yceUmFRthxt7GZvv7aMR2VA5d8+SUlEzK
 deEfXE1fJeKGQPB8s38Uuh8aEmgphv0CNUgRPSXPVwuBvH2HF8lAPVND92o+ZhCTtevxWv7bqi4
 57/+BlQMGZUYETTO/wI2/EPkf2ON9ma3q2eIhPuPfKpDEcAvD9XbcMRgHGjLbvrtWFd6C2GcCPn
 aArMoycUOJTNPumFJAktvrk5pHU+ijgejZV0vJEL2uzZ4q9DiYPwu3ijexpyOX6yYF2WTVrGO6t
 x4dpFt+Lhb1RXVw9P6ZeZT9/TsgI3OoOxprLocxiwoWNMBRrtt8ZViIoRgrzQgntRyykNrYEuv8
 xa2nziHw4KSavAJVId9QkXAXkbw8Sycw8M2mPwU3xdH+JSmvL0Mtd648q2rnliRIRuJDwcZlpx2
 UIWBn8S3KQQCKUg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Opening a file for LOCALIO breaks leases like any other nfsd open, but
it runs in the NFS client's task, not in an nfsd thread.
nfsd_breaker_owns_lease() identifies the breaker through the svc_rqst
of the current nfsd thread, finds none, and treats the client's own
delegation as a conflict. So the client's first LOCALIO read or write
recalls its own delegation:

  nfsd_cb_recall <- nfsd_break_deleg_cb <- __break_lease
    <- nfsd_file_do_acquire <- nfsd_file_acquire_local
    <- nfsd_open_local_fh <- nfs_open_local_fh <- nfs_local_open_fh

The open fails with NFS4ERR_DELAY, that I/O goes over the wire, and the
client returns the delegation. A LOCALIO client never keeps a write
delegation past its first I/O. When the open misses the nfsd_file
cache, do_dentry_open() breaks leases again, and since that break can
block, the open would also wait for the recall to complete.

Let the caller of nfsd_open_local_fh() pass the NFSv4 client ID of the
client whose open state covers the I/O. While nfsd opens the file, it
records that client ID and the server's network namespace against the
current task, in a hash keyed by task. nfsd_breaker_owns_lease() looks
for the task's record before it looks at the svc_rqst of an nfsd
thread, and compares it with the client holding the delegation. This
covers nfsd's own lease break and the one in do_dentry_open(). Other
clients' delegations are still recalled, and so is every delegation
when the client ID is 0 or doesn't name the client holding it. The hash
is written on every LOCALIO nfsd_file cache miss, so it gets cachelines
of its own.

LOCALIO opens can nest: reclaim during nfsd_file_acquire_local() can
write back NFS pages and do another LOCALIO open in the same task, for
no client ID or for a client of another server. The nested open must
not spare the outer open's client. So every LOCALIO open is recorded,
even with a client ID of 0, the newest record of a task is the one
found, and the hash is not per network namespace.

An nfsd thread can do LOCALIO opens too, when it re-exports an NFS mount
of a local server and reads from or flushes it. Such an open isn't for
the client of the request being served, and since its record is found
first, it overrides that client, even with a client ID of 0. The record
goes in the hash, not in the thread's svc_rqst or rq_private: reclaim
can do a LOCALIO open in an nfsd thread before nfsd() has set up
rq_private, or after svc_exit_thread() has freed the svc_rqst.

The client itself isn't looked up or pinned. nfsd shutdown destroys
clients and frees the client tables without waiting for LOCALIO opens
in progress, and the delegation being broken pins its client anyway.

The client ID can't be inferred from the LOCALIO handshake: the I/O may
come from an NFSv3 nfs_client, as with flexfiles data servers, while the
delegation belongs to the NFSv4 client of the metadata server.

Nothing passes a client ID yet, so LOCALIO opens still recall their
client's own delegations; the NFS client changes that follow fix that.

Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs_common/nfslocalio.c |   2 +-
 fs/nfsd/localio.c          |  12 +++-
 fs/nfsd/nfs4state.c        | 139 +++++++++++++++++++++++++++++++++++++++++++++
 fs/nfsd/state.h            |  27 +++++++++
 include/linux/nfslocalio.h |   4 +-
 5 files changed, 180 insertions(+), 4 deletions(-)

diff --git a/fs/nfs_common/nfslocalio.c b/fs/nfs_common/nfslocalio.c
index b2b8d7c3d93e..e77e42c2d567 100644
--- a/fs/nfs_common/nfslocalio.c
+++ b/fs/nfs_common/nfslocalio.c
@@ -365,7 +365,7 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *uuid,
 	rcu_read_unlock();
 	/* We have an implied reference to net thanks to nfsd_net_try_get */
 	localio = nfs_to->nfsd_open_local_fh(net, dom, rpc_clnt, cred,
-					     nfs_fh, pnf, fmode);
+					     nfs_fh, pnf, fmode, 0);
 	if (!IS_ERR(localio) && nfs_uuid_add_file(uuid, nfl) < 0) {
 		/*
 		 * Delete the cached file when racing with nfs_uuid_put().
diff --git a/fs/nfsd/localio.c b/fs/nfsd/localio.c
index 33b56d1b3f44..4630b14e7089 100644
--- a/fs/nfsd/localio.c
+++ b/fs/nfsd/localio.c
@@ -21,6 +21,7 @@
 #include "netns.h"
 #include "filecache.h"
 #include "cache.h"
+#include "state.h"
 
 /**
  * nfsd_open_local_fh - lookup a local filehandle @nfs_fh and map to nfsd_file
@@ -32,6 +33,8 @@
  * @nfs_fh: filehandle to lookup
  * @pnf: place to find the nfsd_file, or store it if it was non-NULL
  * @fmode: fmode_t to use for open
+ * @clientid: NFSv4 client ID of the NFS client whose open state covers the
+ *	I/O, or 0. Its delegations aren't recalled by this open.
  *
  * This function maps a local fh to a path on a local filesystem.
  * This is useful when the nfs client has the local server mounted - it can
@@ -45,9 +48,10 @@ static struct nfsd_file *
 nfsd_open_local_fh(struct net *net, struct auth_domain *dom,
 		   struct rpc_clnt *rpc_clnt, const struct cred *cred,
 		   const struct nfs_fh *nfs_fh, struct nfsd_file __rcu **pnf,
-		   const fmode_t fmode)
+		   const fmode_t fmode, u64 clientid)
 {
 	int mayflags = NFSD_MAY_LOCALIO;
+	struct nfsd_localio_breaker breaker;
 	struct svc_cred rq_cred;
 	struct svc_fh fh;
 	struct nfsd_file *localio;
@@ -77,8 +81,14 @@ nfsd_open_local_fh(struct net *net, struct auth_domain *dom,
 
 	svcauth_map_clnt_to_svc_cred_local(rpc_clnt, cred, &rq_cred);
 
+	/*
+	 * Opening the file breaks leases, both in nfsd and in the VFS, from
+	 * this task. Tell nfsd_breaker_owns_lease() which client that is.
+	 */
+	nfsd4_localio_breaker_begin(net, clientid, &breaker);
 	beres = nfsd_file_acquire_local(net, &rq_cred, dom,
 					&fh, mayflags, &localio);
+	nfsd4_localio_breaker_end(&breaker);
 	if (beres)
 		localio = ERR_PTR(nfs_stat_to_errno(be32_to_cpu(beres)));
 
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 85f34e992946..5314c5dcd266 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -42,6 +42,7 @@
 #include <linux/sunrpc/svcauth_gss.h>
 #include <linux/sunrpc/addr.h>
 #include <linux/jhash.h>
+#include <linux/hash.h>
 #include <linux/string_helpers.h>
 #include <linux/fsnotify.h>
 #include <linux/rhashtable.h>
@@ -4209,6 +4210,136 @@ find_confirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
 	return find_client_in_id_table(tbl, clid, sessions);
 }
 
+#if IS_ENABLED(CONFIG_NFS_LOCALIO)
+/* Buckets in the hash of LOCALIO opens in progress, as a power of 2 */
+#define NFSD4_LOCALIO_BREAKER_HASH_BITS	6
+
+/*
+ * LOCALIO opens in progress, hashed by task: struct nfsd_localio_breaker.
+ * It's not per net, since an open nested in another one may be for another
+ * server and must still hide the outer one. Written on each LOCALIO
+ * nfsd_file cache miss, so kept on cachelines of its own.
+ */
+static struct hlist_bl_head
+nfsd4_localio_breakers[1 << NFSD4_LOCALIO_BREAKER_HASH_BITS]
+	__cacheline_aligned_in_smp;
+
+/* Bucket of the LOCALIO breaker hash that the current task's records are in */
+static struct hlist_bl_head *nfsd4_localio_breaker_head(void)
+{
+	return &nfsd4_localio_breakers[hash_ptr(current,
+						NFSD4_LOCALIO_BREAKER_HASH_BITS)];
+}
+
+/**
+ * nfsd4_localio_breaker_begin - say which client a LOCALIO open is for
+ * @net: network namespace of the server
+ * @clientid: client ID as the NFS client decoded it, as a big-endian hyper,
+ *	or 0 for none
+ * @b: record to fill in, valid until nfsd4_localio_breaker_end()
+ *
+ * The NFS client passes the client ID that SETCLIENTID or EXCHANGE_ID gave
+ * it. Until nfsd4_localio_breaker_end(), lease breaks from the current task
+ * spare that client's delegations, as they would for its own requests. An
+ * ID that names no client of @net spares nothing.
+ *
+ * @b goes in a hash keyed by task. An nfsd thread can also open files for
+ * LOCALIO, when it re-exports an NFS mount of a local server. Then @b
+ * overrides the client of the request being served, even when @clientid
+ * is 0, since the open is not for that client. That record goes in the
+ * hash too, not in the thread's svc_rqst: reclaim can do a LOCALIO open
+ * in an nfsd thread before nfsd() sets up rq_private, or after
+ * svc_exit_thread() has freed the svc_rqst.
+ *
+ * Reclaim during a LOCALIO open can write back NFS pages and do another
+ * LOCALIO open in the same task. @b overrides any record that the current
+ * task already has until nfsd4_localio_breaker_end(), even when @clientid
+ * is 0, since the nested open is not for the outer open's client either.
+ *
+ * Only the ID is recorded. The client isn't looked up or pinned: nfsd
+ * shutdown destroys clients while LOCALIO opens may still be in progress.
+ * A delegation pins its client, so nfsd_breaker_owns_lease() compares the
+ * ID with the client of the delegation being broken instead.
+ */
+void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
+				 struct nfsd_localio_breaker *b)
+{
+	__be64 raw = cpu_to_be64(clientid);
+	struct hlist_bl_head *head;
+
+	BUILD_BUG_ON(sizeof(b->clid) != sizeof(raw));
+	/* The clientid4 goes on the wire as the raw bytes of a clientid_t */
+	memcpy(&b->clid, &raw, sizeof(b->clid));
+	/* No client is in a NULL net: an ID of 0 matches no client */
+	b->net = clientid ? net : NULL;
+	b->task = current;
+
+	/* Added at the head, so found before any record it is nested in */
+	head = nfsd4_localio_breaker_head();
+	hlist_bl_lock(head);
+	hlist_bl_add_head(&b->node, head);
+	hlist_bl_unlock(head);
+}
+
+/**
+ * nfsd4_localio_breaker_end - end a nfsd4_localio_breaker_begin() section
+ * @b: record set up by nfsd4_localio_breaker_begin()
+ */
+void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b)
+{
+	struct hlist_bl_head *head = nfsd4_localio_breaker_head();
+
+	hlist_bl_lock(head);
+	hlist_bl_del(&b->node);
+	hlist_bl_unlock(head);
+}
+
+/*
+ * Innermost LOCALIO open in progress in the current task, or NULL. The
+ * record stays valid until the task ends it.
+ */
+static struct nfsd_localio_breaker *nfsd4_localio_breaker_find(void)
+{
+	struct hlist_bl_head *head = nfsd4_localio_breaker_head();
+	struct nfsd_localio_breaker *b, *found = NULL;
+	struct hlist_bl_node *pos;
+
+	/* The current task's own records, if any, were added by this task */
+	if (hlist_bl_empty(head))
+		return NULL;
+	hlist_bl_lock(head);
+	hlist_bl_for_each_entry(b, pos, head, node) {
+		if (b->task == current) {
+			found = b;
+			break;
+		}
+	}
+	hlist_bl_unlock(head);
+	return found;
+}
+
+/* Does LOCALIO open record @b spare delegation @dp from a lease break? */
+static bool nfsd4_localio_breaker_spares(struct nfsd_localio_breaker *b,
+					 struct nfs4_delegation *dp)
+{
+	struct nfs4_client *clp = dp->dl_stid.sc_client;
+
+	/* Client IDs are only unique within one server */
+	return b->net == clp->net && same_clid(&b->clid, &clp->cl_clientid);
+}
+#else
+static struct nfsd_localio_breaker *nfsd4_localio_breaker_find(void)
+{
+	return NULL;
+}
+
+static bool nfsd4_localio_breaker_spares(struct nfsd_localio_breaker *b,
+					 struct nfs4_delegation *dp)
+{
+	return false;
+}
+#endif
+
 static struct nfs4_client *
 find_unconfirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
 {
@@ -6602,6 +6733,7 @@ static bool nfsd_breaker_owns_lease(struct file_lease *fl)
 {
 	struct nfs4_delegation *dl = fl->c.flc_owner;
 	struct nfsd_thread_local_info *ntli;
+	struct nfsd_localio_breaker *b;
 	struct svc_rqst *rqst;
 	struct nfs4_client *clp;
 
@@ -6609,6 +6741,13 @@ static bool nfsd_breaker_owns_lease(struct file_lease *fl)
 	if (fl->fl_lmops != &nfsd_lease_mng_ops)
 		return false;
 
+	/*
+	 * A LOCALIO open, even by an nfsd thread, isn't for the client of
+	 * the request being served, if any.
+	 */
+	b = nfsd4_localio_breaker_find();
+	if (b)
+		return nfsd4_localio_breaker_spares(b, dl);
 	rqst = nfsd_current_rqst();
 	if (!nfsd_v4client(rqst))
 		return false;
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index ba7999d2f0b1..67e76c1537d3 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -38,6 +38,7 @@
 
 #include <linux/filelock.h>
 #include <linux/idr.h>
+#include <linux/list_bl.h>
 #include <linux/refcount.h>
 #include <linux/sunrpc/svc_xprt.h>
 
@@ -997,12 +998,31 @@ static inline void get_nfs4_file(struct nfs4_file *fi)
 }
 struct nfsd_file *find_any_file(struct nfs4_file *f);
 
+/*
+ * A LOCALIO open runs in the NFS client's task, not in an nfsd thread, so
+ * the lease breaks it causes can't be tied to an NFSv4 client through the
+ * svc_rqst. This records which client the task is opening the file for.
+ * An nfsd thread that re-exports an NFS mount can do LOCALIO opens too;
+ * then the record overrides the client of the request being served.
+ * LOCALIO opens can nest, when reclaim during one does another; the
+ * innermost record is the one that counts.
+ */
+struct nfsd_localio_breaker {
+	struct hlist_bl_node	node;	/* in the hash by task */
+	struct task_struct	*task;
+	const struct net	*net;	/* NULL when for no client */
+	clientid_t		clid;
+};
+
 #ifdef CONFIG_NFSD_V4
 void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
 void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
 void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);
+void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
+				 struct nfsd_localio_breaker *b);
+void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b);
 void nfsd4_deleg_file_written(struct file *f);
 #else
 static inline void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
@@ -1022,6 +1042,13 @@ static inline int nfsd_net_cb_init(struct nfsd_net *nn)
 static inline void nfsd_net_cb_shutdown(struct nfsd_net *nn)
 {
 }
+static inline void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
+					       struct nfsd_localio_breaker *b)
+{
+}
+static inline void nfsd4_localio_breaker_end(struct nfsd_localio_breaker *b)
+{
+}
 static inline void nfsd4_deleg_file_written(struct file *f)
 {
 }
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 914246e3f342..73bb60606251 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -77,8 +77,8 @@ struct nfsd_localio_operations {
 						struct rpc_clnt *,
 						const struct cred *,
 						const struct nfs_fh *,
-						struct nfsd_file __rcu **pnf,
-						const fmode_t);
+						struct nfsd_file __rcu **,
+						const fmode_t, u64);
 	struct net *(*nfsd_file_put_local)(struct nfsd_file __rcu **);
 	struct file *(*nfsd_file_file)(struct nfsd_file *);
 	void (*nfsd_file_dio_alignment)(struct nfsd_file *,

-- 
2.56.1

