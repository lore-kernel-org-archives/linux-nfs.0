Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798832390;
	b=lzDQwMEWVJ6fGVJkbmkvWCHmPmUn8gEr0Fkov3staln5lB3p7CNjiF0ublkM3d+y2RQP
	 p2JmvYlGjaMj+kWEoW7xnCJgUUxW4+4sYFpska+3MvMqoFnHOa3i0sVvS0ojRmPlTQbun
	 lsG70ZZheTSqWPFHIci86osJVTgfI4xVBoCDDfgnD+ni5VbYo3S2Z+wHd+Txvqb30hdJy
	 fZ1JP8WtJU8V7z7wtexbzUYOj2W/D7+z8EG4063uK6e3rQ4DQsBXrxT6EbVPc5lTftILD
	 qMFWx2ch+7vfO2sI55oZ8a1H532LAsWr0cKsJj/dUeCsPyBZppFrU1E/YUqdncr1g7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832390;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NwR5DHmFi0Ow1cshaicOULyYtAt6kXD3DmXCO/l38Nk=;
	b=bZoGyns84lHMwB6/7kmU3pQieL/S7ISz5k/gU/pFrSe1BPL58V/zC4uYDu0+zl7XaVMN
	 Y4O5J8AlMw7so2CcwNFQlEU6gixcyU7tAtE8tHp8E/Fo77u4hnAXez0B4xfYGZI4X3Qgf
	 a7jf8oCkGE/Di1vu2KNc9mRbT4657cbGL/cCX6fugJZXCuSBTgd7sPUhFTp3eL6zBbcMA
	 iB4VJSDnH+gCFP6ZO4N/GcMCbnfx1vpURdtc8Dp9sSJHBYa9GLZtOhb99QEm3y1rzXUuD
	 WWlaGLrgd0vCN7CSkCpoksIxaRVqduM7EoUZlDs74XSSjJcIZozIVx1LNsuvVmC+BxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VVE/SBjK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D87606A31F;
	Fri,  1 Jan 2027 19:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVE/SBjK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798832390;
	b=M2v+T1dYf8VlVeG+FBqOic0Bs9CGZIIT7rl4kMxyHSjH/nL80shVX2ij3SJVZ9BeoXjI
	 hHkNbr1Iuavei0qYnwMPfVumcvxS+G2PjW73KWzWbf6QYLv+u2HYQjvs1u5a+UyY3mvOG
	 e5qMEBhhwAyZ8BwhY0pHrzeQvAAv1Hr/vJ2vPcVik+pWJgLRiKVYvx5aW2ct4d5vf3yC7
	 j9lIdXDTsswmrKyE/NuECV6r0WwJbPFZNo11oRDBMLv4seeiPHHDdMvTOzr8gE9ZdKI1L
	 tLRcxlwNH5MucnsbpC7sMJyjnB7BykRAMWVd036+615seXX2xL7kpBP8C54oMv9ACUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798832390;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NwR5DHmFi0Ow1cshaicOULyYtAt6kXD3DmXCO/l38Nk=;
	b=1G7nsQJdNcGcf05MLTWNBnGLg+oGemjEDLWk68wYDWX1cauWXyOASint6GTP1vQ8xQrm
	 WEeEBQcNb6EuA8Jj30HA2AVuLK+Dd61pvq9uBOUtWB7yDR47wnhoG2g4xop9KDfALC5X5
	 0uuQZn67iRBcpGIb/EfDoi7gZ0FS2Oor9z6u/f20wNn/dwI3dBT3oES8fiwLxpxn2ITsV
	 rJpteEYgaJyhJvJ8tdtw31vrJXacnNHDkoNLp9YXPMhFZRy7oLsTQABnGfF/0G3YuxzuZ
	 GPzMY4P7bNyXchspxIrQei4UNL/qzll7tabWHomo8IxXJLp011xdPSXJSPqQioWacFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 883FB1F000C4;
	Fri,  1 Jan 2027 19:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832390;
	bh=NwR5DHmFi0Ow1cshaicOULyYtAt6kXD3DmXCO/l38Nk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VVE/SBjK8Xk405/N7X/ANGpBCPvXo1J6rDUwdVfxMAPAqreKrMzjEESfNtlBpB8bC
	 SyrrcdLUA6fU1a/EDa+RWsh+GjFtz+xuUJ8U+qF7fvDlPDzwonWIRzENvoSz9LsJ/e
	 FNcBlKDqSt7UpI0VhwCUcTb+BAsnb8k4s1VnS/EBHxhyA0FxzpvQolktUp4LFn3WTj
	 ciatry0O07GvoiX5kRq2Z2nSiXujKmx/4n9pQjoCKgqUBZtgRI1HIq0bdvljzgO02W
	 FpP3ZCM7tfgN1PnACGlY2mVJxT32C/hk4e+BauGwdEe57kZKMrDGIQzafQvVW2eI25
	 mL7u26xwDKh0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13008551B1;
	Fri,  1 Jan 2027 19:39:49 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 19:39:37 +0000
Subject: [PATCH 1/2] NFSv4: Give TLS mounts their own lease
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
Message-Id: <20270101-nfs-xprtsec-merge-v1-1-fbbeaa262370@jamessawyer.co.uk>
References: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
In-Reply-To: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798832388; l=4713;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=gJlixieK8uJPdyyxrszevjHQh9c0TynuAuJfmtx6hHk=;
 b=BBQKyfHEpBk99WvMR7CaR26a6fkfCtxgsZf1Ou0SXOVodqB6lN+5G/nZzw3RayLnLwh36PRwL
 +5Tweun+NCXDqwi0MIBau7JqE9ga76ee51i0n4nyApEanWDcVOl6YjE
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

