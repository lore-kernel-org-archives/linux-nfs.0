Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646583;
	b=CGuIFpHIfo50GgWPSbkJabtzPdPdDYl9d7tQzOqEnpsYyXH2060KgZGA3A0yNY9SKmtw
	 n+3kirtWDsvxJHMpQTa4iOnx7PAyonb8z9NXAaf/54QOhVg71cX1+1ruH7+0DUtc0lP2u
	 ivf3PqFNOADvEcKaFispMFgWA/7eayIkZBVZFPb5mXNtrRvdSkKH5lk3iN666jcCE6en7
	 1nv2IrL3QGwIyfG/0QqySae1z3vzX23pfhHoJ2V38Ys0Hgnc41NwC4IjYEgjBgnEFdPAQ
	 xzJiC4pLC12Y+QDqcuM982e6tqi/4D4x6aW6M7RZtbNIdlJWsNg6UOi3WlXisssluRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7zArjA8sm0ZTLv24dx2aK4viYGQsRV3WYMtykDnYBSI=;
	b=YPjwEkcHTI3m144+Yk5UuqB7F+14LHMUTiU27qUe7eMUOaZeedxWKvlpdykktOHXoE0X
	 JXnitGVPqc9HA0Y882IVhh9ksF/Owq0KxNB75bWHPdJb6XJvIEqy+hTPDXE877a1q9zr6
	 0nD43p0KRhDEPUMhbHXFdhZ197nLn0seOonukgTomQV6UTvA4wc2wkHvZx26YiaT0d9yO
	 jr+qED7bscvf2tOLHbuCRLsV5HhGLVXEpu0g/q771KtPJBvnLSo7rDPd2CXiLcW6OXDMB
	 actbGhdvcW3OvDMt7VYNYGcc7kpOD2ENPxYKFhvfYHf1tSVzUHYeVUfn1AzedIu3jRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j0d/MHls";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48893606A326
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 12:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0d/MHls
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646583;
	b=aANv4o56rz7sDsUkVRf1QfLo6atI4z8zQl/vX3tH5hxtleBVfTGuAFelwZ9+sqe8gifX
	 oemEsDcWOxpVwkyq4RbH3fNLbMgLccCVlFkxLAo2Au2mYfh9F7ozaPXUuL9PfUqlAiIHc
	 vlvDWeDpqh2mOdZcctlbWpnQpb84poqVNBrkBKKsEtIimNCDVaNJV66607AJI3T4cBYvQ
	 gi2ioBrbxj9FMI11FJxRykJ+0ilkz3gCphuGFO+ncHIxTf9YlROktDVxwZxcjZ4Iwj3k3
	 YWgyf5djNHw5IUxBLppDl/578KaBvyoxwb1iR4plinmbfGUk2zLAYtR2sTKSAlV9HOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7zArjA8sm0ZTLv24dx2aK4viYGQsRV3WYMtykDnYBSI=;
	b=PeH+2svdIqnfaYMm5BhNp5Ur/Mn+tSsXzZPrdeAE8sBP5XiMAc5ctvJaiAC+lT6UuWD4
	 XP+RwB7iCNe+1ugBKMLEXAp5dSdsYABYq5+HkhMHxPpnNwMo74Tz3pMM3FXeNK/y+i/a5
	 xoZvcwnUIpWUjs/5X2tOQri/3on5jE6GYT7IxAp6mCl8MR5lKRF4+76JfTdwKJu+/yK+z
	 Is6FrdlvyWc8qb49vPb+RMkjyrMlI1CTmRvL6l6ubECEfJJEtTUaThXXT725zXcAWn+gJ
	 4Wuk8cuowoIZL10nsxZm3whLc13kXSmyK4f4dBg0n89QlJAJWAadlTjySJB2rGFfH2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73E1D1F00936;
	Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646583;
	bh=7zArjA8sm0ZTLv24dx2aK4viYGQsRV3WYMtykDnYBSI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j0d/MHlsYeGjP6kvibrd7syLVFhHdFOEU4ok0akOkg1NzIcj64ZMSX+E8OsGikXXF
	 swnAfPF9vrTxmUxqIl+8HDg2WXq3hzjERaD/wj7IrZDTt4o6uuYDCVY05WlGWhYk7A
	 AfGF8Di4/SZ74CMqzli/94aInQDtQah3O+jlAHXxBOXzqk4mPEfP/4MYA9eiJ5jIQF
	 lrJmcGHkBt/dEZqtBi9TSnyoIRGTN2lZrOqNVp7/CI0lAU8NK0dWfWGncwNjpqtQEJ
	 x0VOh5h203tE4MsoDjK+i6VVf3II1jHzZC799g2lSX6qpOg8kKUO6cRzz7SsWzvubJ
	 YNJrgpcuvrddg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0703E50CA4;
	Mon,  7 Dec 2026 12:29:42 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Date: Mon, 07 Dec 2026 13:29:26 +0100
