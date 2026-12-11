Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991536;
	b=Yj5P7CdNY+UmJ+WoIPJAMS+buXi37tk/KzU1jQFPErYPLjKMMHOQCUG7WUgae7rWbQRQ
	 SgBfCm7evtU1HDOF0B68JITk5gFubwZXLM/ySgpRWWkWreqFkgXIk0iOGtbyrHy0GA4T/
	 q08Gj6kfetBZJjkVjUS3ti+Kr6TPbc0Hkqgv4R09gWVbr9y23+CGa5ojItRJLW1BT/M4V
	 bsHiW7J82xLkT+Zcdo1W39NEm/LPjPIA1+JstlIR4OGMcZ7ka+YxDWWGQWa4/eZl+dBkS
	 mRrCKBu7Rfkg6eViehWhMROmXvUC6in1lRpjrObOEH7Xp/MGS0ubODZJvXoMtUkC7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991536;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eJrSrTfwPf27T1z6YnlXM6R7PSKsj5WWNC1bPI3d2lE=;
	b=xWWHPuNHU09/fAfeA4UYSDy1aSmhFLTGPH5REHuTLhZf81fRS/Q2Aw8af4wUf5uEkkMH
	 aL8pXcbHCfwdoQQb/PsDA0ucAl0WTL/0H0KHuyqMoHhQhdkp+fFZj9esziOSrPDVLax5y
	 FcTuVyZU7CFn2jFuRWhUGqcdX2FqXUv9gzdtzGQXeBmQvarcDSMWXyME3TgUzLQ1JlIAk
	 95hIvU+Lun5dybEF0e1SxbrQoqLcnP/bKTZ05y52LpK1QboFI3IzKvbkQIekFBIfdlqRL
	 d9uTUfWN6HqHHT20wKBTcVttk2MlDey2C+alIbIEjXRMyDZFVGQcqqoRrJ/77P/FEcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOxT9B5R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17386606A325
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 12:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOxT9B5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC18D1F00A07;
	Fri, 11 Dec 2026 12:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991535;
	bh=eJrSrTfwPf27T1z6YnlXM6R7PSKsj5WWNC1bPI3d2lE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AOxT9B5RfCMJdpHOvmu8IdlAafrc11UpWkoFg0kUfG+i7vwtdli9owgRqUqau3eKt
	 8OE/1kivvw0bIjc8p5HDE/qIT1O/uqIOFTIYSmHhLnB21QP4fUKtim3PlmLEb9P080
	 2uSJDzvIUxEgEU07sOQRc3nw7j8YFQVJF1CtFevGcJe73kkKx06gqJCX8+g+tTaS9k
	 Tz8RTXo9f5LTc8Y2g/dL/j+1Q5HLkvXbjnekv+1KkXGSVrTWUb5xS8X6qWfD8oD+r7
	 t3jsrTUq+7ThZCNoR5d4jE30u2q5GQlWhT1ey5V9XIFr0TxF7XdNXPVvdCPfmxb7m0
	 4Af2mR9vsrwmQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 07:18:41 -0500
Subject: [PATCH v4 4/5] NFS: tell nfsd which client a LOCALIO open is for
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
Message-Id: <20261211-localio-deleg-v4-4-6aeec7255516@kernel.org>
References: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
In-Reply-To: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9161; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=fSIR+N1QYX5HP0YVeTi7HVyob5wwiqJejx1+HN519eE=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrG+oqW16DLx8G4ix7abnafGCujTKUKXr/ymz9R
 appSiMkVHmJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxvqKgAKCRAADmhBGVaC
 FUhXD/9Debhg7JoTzuT0yCrJLB8PdOVOFpeCq5bnEeZwUKc4z/tJximCVa0hDo9SOAl33cSoEgB
 KxvxS7HMvQMaO7LQF4x2dbjmVyuRP5SXXEYHrTs5Es2kvT3VpxJeWwBmg5jxCf9GClPaBuS5ALf
 MOYh0L8+4mLHEIaLT6R1cS/XpXNPrMM+htVXu0LqhbeVRYFyAGlMWmUoGPvBiKF4++xF0aGq3UL
 Yvlszb47i4LK2tZkgCfiVPcTot3ByFlUdB6TAt15AzwZXpISSzebW4z+4HbBrM/BVlZdk/ZSj+2
 RPcMU9IEEodWxQKhyCJBXdHABOGpqBsbCRIfH1lat54CWcoiN0iM6YagjZ+EHb2d7URPs1echyo
 oF9L+tMaXZV4Av+Wt/FsG0YP+UW4S600Nx/l/PgClqGAyYAtj+IzkC4WFRqI+VndebCuKNPVfpP
 4Z3DlrCJqZjBZwRvbld1A68HGP92bmNUc7n1lUTpsjcnjq43uyURjOBC4nfRKlf7yIsNd+lx3cf
 SpP10J7/nHpvxu3kcGbX17W+Z8MGg9qsLSPCbJWuisEVfpwrk21/QmaxwQHoI6C4nYkFYteXuVy
 jiscUQqWsoqwBE784Zoq0d38WUpUcbkAPJJZO4RPP1pAzbQ318B3/3FRwXMyO/6icS8LwYw7txP
 zPFFMGYmWHSUG/g==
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
Acked-by: Anna Schumaker <anna.schumaker@hammerspace.com>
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
index 53c32d8a2401..fd1326c54266 100644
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
index 847bd99f404f..90c80c0ecb2b 100644
--- a/include/linux/nfslocalio.h
+++ b/include/linux/nfslocalio.h
@@ -93,7 +93,8 @@ struct nfsd_file *nfs_open_local_fh(nfs_uuid_t *,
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

