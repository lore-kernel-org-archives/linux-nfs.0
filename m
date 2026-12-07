Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661403;
	b=a2gC/3b2tuGp8SxrsELmTL2r3skwhD19warMS8V59RVlpGYl3Vl2wcBlH0qzG+Bz6xoW
	 /3HeQjB7DnhHQWx+8imoLgciBCR7LcFPQc0JkrDbTg7fsetGAGtSDKGbOd/9bERMsjfYG
	 mtAcNsmhgmko7Q9Ku68iUp2Mdj1Ejop6iEPsYHnQSRw64HnqAYuVIsPFAiWcuURXoDPPF
	 RLzJsOaaCS1mduKe/ujyL+Tmu0bGGADui4dV8DS1fYQCKxrrHwE3kwTJJTqB100cJngXS
	 vhi9ASY53C1YlTEYsKP8uOobAzbuFiKa8ELy5hSFihb78nNYsUjSK1ad2/lPzx83yww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661403;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gu8a10tcy5JbmH9P9oFAwgu9toFLLGfZqtW/PYMvAtI=;
	b=1yTmZEIOKeFDuNHFhhDRH4aPH1JCazepsRBNDpimNeTLNKsIdbxuC3Oci+8VYQnqhBvm
	 1/hEha0DEnc7VVx+BMLuHtDsD7hDmAU60D1ZqmrMg4ltA0WtIEK+TA/u0eyeQVqoqgXkJ
	 g9xinWw2HBkQjF/sQ67XDiOv6uOOpZNu4EA1QiIUw7uMMvABGKoSHPlJ9yTO9i0fZlFRf
	 3MNPCe+pRgxWmQN/1ieBLCE8Cs9vYuSNQjlYHC2bT8svEByGi7yVpmt0Hgf68cnCKz9Xm
	 bwzQYVCJU95c9ZKdpedoWgzsNFPbgsZo75gAZQVOAwIpPGCoFwfnuFY9866gNuyvVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF2Z8W6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB188606A686
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 16:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF2Z8W6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6917C1F00936;
	Mon,  7 Dec 2026 16:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661403;
	bh=gu8a10tcy5JbmH9P9oFAwgu9toFLLGfZqtW/PYMvAtI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dF2Z8W6FsU7KwhqkwgrJfPx9+Ksy+lqFbOMSo7hrgyypvRTDVZ3dO3CxMY/mRVnNL
	 rExSbSW7PervcUuFH7f5fMT7yZahFrIfgVez0el/iarbj51p8p8MzLzuyqPsNXC1eR
	 7rYCzeLqgqxqIfg/RbdhrvrXB7svFx8zqvHWzi8sTBMB4aeAFUv5dKmF7KHRmimKFZ
	 8lo/Vmqok+42YtTY7BwGKsocaijwVjLbkjmEkc5+DRViDpRSgUXvs1atrlNAR5Z2We
	 OuACOmFuUE8R50/Y5ektY7vXfXSqirsMwJ02/1yxGzfQkj37tK1Dxeykji+N0bJ9lQ
	 oN7zBoqmiQXSg==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 07 Dec 2026 11:36:26 -0500
Subject: [PATCH v2 1/3] NFSD: don't recall a LOCALIO client's own
 delegations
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
Message-Id: <20261207-localio-deleg-v2-1-32ecf3eeeff1@kernel.org>
References: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
In-Reply-To: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, 
 Weston Andros Adamson <dros@primarydata.com>, 
 Mike Snitzer <snitzer@kernel.org>