Subject: [PATCH v2 1/4] NFSv4.1: encode loca_reclaim in LAYOUTCOMMIT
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
Message-Id: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-1-431666b0df15@noctarius.com>
References: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-0-431666b0df15@noctarius.com>
In-Reply-To: <20261207-pnfs-layoutcommit-reclaim-nfs-testing-v2-0-431666b0df15@noctarius.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Fred Isaman <iisaman@citi.umich.edu>, Andy Adamson <andros@netapp.com>, 
 Alexandros Batsakis <batsakis@netapp.com>, 
 Dean Hildebrand <dhildeb@us.ibm.com>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>, 
 Trond Myklebust <Trond.Myklebust@netapp.com>, 
 Benny Halevy <bhalevy@panasas.com>, Mingyang Guo <guomingyang@nrchpc.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2914; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=1y4X86YPr0aNaa/xs+9kFB7shXFD6lEi8KxHMf4wRw8=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrFqav9m2VNYwr2pFSopCYAXNthwdF0yTwh7ZhG
 VQknkqfOYaJAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaxamrxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgzmFWhAAhMIwTT2b+5gXRwRVSEqI1c1DxjOnf6O
 wcSyQXnUIeBsucuhP6fpKPdqZdFq3S5wnjfTJySBsdFSwuIZ8BxKvr2CoAaOeugw+qVHHOWCWet
 0J8ACGk4ul61xVTwrlB8WvUX409MX7poh+kflXkQn//CqRWUmPf2BOMFOm1KfrgnlxIMyiGCSnb
 gzvsrT213/OxPFC1MIGypfD6IQWQwUWSAedPoet3pxygoH6BZNg0oRj2PFRwK/tjER3TDrcdtMe
 Q088vEaV/DFMWjSSbf1pEPobQ9wVPYpWVFJYdpqdo+4rqlezMJCNRXsGVxVn5/mt9llGAfajq03
 38jyteC4y5JPI5j/zZ7n7dGMQkxk9xHMHcZF3VhUBpAcc5fDCRqYDpgWOQ9PEZVDPqatjKDqjLi
 DatC6LheuzVJhU8nOISpYL5tsk79wwgnBKuImrj/kEL1HpsR0f7IGY+T8cPxB4DzKRLwrj3PPrT
 29se48fA05H2P1mayPI3mZ4FLUtNDof1K2MfvInpRfoJXKPezOjoYRu/fOWsv0VzyPcML91xV6y
 wUf52vExEjTvwdQkfU0jw0NxgXxa4XoYW7gLC1kkG6tOimAf9eG5busmy5RTdmiUrmvhhiK58Xr
 P68fsyTXZbFLRUJ8UCzGAWze61W4P8hat+SH/d02dRHMirkkhzZc=
X-Developer-Key: i=me@noctarius.com; a=openpgp;
 fpr=BBAF0847D9D88173B6B9818B585B9C1348DD8339
X-Endpoint-Received: by B4 Relay for me@noctarius.com/default with
 auth_id=1712
X-Original-From: Christoph Engelbert <me@noctarius.com>
Reply-To: me@noctarius.com
Content-Transfer-Encoding: 7bit

From: Christoph Engelbert <me@noctarius.com>

LAYOUTCOMMIT carries a reclaim flag for committing, during a server's
grace period, a layout that was granted before the server restarted
(RFC 8881, section 18.42.3). The client has always encoded it as
false.

Add a reclaim field to the arguments, encode it, and send a reclaiming
LAYOUTCOMMIT on a privileged slot, since it is sent by the state
manager while recovery is in progress. Its completion leaves the status
alone instead of ignoring or retrying errors, so that the state manager
can tell a refused reclaim from one that has to be sent again.

Nothing sets the field yet.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Christoph Engelbert <me@noctarius.com>
---
 fs/nfs/nfs4proc.c       | 10 +++++++++-
 fs/nfs/nfs4xdr.c        |  2 +-
 include/linux/nfs_xdr.h |  1 +
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 13f4e2570b73..bea74c922655 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -10078,6 +10078,13 @@ nfs4_layoutcommit_done(struct rpc_task *task, void *calldata)
 	if (!nfs41_sequence_done(task, &data->res.seq_res))
 		return;
 
+	/*
+	 * A reclaim is sent by the state manager during recovery, which
+	 * decides what its outcome means for the data it covers.
+	 */
+	if (data->args.reclaim)
+		return;
+
 	switch (task->tk_status) { /* Just ignore these failures */
 	case -NFS4ERR_DELEG_REVOKED: /* layout was recalled */
 	case -NFS4ERR_BADIOMODE:     /* no IOMODE_RW layout for range */
@@ -10180,7 +10187,8 @@ nfs4_proc_layoutcommit(struct nfs4_layoutcommit_data *data, bool sync)
 		task_setup_data.workqueue = nfsiod_workqueue;
 	}
 	nfs4_init_sequence(NFS_SERVER(data->args.inode)->nfs_client,
-			   &data->args.seq_args, &data->res.seq_res, 1, 0);
+			   &data->args.seq_args, &data->res.seq_res, 1,
+			   data->args.reclaim);
 	task = rpc_run_task(&task_setup_data);
 	if (IS_ERR(task))
 		return PTR_ERR(task);
diff --git a/fs/nfs/nfs4xdr.c b/fs/nfs/nfs4xdr.c
index c0971af20154..d4fa5c5e8207 100644
--- a/fs/nfs/nfs4xdr.c
+++ b/fs/nfs/nfs4xdr.c
@@ -2097,7 +2097,7 @@ encode_layoutcommit(struct xdr_stream *xdr,
 	/* Only whole file layouts */
 	p = xdr_encode_hyper(p, 0); /* offset */
 	p = xdr_encode_hyper(p, args->lastbytewritten + 1);	/* length */
-	*p = cpu_to_be32(0); /* reclaim */
+	*p = cpu_to_be32(args->reclaim);
 	encode_nfs4_stateid(xdr, &args->stateid);
 	if (args->lastbytewritten != U64_MAX) {
 		p = reserve_space(xdr, 20);
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index c0e29b4dfa62..0b98ca4d6ef6 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -315,6 +315,7 @@ struct nfs4_layoutcommit_args {
 	struct page *layoutupdate_page;
 	struct page **layoutupdate_pages;
 	__be32 *start_p;
+	bool reclaim;
 };
 
 struct nfs4_layoutcommit_res {

-- 
Git-157)


