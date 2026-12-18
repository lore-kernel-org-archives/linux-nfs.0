Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598014;
	b=ntETBcZn1AEZNKwnECMnMXaz5/muYG2t+46rA037aVprYNz1SMwj3VIL4S4+Bc7SJnNs
	 twsPI1TcnZVqq5A3ReQVp5+OAlBRMaKUXBIwBlbk6KxujZwck5OsQndSQnYi2P7+u8nEq
	 6XYa0rRTUnodxQpmacMktZ2JfxGFaGcyhWzARs00KgbOskWftHcUlQ8j01cItv2/fnRD5
	 gLB7R/0wc2tfvc5+PKDr+cisYCYsf0Vr+1V/Ks66w0K16fMwpssd8OpjASGhvXtiuBGGF
	 8hw74mEnw4IXcJUgnfwfgZoDqPkS2xq+ztTpMicf9Mb8ISqQC5T8MUVxhQX7QgwxaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598014;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p0cyr1p3gxsVkKdL8bcQYMiXQSkB/SkDf6xwURiVBrc=;
	b=SWSEt1OZDWaObmGb/M/2p6hgMOtt9UgPgDs/RhEULXurEJN8SSZ3AoAo74O0WjRFniah
	 6QJj8lIO/9SqdFJhpsF+TYAiKWmKZGTMzeP4gsI+qA80JFaFejZEe03Cz5Np7oIUvvYuX
	 OZ4k27YrlO4dhxtjlpCeROV/+XPM/Npa3SHU6l9X7TEYksCONRv++dEvSUhXCv2eWjuha
	 jf2+sNT0oCWfwu5nePk1kR0G59/vxLqcIKKjFGFyGLx3jbEDWCq3/0XITzN1Kb85gbjKA
	 mmoTKSBrSFnBKCwrhD7EjKRHOy17jj+sjdgogGejHXYx36y1ZKQHhJ+j3KzFt9qlYDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2kO3fsg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BF0606A6AD;
	Fri, 18 Dec 2026 12:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2kO3fsg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502291F008B4;
	Fri, 18 Dec 2026 12:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598014;
	bh=p0cyr1p3gxsVkKdL8bcQYMiXQSkB/SkDf6xwURiVBrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=d2kO3fsglSiiAeKSVrNzNCvi8LRd4IcJZJK2ifQCC+CZvYIYpZJnkIBYuJ0U9EKQ0
	 FQbXEhaE/QD/jgUL/xi7kOjl08o1XaXNi/rimSj1uyOfFbCx1eESKmJW5Y4liZPjZ/
	 vpzsRAvAhRfLa3BcdhEQMLeju9jFY8HInXPgjMQyFR4LutFvvzwQjBaihmaJ4sC6Iz
	 8EHN95vod7ba/ZSbLoSYZS0Syk2zl+gtk5YCL3HTWSCh8MeblZ4vEPPcrs78LhHQpK
	 a4PpSVvPDycbXRCBJi0Yin1HPmkICuV/fG/nBi5XM/ccCv5r1orUv9WIxcDQiIcSE/
	 uUc85HnHmq7UQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:25 -0500
Subject: [PATCH v3 16/26] NFS: allow a write delegation to be held across a
 REMOVE or RENAME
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
Message-Id: <20261218-nfs-write-congestion-v3-16-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=15093; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=q3fwcenaPNsqwQWGLsy6Mnhae4VdgJwDM0kLq7Fm3oA=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsnmTFH1Wi754awdnYYontgnw646IldpCWQ9
 fDEu7t46LmJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJwAKCRAADmhBGVaC
 FXK7EACMDfTygEEEmce75QlY7ew9+InE2pnPtkHJ8M7mAKuxNx08dULm/Dxx7CEy1sKXZH81INA
 7uKdCJpnxOqABnhcuOjRT/DIaIcKais030N87cke2+zQTb3YFs2cNf1Ftk9kClv3/9CsWGySr+N
 ZB5TOlROJzcNg++7uTkBccNIoaEjNBO/B4gCSQXjR/QLeDoEnI3Dp4SQZETC+87OdiqbdVlOa9h
 qnbtWBaEx3PvoOXVSki91iLffFpia06S0Wt/dmfLiWPP/LStc+oJNTJ3ZzBI4ScEnjLPs3ux5at
 /+wMviGyW+gy2ag0d7FPBsW/8RW5gGLnWplS8v3r731cpUMyiMc+jRCn0PYMNIg7yqTQISVLtHq
 L7gezbxDXavwGsBXd1mVDbgjErh0EfMRZkrx+qbDL9ItAjnzoXabdIeIccoclvzMcW7075q4JK1
 9A+G0sR3TZDqCETlBb2139MMsGO2+jD2Gl9xmyv5HFNxLsnPtaPhXCoDkPGu5NmmMMNNkvg/VGz
 bsXRZcvaH1pygX3HRBSk1P07LlHKMGXsHgviHnJqg6RHiqIbxaezJ6jVPCtt8g/Jb4xpsLiSVaC
 T59GrmNb9kMC7PlSa3sRlTrxDqKS9dp28bFRxRgv9nfyAjnRGHu7SR4dG65/MPUSxqFUMlRWRxS
 AA17pQjy0CiejMw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A client that holds a write delegation knows that no other client can