Cc: Anna Schumaker <anna.schumaker@oracle.com>, linux-nfs@vger.kernel.org, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=16146; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=Y2NSs1fd21tECxsD+to85ZIqluTQQEWRyDuIB97MTpU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrFuCYPgD+q9RUZUN4NjjXzoqQ9MfZNbguEA7kU
 aX3eHkRGTCJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxbgmAAKCRAADmhBGVaC
 FRb7EACw9OfLLxAdT1YO/fLtQRo5TxVchzatLyhnriLO5DMg9J18hNky4uhUE5VDsT+/XNTmJye
 jlj9k52B8fbAOr+6B2QFeTLcbNREEMTQzcybs26WWcAxivmesuA5uWNYSsYjS6YCwHFpdcjHGlq
 onnOWfHq21398VzuoeXTC8KBregikYMDLx3Ai/964jRFrMbuLu5uIBKxokO7VqKXT0Jd8ulwnCS
 h53qMOizPsxF4RuwCztjuIRCVzIavk+NyHi/lJUvafZ1Y9IhG05RqitWiA4MkHduosUagNHartj
 bI+UVX72tNKhsRMuZoC/XrRIPU4VICFPnaDkGYnz6kDLOnu1H2uK1Qfkcj1Q1DJ+JAQssy67PIH
 UvD04n0HGCvW47oaUNedxzcj6//h8FkH3QHi0dEIyzufRipi7zumOgf0TBQjohgGz6jl59DpcSV
 nf7ws+0JlrYsZIEm0g2tv5AH77mdpJUQJHvaf30i7GWBRUV/qznlap3rKZ++fnDuzhlwcfpDvT5
 iZYjC5oEFGyC8R/sCk+N5kxwprLWCqqZ0LWWgndZAcIc/vRbQIPj0KAuznQWlsf6ILy69OaWDRb
 o98oj/A01IhlgRHrJ4muqP8pRjCAYVZsGr8uvwq/fr2FPcAh8h2XkEp7r6phTFn9TiBSssSunWW
 BzLMoyhTXWLLlWQ==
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
records that client ID against the current task, in a hash keyed by task
in the server's network namespace. When there is no svc_rqst,
nfsd_breaker_owns_lease() looks the task up in the namespace of the
client holding the delegation, and compares the ID with that client's.
This covers nfsd's own lease break and the one in do_dentry_open().
Other clients' delegations are still recalled, and so is every
delegation when the client ID is 0 or doesn't name the client holding
it. The hash is written on every LOCALIO nfsd_file cache miss, so it
gets its own cachelines at the end of struct nfsd_net.

An nfsd thread can do LOCALIO opens too, when it re-exports an NFS mount
of a local server and reads from or flushes it. Such an open isn't for
the client of the request being served, so nfsd records it in the
thread's nfsd_thread_local_info instead, even with a client ID of 0, and
nfsd_breaker_owns_lease() checks that before the svc_rqst.

The client itself isn't looked up or pinned. nfsd shutdown destroys
clients and frees the client tables without waiting for LOCALIO opens
in progress, and the delegation being broken pins its client anyway.

The client ID can't be inferred from the LOCALIO handshake: the I/O may
come from an NFSv3 nfs_client, as with flexfiles data servers, while the
delegation belongs to the NFSv4 client of the metadata server. Nothing
passes a client ID yet.

Fixes: fa4983862e50 ("nfsd: add LOCALIO support")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs_common/nfslocalio.c |   2 +-
 fs/nfsd/localio.c          |  12 +++-
 fs/nfsd/netns.h            |  14 +++++
 fs/nfsd/nfs4state.c        | 137 ++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfsd/nfsctl.c           |   2 +
 fs/nfsd/nfsd.h             |   4 ++
 fs/nfsd/state.h            |  26 +++++++++
 include/linux/nfslocalio.h |   2 +-
 8 files changed, 195 insertions(+), 4 deletions(-)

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
 
diff --git a/fs/nfsd/netns.h b/fs/nfsd/netns.h
index 16be473f2c04..f09d88085494 100644
--- a/fs/nfsd/netns.h
+++ b/fs/nfsd/netns.h
@@ -12,6 +12,7 @@
 #include <net/netns/generic.h>
 #include <linux/filelock.h>
 #include <linux/hashtable.h>
+#include <linux/list_bl.h>
 #include <linux/nfs4.h>
 #include <linux/percpu_counter.h>
 #include <linux/percpu-refcount.h>
@@ -64,6 +65,9 @@ enum {
  */
 #define NFSD_STATS_CB_OPS_NUM	(OP_CB_OFFLOAD + 1)
 
+/* Buckets in nfsd_net's hash of LOCALIO opens in progress, as a power of 2 */
+#define NFSD_LOCALIO_BREAKER_HASH_BITS	6
+
 /*
  * Represents a nfsd "container". With respect to nfsv4 state tracking, the
  * fields of interest are the *_id_hashtbls and the *_name_tree. These track
@@ -281,6 +285,16 @@ struct nfsd_net {
 	siphash_key_t		*fh_key;
 
 	struct nfsd_net_cb	*nfsd_cb;
+
+#if IS_ENABLED(CONFIG_NFS_LOCALIO)
+	/*
+	 * LOCALIO opens in progress outside nfsd threads, hashed by task:
+	 * struct nfsd_localio_breaker. Written on each LOCALIO nfsd_file
+	 * cache miss, so kept off the cachelines of the fields above.
+	 */
+	struct hlist_bl_head	localio_breakers[1 << NFSD_LOCALIO_BREAKER_HASH_BITS]
+						____cacheline_aligned_in_smp;
+#endif
 };
 
 /* Simple check to find out if a given net was properly initialized */
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..cf03dfbdcfe8 100644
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
@@ -4150,6 +4151,133 @@ find_confirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
 	return find_client_in_id_table(tbl, clid, sessions);
 }
 