A plain mount and an xprtsec=tls or xprtsec=mtls mount of the same server
send the same client owner string. The server then returns the same client
ID for both, and trunking discovery takes the two for one client. It drops
the new nfs_client with its TLS transport and uses the older, plain one.
The mount succeeds, but its traffic is not encrypted:

  mount -o vers=4.2 server:/a /mnt/a
  mount -o vers=4.2,xprtsec=tls server:/b /mnt/b

/mnt/b has no xprtsec= in /proc/mounts and file data is readable on the
wire. NFSv4.0 does the same. nfs(5) says that such a mount must fail if it
cannot have TLS.

The server need not be the same one either. If the plain mount is of a
server that forwards EXCHANGE_ID to the second one, the mount with
xprtsec=tls is served by the first server, without TLS. An automounter
with a wildcard map lets an unprivileged user cause that first mount.

Add the transport security to the owner string, so that the server gives
each kind of mount its own lease.

This does not stop one server from posing as another if both mounts have
the same transport security. That needs the client to verify the claim.

Plain mounts keep their string. A TLS client that boots into a kernel with
this change looks new to the server, so state it held before is released
when the old lease expires.

Fixes: c8407f2e560c ("NFS: Add an "xprtsec=" NFS mount option")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 fs/nfs/nfs4proc.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index d09ca0a925526..58f21b1301395 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -6492,9 +6492,26 @@ nfs4_get_uniquifier(struct nfs_client *clp, char *buf, size_t buflen)
 	return strlen(buf);
 }
 
+/*
+ * Mounts with different transport security must not share a lease, so they
+ * have to look like different clients to the server.
+ */
+static const char *nfs4_xprtsec_client_string(const struct nfs_client *clp)
+{
+	switch (clp->cl_xprtsec.policy) {
+	case RPC_XPRTSEC_TLS_ANON:
+		return " tls";
+	case RPC_XPRTSEC_TLS_X509:
+		return " mtls";
+	default:
+		return "";
+	}
+}
+
 static int
 nfs4_init_nonuniform_client_string(struct nfs_client *clp)
 {
+	const char *sec = nfs4_xprtsec_client_string(clp);
 	char buf[NFS4_CLIENT_ID_UNIQ_LEN];
 	size_t buflen;
 	size_t len;
@@ -6508,6 +6525,7 @@ nfs4_init_nonuniform_client_string(struct nfs_client *clp)
 		strlen(clp->cl_rpcclient->cl_nodename) +
 		1 +
 		strlen(rpc_peeraddr2str(clp->cl_rpcclient, RPC_DISPLAY_ADDR)) +
+		strlen(sec) +
 		1;
 	rcu_read_unlock();
 
@@ -6529,15 +6547,15 @@ nfs4_init_nonuniform_client_string(struct nfs_client *clp)
 
 	rcu_read_lock();
 	if (buflen)
-		scnprintf(str, len, "Linux NFSv4.0 %s/%s/%s",
+		scnprintf(str, len, "Linux NFSv4.0 %s/%s/%s%s",
 			  clp->cl_rpcclient->cl_nodename, buf,
 			  rpc_peeraddr2str(clp->cl_rpcclient,
-					   RPC_DISPLAY_ADDR));
+					   RPC_DISPLAY_ADDR), sec);
 	else
-		scnprintf(str, len, "Linux NFSv4.0 %s/%s",
+		scnprintf(str, len, "Linux NFSv4.0 %s/%s%s",
 			  clp->cl_rpcclient->cl_nodename,
 			  rpc_peeraddr2str(clp->cl_rpcclient,
-					   RPC_DISPLAY_ADDR));
+					   RPC_DISPLAY_ADDR), sec);
 	rcu_read_unlock();
 
 	clp->cl_owner_id = str;
@@ -6547,6 +6565,7 @@ nfs4_init_nonuniform_client_string(struct nfs_client *clp)
 static int
 nfs4_init_uniform_client_string(struct nfs_client *clp)
 {
+	const char *sec = nfs4_xprtsec_client_string(clp);
 	char buf[NFS4_CLIENT_ID_UNIQ_LEN];
 	size_t buflen;
 	size_t len;
@@ -6556,7 +6575,7 @@ nfs4_init_uniform_client_string(struct nfs_client *clp)
 		return 0;
 
 	len = 10 + 10 + 1 + 10 + 1 +
-		strlen(clp->cl_rpcclient->cl_nodename) + 1;
+		strlen(clp->cl_rpcclient->cl_nodename) + strlen(sec) + 1;
 
 	buflen = nfs4_get_uniquifier(clp, buf, sizeof(buf));
 	if (buflen)
@@ -6575,13 +6594,13 @@ nfs4_init_uniform_client_string(struct nfs_client *clp)
 		return -ENOMEM;
 
 	if (buflen)
-		scnprintf(str, len, "Linux NFSv%u.%u %s/%s",
+		scnprintf(str, len, "Linux NFSv%u.%u %s/%s%s",
 			  clp->rpc_ops->version, clp->cl_minorversion,
-			  buf, clp->cl_rpcclient->cl_nodename);
+			  buf, clp->cl_rpcclient->cl_nodename, sec);
 	else
-		scnprintf(str, len, "Linux NFSv%u.%u %s",
+		scnprintf(str, len, "Linux NFSv%u.%u %s%s",
 			  clp->rpc_ops->version, clp->cl_minorversion,
-			  clp->cl_rpcclient->cl_nodename);
+			  clp->cl_rpcclient->cl_nodename, sec);
 	clp->cl_owner_id = str;
 	return 0;
 }

-- 
2.98.0