add or remove a link to the file without recalling it, so the cached
i_nlink is reliable. To act on that, a caller that removes what it
thinks is the file's last link must keep the delegation until the
REMOVE, or the RENAME over the file, is done. If the delegation went
back first, another client could add a link in between.

Add a way to do that:

- nfs4_inode_hold_delegation() takes over the return of the write
  delegation without returning it, by setting NFS_DELEGATION_RETURNING
  along with a new NFS_DELEGATION_HELD flag. No other return of it can
  start, so if a LINK from another client recalls it, the LINK waits
  until the REMOVE is done and then fails, as the file has no links
  left. The REMOVE or RENAME's own return of the delegation finds the
  return taken and does nothing, so it doesn't write back. Taking over
  the return is split out of nfs_start_delegation_return() into
  nfs_delegation_take_return(), so that both share it.

- nfs4_inode_return_held_delegation() ends the hold. If @discard is
  set (the last link is gone), it returns the delegation without
  writing back and without waiting for the I/O in flight, which
  finishes on its own under the open stateid. It then drops the file's
  cached writes with nfs_discard_folios(), but only if the server took
  the DELEGRETURN with NFS4_OK, and no file has been opened on the
  inode meanwhile, as one can be by filehandle. Otherwise the file
  keeps its data, and the state manager returns the delegation as it
  does any other.

A CB_RECALL of a held delegation gets NFS4_OK, and starts no other
return. Otherwise it would get NFS4ERR_BAD_STATEID, as a recall does
while any return is in progress, and RFC 8881 Section 20.2.4 says that
a reply other than NFS4_OK or NFS4ERR_DELAY completes the recall: the
server could then let the LINK go ahead. With NFS4_OK, the recall stays
pending until the DELEGRETURN that ends the hold. If that return fails,
the state manager retries it.

The server can still revoke a held delegation, if the hold lasts longer
than the lease (for example, when the REMOVE waits behind many WRITEs on
a slow link). It can then let the other client's LINK go ahead, and the
REMOVE no longer removes the last link. The client learns of the
revocation only later, from the SEQUENCE status flags, so checking
NFS_DELEGATION_REVOKED before the discard is not enough. But a
DELEGRETURN that gets NFS4_OK after the REMOVE shows that the delegation
was still valid when the REMOVE was done. nfs4_delegreturn_done()
reports NFS4ERR_DELEG_REVOKED and similar errors as success, so
_nfs4_proc_delegreturn() now records an NFS4_OK reply in a new
NFS_DELEGATION_RETURN_OK flag.

The return then comes after the name is gone, so the client must
reclaim any open state by filehandle: holding the delegation needs
NFS_CAP_ATOMIC_OPEN_V1, which rules out NFSv4.0.

Both are exposed as new nfs_rpc_ops, so that the generic code in dir.c
can use them. There are no callers yet.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/callback_proc.c  |  12 +++-
 fs/nfs/delegation.c     | 178 +++++++++++++++++++++++++++++++++++++++++++++---
 fs/nfs/delegation.h     |   5 ++
 fs/nfs/nfs4proc.c       |  11 +++
 include/linux/nfs_xdr.h |   2 +
 5 files changed, 198 insertions(+), 10 deletions(-)