+#if IS_ENABLED(CONFIG_NFS_LOCALIO)
+/* Bucket of @nn's LOCALIO breaker hash that the current task's record is in */
+static struct hlist_bl_head *nfsd4_localio_breaker_head(struct nfsd_net *nn)
+{
+	return &nn->localio_breakers[hash_ptr(current,
+					      NFSD_LOCALIO_BREAKER_HASH_BITS)];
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
+ * Outside nfsd threads, @b goes in a hash in @net, keyed by task, which is
+ * only looked up when a lease is broken outside an nfsd thread. An nfsd
+ * thread can also open files for LOCALIO, when it re-exports an NFS mount
+ * of a local server. Then @b overrides the client of the request being
+ * served, even when @clientid is 0, since the open is not for that client.
+ *
+ * Only the ID is recorded. The client isn't looked up or pinned: nfsd
+ * shutdown destroys clients while LOCALIO opens may still be in progress.
+ * A delegation pins its client, so nfsd_breaker_owns_lease() compares the
+ * ID with the client of the delegation being broken instead.
+ */
+void nfsd4_localio_breaker_begin(struct net *net, u64 clientid,
+				 struct nfsd_localio_breaker *b)
+{
+	struct svc_rqst *rqstp = nfsd_current_rqst();
+	__be64 raw = cpu_to_be64(clientid);
+	struct hlist_bl_head *head;
+
+	BUILD_BUG_ON(sizeof(b->clid) != sizeof(raw));
+	/* The clientid4 goes on the wire as the raw bytes of a clientid_t */
+	memcpy(&b->clid, &raw, sizeof(b->clid));
+	/* No client is in a NULL net: an ID of 0 matches no client */
+	b->net = clientid ? net : NULL;
+	b->task = current;
+	INIT_HLIST_BL_NODE(&b->node);
+
+	if (rqstp) {
+		struct nfsd_thread_local_info *ntli = rqstp->rq_private;
+
+		b->prev = ntli->ntli_localio;
+		ntli->ntli_localio = b;
+		return;
+	}
+	if (!clientid)
+		return;
+	head = nfsd4_localio_breaker_head(net_generic(net, nfsd_net_id));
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
+	struct svc_rqst *rqstp = nfsd_current_rqst();
+	struct hlist_bl_head *head;
+
+	if (rqstp) {
+		struct nfsd_thread_local_info *ntli = rqstp->rq_private;
+
+		ntli->ntli_localio = b->prev;
+		return;
+	}
+	if (hlist_bl_unhashed(&b->node))
+		return;
+	head = nfsd4_localio_breaker_head(net_generic(b->net, nfsd_net_id));
+	hlist_bl_lock(head);
+	hlist_bl_del(&b->node);
+	hlist_bl_unlock(head);
+}
+
+/* Is LOCALIO open record @b for @clp? */
+static bool nfsd4_localio_breaker_owns(struct nfsd_localio_breaker *b,
+				       struct nfs4_client *clp)
+{
+	/* Client IDs are only unique within one server */
+	return b->net == clp->net && same_clid(&b->clid, &clp->cl_clientid);
+}
+
+/* Is the current task, not an nfsd thread, a LOCALIO open for @clp? */
+static bool nfsd4_localio_breaker_is(struct nfs4_client *clp)
+{
+	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
+	struct hlist_bl_head *head = nfsd4_localio_breaker_head(nn);
+	struct nfsd_localio_breaker *b;
+	struct hlist_bl_node *pos;
+	bool ret = false;
+
+	/* The current task's own record, if any, was added by this task */
+	if (hlist_bl_empty(head))
+		return false;
+	hlist_bl_lock(head);
+	hlist_bl_for_each_entry(b, pos, head, node) {
+		if (b->task == current) {
+			ret = nfsd4_localio_breaker_owns(b, clp);
+			break;
+		}
+	}
+	hlist_bl_unlock(head);
+	return ret;
+}
+#else
+static bool nfsd4_localio_breaker_owns(struct nfsd_localio_breaker *b,
+				       struct nfs4_client *clp)
+{
+	return false;
+}
+
+static bool nfsd4_localio_breaker_is(struct nfs4_client *clp)
+{
+	return false;
+}
+#endif
+
 static struct nfs4_client *
 find_unconfirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
 {
@@ -6551,9 +6679,16 @@ static bool nfsd_breaker_owns_lease(struct file_lease *fl)
 		return false;
 
 	rqst = nfsd_current_rqst();
+	/* Not an nfsd thread: maybe a LOCALIO open */
+	if (!rqst)
+		return nfsd4_localio_breaker_is(dl->dl_stid.sc_client);
+	ntli = rqst->rq_private;
+	/* A LOCALIO open by this nfsd thread isn't for the request's client */
+	if (ntli->ntli_localio)
+		return nfsd4_localio_breaker_owns(ntli->ntli_localio,
+						  dl->dl_stid.sc_client);
 	if (!nfsd_v4client(rqst))
 		return false;
-	ntli = rqst->rq_private;
 	clp = *ntli->ntli_lease_breaker;
 	return dl->dl_stid.sc_client == clp;
 }
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index b4411b253ad8..7a015c51315f 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -3068,6 +3068,8 @@ static __net_init int nfsd_net_init(struct net *net)
 #if IS_ENABLED(CONFIG_NFS_LOCALIO)
 	spin_lock_init(&nn->local_clients_lock);
 	INIT_LIST_HEAD(&nn->local_clients);
+	for (i = 0; i < ARRAY_SIZE(nn->localio_breakers); i++)
+		INIT_HLIST_BL_HEAD(&nn->localio_breakers[i]);
 #endif
 	return 0;
 
diff --git a/fs/nfsd/nfsd.h b/fs/nfsd/nfsd.h
index 8b4bed37b46b..3ece031a91bb 100644
--- a/fs/nfsd/nfsd.h
+++ b/fs/nfsd/nfsd.h
@@ -52,8 +52,12 @@ extern atomic_t			nfsd_th_cnt;		/* number of available threads */
 
 extern const struct seq_operations nfs_exports_op;
 
+struct nfsd_localio_breaker;
+
 struct nfsd_thread_local_info {
 	struct nfs4_client	**ntli_lease_breaker;
+	/* LOCALIO open in progress in this thread, see nfsd_open_local_fh() */
+	struct nfsd_localio_breaker *ntli_localio;
 	int			ntli_cachetype;
 };
 
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 7afdf6ef6727..c6f1dd1f6b8a 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -38,6 +38,7 @@
 
 #include <linux/filelock.h>
 #include <linux/idr.h>
+#include <linux/list_bl.h>
 #include <linux/refcount.h>
 #include <linux/sunrpc/svc_xprt.h>
 
@@ -997,12 +998,30 @@ static inline void get_nfs4_file(struct nfs4_file *fi)
 }
 struct nfsd_file *find_any_file(struct nfs4_file *f);
 
