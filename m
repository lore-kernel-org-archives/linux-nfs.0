Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661405;
	b=NzYz15KXqYc3N9WxFOH3Hi2RMzeb1ML73k2tK4yNodTD0Bq18Xm6JM1ACpBCrV3MN8LZ
	 12lmhPe7L8M/m2uERc+Z+ZcgRZyCpnvKpI0K8GGcusylBbLfuDLfBMzdNdnPyu2oSM4i9
	 QaExlQ7EuGlb3+LBYssGf7h/CSKJdlpLXmk9EZreCEyEx+5OCo1XaCIFQr01No7BOuNh3
	 yzZIAiK4pXFUnEfHAsGz3kKEgPBIcG3KfZx+poDAow6BWVHmaqe+FxG5j1y6jZUrheCQM
	 Maa9xkiCj+YyxAppCsiFNvSVAw62ztcZ6bQayPUdETcWo2x1HD5UVmYLd4MZ6GUdHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661405;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4D3mWHY80JT5mK3g9t/TZLX0g/3x+TakKqoMAyUQnJY=;
	b=hNqGxb/fKP5dKBN2FLL0S6ZOSRuxDVN96psOmYLG3y6RHKhgrAWMW99owrTd8kzy2s+n
	 JRYYbr9YmBlSztrjjezp2r0kM8eCuebtDvPaU8JEjX/FrUxL0y7PKBj3MuRZQvC5F6fEK
	 vPlubzC7rpL6bty836qGtL1dKp8aU4Vvhlv4D3d5FnmHMMTMA/GFi/zdlyS2DcehuYt+o
	 vt+KvnEngq/Yg4T1dQhBsCEoKjqaYwS2/qx12hWTQSCeHDvmv1y2Qz8TeYTqrY2bTfRRV
	 rQ32mREw+cWaxgG7A/sSUMvXW+tGIPt4IJFYulMOgkKoBqrPIFl4W2dxF0cVb0uOETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHJlkVL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2427606A335
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 16:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHJlkVL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FA11F00A11;
	Mon,  7 Dec 2026 16:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661404;
	bh=4D3mWHY80JT5mK3g9t/TZLX0g/3x+TakKqoMAyUQnJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BHJlkVL3Ko35oxdpD7I86oPhZGKubZ4+dHbNkeKX6gXBraV8JAPScB5aTX48Nj0n5
	 ROYU8qPbZAD2AsZFC4BLEHyWr1ccbDt2NXtPwhME7ujzXNIIPYTJZRFxQVXm0CJkfS
	 V8l6MbHTcEPq70h9c++j4vX2bFxU73LYqHBh9vIPh0SNrSNq6Hy7V0wJjwp9iq49MN
	 41YaH8F9PtKfoOUnqMbio/yHVSK2dfw+1/y216UqGAaPGR20dLHFqtsdehjiUMYv35
	 pGrPXjj6TE+DPd9ewNVGRr7ZKb29u4XdZ1Y6BS0a03WO8FXMWfI8aOMvpwAblytPhJ
	 gH822qPy9x+gA==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 07 Dec 2026 11:36:27 -0500
Subject: [PATCH v2 2/3] NFS: tell nfsd which client a LOCALIO open is for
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
Message-Id: <20261207-localio-deleg-v2-2-32ecf3eeeff1@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9102; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=7heBHIwkt43vwEUDwW06knEoQWXV1CXEC2vtEzvGK/Y=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrFuCYUNWaqsTvm54EpCrfRjKQl0QY93P13D3y9
 qUT5CwvtQ6JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxbgmAAKCRAADmhBGVaC
 FduTD/9ZZTVAXUhZxFUe/efJkgYf+IFHxhc3e+uMzqFggGxtMVDwMQzCCXrlzRVD6u54V/UOjBq
 c1j+NymPiu/GKZKyUZdzNOmq7spXiuHljvQXhz+ga7SNs6FQY237CWco7ZfxKpipsYJNLhpJ/4O
 80uoz2093yarrNIqAlr/y303HpoOjs9PFLGwtmt83GCbU5KSPGppFJd1LstAPM9LE4UDx9aGl0S
 ckTE4UxG2hWVKOPvrfY3lSODnBkROiHd/LiXXuDHT0JmGw/z9dwcj3xHzhtzyyW1XDmCzxJ0zAo
 EF9FPSY1MmK0H0vr13LVqozwI+ivU8DSBF4EdE4KyEQNwmKAxP7n7w3tPIpv730rOFErF3OMzaC
 jDhTby6OpKW5nWCIRRbH8NExm6SQ1cwxDXRRkS5aqMjaRcyTZK//Xdj/xFdw0kQ6OOAnUSn+LVG
 wTT7hrHsKcuMP1UMHhjJyPYpZ7X2C+3kNAecQ33/PHcvUY3Owc4ECir62biHmvkXyi7Un4kBXtB
 R8Lm8EARtGmOedalaiR7A5trMIHq61yXlN5mrRb1gJp2XKRl+JvIWu+NQw2q+3lRWLZKuu9qsCi
 VLgEPGSuO1jnYBZv5F0H11pPGaLr90PNmzzve6KGPgYFZmsjWyCn0C6yaAc7NgsO7kHbUOZ22pU
 3CPIZPNvpCZlTig==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Pass nfsd the NFSv4 client ID of the client whose open state covers a