diff --git a/fs/nfs/callback_proc.c b/fs/nfs/callback_proc.c
index b8066b568967..c014fa691247 100644
--- a/fs/nfs/callback_proc.c
+++ b/fs/nfs/callback_proc.c
@@ -90,6 +90,7 @@ __be32 nfs4_callback_recall(void *argp, void *resp,
 	struct cb_recallargs *args = argp;
 	struct inode *inode;
 	__be32 res;
+	int err;
 	
 	res = htonl(NFS4ERR_OP_NOT_IN_SESSION);
 	if (!cps->clp) /* Always set for v4.0. Set in cb_sequence for v4.1 */
@@ -107,8 +108,15 @@ __be32 nfs4_callback_recall(void *argp, void *resp,
 				&args->stateid, -ntohl(res));
 		goto out;
 	}
-	/* Set up a helper thread to actually return the delegation */
-	switch (nfs_async_inode_return_delegation(inode, &args->stateid)) {
+	/*
+	 * A held delegation is returned when its REMOVE or RENAME is done.
+	 * Otherwise, set up a helper thread to actually return it.
+	 */
+	if (nfs4_delegation_held(inode, &args->stateid))
+		err = 0;
+	else
+		err = nfs_async_inode_return_delegation(inode, &args->stateid);
+	switch (err) {
 	case 0:
 		res = 0;
 		break;
diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 3a3a6c45d157..57008aaad896 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -334,11 +334,23 @@ static struct inode *nfs_delegation_grab_inode(struct nfs_delegation *delegation
 	return inode;
 }
 
+/* Take over the return of @delegation, unless another return has started */
+static bool nfs_delegation_take_return(struct nfs_delegation *delegation)
+{
+	bool ret = false;
+
+	spin_lock(&delegation->lock);
+	if (delegation->inode &&
+	    !test_and_set_bit(NFS_DELEGATION_RETURNING, &delegation->flags))
+		ret = true;
+	spin_unlock(&delegation->lock);
+	return ret;
+}
+
 static struct nfs_delegation *
 nfs_start_delegation_return(struct nfs_inode *nfsi)
 {
 	struct nfs_delegation *delegation;
-	bool return_now = false;
 
 	rcu_read_lock();
 	delegation = rcu_dereference(nfsi->delegation);
@@ -348,13 +360,7 @@ nfs_start_delegation_return(struct nfs_inode *nfsi)
 	}
 	rcu_read_unlock();
 
-	spin_lock(&delegation->lock);
-	if (delegation->inode &&
-	    !test_and_set_bit(NFS_DELEGATION_RETURNING, &delegation->flags))
-		return_now = true;
-	spin_unlock(&delegation->lock);
-
-	if (!return_now) {
+	if (!nfs_delegation_take_return(delegation)) {
 		nfs_put_delegation(delegation);
 		return NULL;
 	}
@@ -841,6 +847,162 @@ void nfs4_inode_return_delegation(struct inode *inode)
 	nfs_put_delegation(delegation);
 }
 
+/**
+ * nfs4_inode_hold_delegation - keep a write delegation over a REMOVE or RENAME
+ * @inode: inode of a file whose last link is about to be removed
+ *
+ * Take over the return of @inode's write delegation without returning it
+ * yet. While the delegation is held this way, no other return of it can
+ * start: one that a CB_RECALL asks for has to wait for the caller, and so
+ * does the operation of the other client that caused the recall. If the
+ * caller then removes the file's last link, no other client can have added
+ * a link in the meantime, unless the server revoked the delegation, and the
+ * file's cached writes can be discarded (see
+ * nfs4_inode_return_held_delegation()).
+ *
+ * The caller must end the hold with nfs4_inode_return_held_delegation().
+ *
+ * This needs a server that reclaims opens by filehandle, since the return
+ * comes after the file's name is gone.
+ *
+ * Return: true if the delegation is now held.
+ */
+bool nfs4_inode_hold_delegation(struct inode *inode)
+{
+	struct nfs_delegation *delegation;
+	bool ret = false;
+
+	if (!(NFS_SERVER(inode)->caps & NFS_CAP_ATOMIC_OPEN_V1))
+		return false;
+
+	delegation = nfs4_get_valid_delegation(inode);
+	if (!delegation)
+		return false;
+	if ((delegation->type & FMODE_WRITE) &&
+	    nfs_delegation_take_return(delegation)) {
+		set_bit(NFS_DELEGATION_HELD, &delegation->flags);
+		ret = true;
+	}
+	nfs_put_delegation(delegation);
+	return ret;
+}
+
+static struct nfs_delegation *nfs4_get_held_delegation(struct inode *inode)
+{
+	struct nfs_delegation *delegation;
+
+	rcu_read_lock();
+	delegation = rcu_dereference(NFS_I(inode)->delegation);
+	if (delegation && !refcount_inc_not_zero(&delegation->refcount))
+		delegation = NULL;
+	rcu_read_unlock();
+	if (delegation &&
+	    !test_and_clear_bit(NFS_DELEGATION_HELD, &delegation->flags)) {
+		nfs_put_delegation(delegation);
+		delegation = NULL;
+	}
+	return delegation;
+}
+
+/* Is a file open on @inode? Contexts stay on open_files after a release. */
+static bool nfs_inode_is_open(struct inode *inode)
+{
+	struct nfs_open_context *ctx;
+	bool ret = false;
+
+	rcu_read_lock();
+	list_for_each_entry_rcu(ctx, &NFS_I(inode)->open_files, list) {
+		if (test_bit(NFS_CONTEXT_FILE_OPEN, &ctx->flags)) {
+			ret = true;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return ret;
+}
+
+/**
+ * nfs4_inode_return_held_delegation - end a hold and return the delegation
+ * @inode: inode passed to nfs4_inode_hold_delegation()
+ * @discard: the last link is gone; drop the file's cached writes
+ *
+ * Does nothing if the hold has already ended, as it does when a REMOVE or
+ * RENAME had to give the delegation back to make progress.
+ *
+ * If @discard is set, return the delegation without writing back and
+ * without waiting for WRITE or COMMIT requests in flight: what is in
+ * flight finishes on its own, under the open stateid once the delegation
+ * is gone. Then drop the file's cached writes, but only if the server took
+ * the DELEGRETURN with NFS4_OK. That tells the client that the server did
+ * not revoke the delegation before the last link was removed, so that no
+ * other client can have added a link in the meantime. A client can't
+ * otherwise tell in time: it learns of a revocation only later, from the
+ * SEQUENCE status flags. Nor drop them if a file has been opened on the
+ * inode since the caller checked, for example by filehandle.
+ *
+ * If @discard is not set, the file keeps its data, so let the state
+ * manager return the delegation, as it does any other. This doesn't wait,
+ * so it can be called from rpc callbacks.
+ */
+void nfs4_inode_return_held_delegation(struct inode *inode, bool discard)
+{
+	struct nfs_server *server = NFS_SERVER(inode);
+	struct nfs_delegation *delegation;
+
+	delegation = nfs4_get_held_delegation(inode);
+	if (!delegation)
+		return;
+	if (!discard) {
+		clear_bit(NFS_DELEGATION_RETURNING, &delegation->flags);
+		goto out_return_later;
+	}
+	nfs_clear_verifier_delegated(inode);
+	/*
+	 * The hold must end in a DELEGRETURN, which a recall accepted during
+	 * it may be waiting for: if this one fails, let the state manager
+	 * retry.
+	 */
+	if (nfs_end_delegation_return(inode, delegation, true))
+		goto out_return_later;
+	if (test_bit(NFS_DELEGATION_RETURN_OK, &delegation->flags) &&
+	    !nfs_inode_is_open(inode))
+		nfs_discard_folios(inode);
+	nfs_put_delegation(delegation);
+	return;
+
+out_return_later:
+	nfs_mark_return_delegation(server, delegation);
+	nfs_put_delegation(delegation);
+	nfs4_schedule_state_manager(server->nfs_client);
+}
+
+/**
+ * nfs4_delegation_held - check whether a recalled delegation is held
+ * @inode: inode that the CB_RECALL names
+ * @stateid: delegation stateid that the CB_RECALL names
+ *
+ * A delegation held over a REMOVE or RENAME (see
+ * nfs4_inode_hold_delegation()) is returned when the hold ends, so a
+ * recall of it can be accepted without starting another return. RFC 8881
+ * Section 20.2.4: the DELEGRETURN, not the reply, completes the recall.
+ *
+ * Return: true if @stateid is @inode's delegation and it is held.
+ */
+bool nfs4_delegation_held(struct inode *inode, const nfs4_stateid *stateid)
+{
+	struct nfs_client *clp = NFS_SERVER(inode)->nfs_client;
+	struct nfs_delegation *delegation;
+	bool ret;
+
+	rcu_read_lock();
+	delegation = rcu_dereference(NFS_I(inode)->delegation);
+	ret = delegation &&
+	      test_bit(NFS_DELEGATION_HELD, &delegation->flags) &&
+	      clp->cl_mvops->match_stateid(&delegation->stateid, stateid);
+	rcu_read_unlock();
+	return ret;
+}
+
 /**
  * nfs4_inode_set_return_delegation_on_close - asynchronously return a delegation
  * @inode: inode to process
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index cd6142939d34..79d094894dc4 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -38,6 +38,8 @@ enum {
 	NFS_DELEGATION_REVOKED,
 	NFS_DELEGATION_TEST_EXPIRED,
 	NFS_DELEGATION_DELEGTIME,
+	NFS_DELEGATION_HELD,
+	NFS_DELEGATION_RETURN_OK,
 };
 
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
@@ -47,6 +49,9 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 				  fmode_t type, const nfs4_stateid *stateid,
 				  unsigned long pagemod_limit, u32 deleg_type);
 void nfs4_inode_return_delegation(struct inode *inode);
+bool nfs4_inode_hold_delegation(struct inode *inode);
+void nfs4_inode_return_held_delegation(struct inode *inode, bool discard);
+bool nfs4_delegation_held(struct inode *inode, const nfs4_stateid *stateid);
 void nfs4_inode_return_delegation_on_close(struct inode *inode);
 void nfs4_inode_set_return_delegation_on_close(struct inode *inode);
 int nfs_async_inode_return_delegation(struct inode *inode, const nfs4_stateid *stateid);
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 13f4e2570b73..ffd9cc370844 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -6740,6 +6740,7 @@ struct nfs4_delegreturndata {
 	struct nfs4_delegattr sattr;
 	struct nfs_fattr fattr;
 	int rpc_status;
+	bool returned_ok;
 	struct inode *inode;
 };
 
@@ -6790,6 +6791,7 @@ static void nfs4_delegreturn_done(struct rpc_task *task, void *calldata)
 	switch (task->tk_status) {
 	case 0:
 		renew_lease(data->res.server, data->timestamp);
+		data->returned_ok = true;
 		break;
 	case -NFS4ERR_ADMIN_REVOKED:
 	case -NFS4ERR_DELEG_REVOKED:
@@ -6965,6 +6967,13 @@ static int _nfs4_proc_delegreturn(struct inode *inode, const struct cred *cred,
 	if (status != 0)
 		goto out;
 	status = data->rpc_status;
+	/*
+	 * nfs4_delegreturn_done() reports success also when the server
+	 * says that it had already revoked the delegation. Record whether
+	 * the server took the DELEGRETURN with NFS4_OK.
+	 */
+	if (delegation && data->returned_ok)
+		set_bit(NFS_DELEGATION_RETURN_OK, &delegation->flags);
 out:
 	rpc_put_task(task);
 	return status;
@@ -10972,6 +10981,8 @@ const struct nfs_rpc_ops nfs_v4_clientops = {
 	.open_context	= nfs4_atomic_open,
 	.have_delegation = nfs4_have_delegation,
 	.return_delegation = nfs4_inode_return_delegation,
+	.hold_delegation = nfs4_inode_hold_delegation,
+	.return_held_delegation = nfs4_inode_return_held_delegation,
 	.alloc_client	= nfs4_alloc_client,
 	.init_client	= nfs4_init_client,
 	.free_client	= nfs4_free_client,
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index e000b6ad569b..3112935c3111 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -1861,6 +1861,8 @@ struct nfs_rpc_ops {
 				int *);
 	int (*have_delegation)(struct inode *, fmode_t, int);
 	void (*return_delegation)(struct inode *);
+	bool (*hold_delegation)(struct inode *inode);
+	void (*return_held_delegation)(struct inode *inode, bool discard);
 	struct nfs_client *(*alloc_client) (const struct nfs_client_initdata *);
 	struct nfs_client *(*init_client) (struct nfs_client *,
 				const struct nfs_client_initdata *);

-- 
2.56.1