+/*
+ * A LOCALIO open runs in the NFS client's task, not in an nfsd thread, so
+ * the lease breaks it causes can't be tied to an NFSv4 client through the
+ * svc_rqst. This records which client the task is opening the file for.
+ * An nfsd thread that re-exports an NFS mount can do LOCALIO opens too;
+ * then the record overrides the client of the request being served.
+ */
+struct nfsd_localio_breaker {
+	struct hlist_bl_node	node;	/* in nfsd_net's hash, not in nfsd */
+	struct nfsd_localio_breaker *prev; /* in nfsd: one being overridden */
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
 #else
 static inline void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 {
@@ -1021,6 +1040,13 @@ static inline int nfsd_net_cb_init(struct nfsd_net *nn)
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
 #endif
 
 /* grace period management */
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 914246e3f342..6b4746dde88a 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -78,7 +78,7 @@ struct nfsd_localio_operations {
 						const struct cred *,
 						const struct nfs_fh *,
 						struct nfsd_file __rcu **pnf,
-						const fmode_t);
+						const fmode_t, u64 clientid);
 	struct net *(*nfsd_file_put_local)(struct nfsd_file __rcu **);
 	struct file *(*nfsd_file_file)(struct nfsd_file *);
 	void (*nfsd_file_dio_alignment)(struct nfsd_file *,

-- 
2.56.1