LOCALIO read, write or commit, so that opening the file doesn't recall
that client's own delegations. nfs_local_open_fh() gets a second client
argument for this. For ordinary I/O it is the client the I/O goes
through; for NFSv3 mounts it yields no client ID, and nothing changes.
nfs_open_local_fh() only passes the ID on if that client talks to the
nfsd instance it has pinned for the open, since client IDs are only
unique within a server.

flexfilelayout passes NULL for now.

Fixes: fa4983862e50 ("nfsd: add LOCALIO support")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/flexfilelayout/flexfilelayout.c |  3 ++-
 fs/nfs/internal.h                      |  7 +++---
 fs/nfs/localio.c                       | 39 +++++++++++++++++++++++++++-------
 fs/nfs/pagelist.c                      |  2 +-
 fs/nfs/write.c                         |  3 ++-
 fs/nfs_common/nfslocalio.c             | 13 ++++++++++--
 include/linux/nfslocalio.h             |  3 ++-
 7 files changed, 53 insertions(+), 17 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 5c289737366f..8ed5f96e9706 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -173,7 +173,8 @@ ff_local_open_fh(struct pnfs_layout_segment *lseg, u32 ds_idx, u32 dss_id,
 #if IS_ENABLED(CONFIG_NFS_LOCALIO)
 	struct nfs4_ff_layout_mirror *mirror = FF_LAYOUT_COMP(lseg, ds_idx);
 
-	return nfs_local_open_fh(clp, cred, fh, &mirror->dss[dss_id].nfl, mode);
+	return nfs_local_open_fh(clp, NULL, cred, fh, &mirror->dss[dss_id].nfl,
+				 mode);
 #else
 	return NULL;
 #endif
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 5af6a032f145..415c5c4d0d8f 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -474,6 +474,7 @@ struct nfs_local_dio {
 extern void nfs_local_probe_async(struct nfs_client *);
 extern void nfs_local_probe_async_work(struct work_struct *);
 extern struct nfsd_file *nfs_local_open_fh(struct nfs_client *,
+					   const struct nfs_client *,
 					   const struct cred *,
 					   struct nfs_fh *,
 					   struct nfs_file_localio *,
@@ -491,9 +492,9 @@ extern bool nfs_server_is_local(const struct nfs_client *clp);
 static inline void nfs_local_probe(struct nfs_client *clp) {}
 static inline void nfs_local_probe_async(struct nfs_client *clp) {}
 static inline struct nfsd_file *
-nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
-		  struct nfs_fh *fh, struct nfs_file_localio *nfl,
-		  const fmode_t mode)
+nfs_local_open_fh(struct nfs_client *clp, const struct nfs_client *state_clp,
+		  const struct cred *cred, struct nfs_fh *fh,
+		  struct nfs_file_localio *nfl, const fmode_t mode)
 {
 	return NULL;
 }
diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 7f8d794581a3..c38476d1a8c8 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -334,6 +334,23 @@ static inline void nfs_local_file_put(struct nfsd_file *localio)
 	nfs_to_nfsd_file_put_local(&nf);
 }
 
+/*
+ * The NFSv4 client ID of @state_clp, so that nfsd doesn't recall that
+ * client's own delegations, or 0 if there is none. nfs_open_local_fh()
+ * only passes it on if @state_clp talks to the server it opens the file
+ * on, since client IDs are only unique within one server.
+ */
+static u64 nfs_local_clientid(const struct nfs_client *state_clp)
+{
+#if IS_ENABLED(CONFIG_NFS_V4)
+	if (!state_clp || state_clp->rpc_ops->version != 4)
+		return 0;
+	return state_clp->cl_clientid;
+#else
+	return 0;
+#endif
+}
+
 /*
  * __nfs_local_open_fh - open a local filehandle in terms of nfsd_file.
  *
@@ -341,16 +358,18 @@ static inline void nfs_local_file_put(struct nfsd_file *localio)
  * Caller must release returned nfsd_file with nfs_to_nfsd_file_put_local().
  */
 static struct nfsd_file *
-__nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
-		    struct nfs_fh *fh, struct nfs_file_localio *nfl,
-		    struct nfsd_file __rcu **pnf,
+__nfs_local_open_fh(struct nfs_client *clp, const struct nfs_client *state_clp,
+		    const struct cred *cred, struct nfs_fh *fh,
+		    struct nfs_file_localio *nfl, struct nfsd_file __rcu **pnf,
 		    const fmode_t mode)
 {
 	int status = 0;
 	struct nfsd_file *localio;
 
 	localio = nfs_open_local_fh(&clp->cl_uuid, clp->cl_rpcclient,
-				    cred, fh, nfl, pnf, mode);
+				    cred, fh, nfl, pnf, mode,
+				    state_clp ? &state_clp->cl_uuid : NULL,
+				    nfs_local_clientid(state_clp));
 	if (IS_ERR(localio)) {
 		status = PTR_ERR(localio);
 		switch (status) {
@@ -371,12 +390,16 @@ __nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
  * First checking if the open nfsd_file is already cached, otherwise
  * must __nfs_local_open_fh and insert the nfsd_file in nfs_file_localio.
  *
+ * @clp is the client the I/O is done through. @state_clp is the NFSv4
+ * client whose open state covers it, if any: the same client for NFSv4
+ * I/O, the metadata server's client for pNFS I/O to a data server.
+ *
  * Returns a pointer to a struct nfsd_file or NULL.
  */
 struct nfsd_file *
-nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
-		  struct nfs_fh *fh, struct nfs_file_localio *nfl,
-		  const fmode_t mode)
+nfs_local_open_fh(struct nfs_client *clp, const struct nfs_client *state_clp,
+		  const struct cred *cred, struct nfs_fh *fh,
+		  struct nfs_file_localio *nfl, const fmode_t mode)
 {
 	struct nfsd_file *nf, __rcu **pnf;
 
@@ -390,7 +413,7 @@ nfs_local_open_fh(struct nfs_client *clp, const struct cred *cred,
 	else
 		pnf = &nfl->ro_file;
 
-	nf = __nfs_local_open_fh(clp, cred, fh, nfl, pnf, mode);
+	nf = __nfs_local_open_fh(clp, state_clp, cred, fh, nfl, pnf, mode);
 	if (IS_ERR(nf))
 		return NULL;
 	return nf;
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index 71f0ce2bc4ea..2219c0595083 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -1009,7 +1009,7 @@ static int nfs_generic_pg_pgios(struct nfs_pageio_descriptor *desc)
 		struct nfs_client *clp = NFS_SERVER(hdr->inode)->nfs_client;
 
 		struct nfsd_file *localio =
-			nfs_local_open_fh(clp, hdr->cred, hdr->args.fh,
+			nfs_local_open_fh(clp, clp, hdr->cred, hdr->args.fh,
 					  &hdr->args.context->nfl,
 					  hdr->args.context->mode);
 
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 0b42d31f7a75..6f70bcb6775e 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -1782,7 +1782,8 @@ nfs_commit_list(struct inode *inode, struct list_head *head, int how,
 	if (NFS_SERVER(inode)->nfs_client->cl_minorversion)
 		task_flags = RPC_TASK_MOVEABLE;
 
-	localio = nfs_local_open_fh(NFS_SERVER(inode)->nfs_client, data->cred,
+	localio = nfs_local_open_fh(NFS_SERVER(inode)->nfs_client,
+				    NFS_SERVER(inode)->nfs_client, data->cred,
 				    data->args.fh, &data->context->nfl,
 				    data->context->mode);
 	return nfs_initiate_commit(NFS_CLIENT(inode), data, NFS_PROTO(inode),
diff --git a/fs/nfs_common/nfslocalio.c b/fs/nfs_common/nfslocalio.c
index e77e42c2d567..676cd350a82b 100644
--- a/fs/nfs_common/nfslocalio.c
+++ b/fs/nfs_common/nfslocalio.c
@@ -335,7 +335,8 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *uuid,
 		   struct rpc_clnt *rpc_clnt, const struct cred *cred,
 		   const struct nfs_fh *nfs_fh, struct nfs_file_localio *nfl,
 		   struct nfsd_file __rcu **pnf,
-		   const fmode_t fmode)
+		   const fmode_t fmode, const nfs_uuid_t *state_uuid,
+		   u64 clientid)
 {
 	struct net *net;
 	struct auth_domain *dom;
@@ -362,10 +363,18 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *uuid,
 	dom = uuid->dom;
 	kref_get(&dom->ref);
 	spin_unlock(&uuid->lock);
+	/*
+	 * @clientid belongs to the client that @state_uuid is for. Client IDs
+	 * are only unique within one server, so drop it unless that client
+	 * talks to the server just pinned.
+	 */
+	if (state_uuid != uuid &&
+	    (!state_uuid || rcu_access_pointer(state_uuid->net) != net))
+		clientid = 0;
 	rcu_read_unlock();
 	/* We have an implied reference to net thanks to nfsd_net_try_get */
 	localio = nfs_to->nfsd_open_local_fh(net, dom, rpc_clnt, cred,
-					     nfs_fh, pnf, fmode, 0);
+					     nfs_fh, pnf, fmode, clientid);
 	if (!IS_ERR(localio) && nfs_uuid_add_file(uuid, nfl) < 0) {
 		/*
 		 * Delete the cached file when racing with nfs_uuid_put().
diff --git a/include/linux/nfslocalio.h b/include/linux/nfslocalio.h
index 6b4746dde88a..5a92a0ca955b 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -92,7 +92,8 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *,
 		   struct rpc_clnt *, const struct cred *,
 		   const struct nfs_fh *, struct nfs_file_localio *,
 		   struct nfsd_file __rcu **pnf,
-		   const fmode_t);
+		   const fmode_t, const nfs_uuid_t *state_uuid,
+		   u64 clientid);
 
 static inline void nfs_to_nfsd_net_put(struct net *net)
 {

-- 
2.56.1

