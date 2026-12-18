Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598006;
	b=l9g3gcd88aoSg22wllaYfhVEBCynL1TSpxDJudqsEY0xsnJ9lASESCA/FVddgCB/iMO6
	 yDO5WSy8BR+QYyVpjrM9JvLfkD8bmnYmad8HNBrsBcYyPEeOKsbQn6SfY/bjeomFur8Lt
	 yernprs0O+awT//+hlCxqck/OEG93honDckmDIl71FgaqR2nKY9lxdUdEkauPnFCQdLVd
	 ra5pPcjLJrPnjDGe7lbRqMJNDzp2sBNHDR7F42Yi10LayNQkUS7ZC/E8Go5bdQFM+iYKT
	 oETRdofXX3SDdMo6ZXwPMZ09tYaJF+QCotZZWxebdw6VXne18Km0rsrBkxbclzJRAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598006;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B1CK+UlFkFvHCj0LJP0oOOfbBoAHEvUkYk6wV/iBFAM=;
	b=yBsuUQggvNtdsQrAdibDFQGTuvPSCHJBcuUBSZankwjTJG9wO0vTG2ILVHmst835OvOq
	 xrP+JwgXFjPL6Vw0OhU6rdg1M4cMPXTD6E8HiPqJtxUf7/pDqJSwzkHHKeGqZprzw/l37
	 PzyXHhvpZGJWA6G4SlP7Ky3KWy5DYk5uPC0BFKeet8MNCsgkpUaepUti4HcHf0LBINT8v
	 V0OoiPsngB/MctnBr4Wzm7wvlq2eRYfnEAYvtgqKEhO2BtqMkEK9gyjMl/K5HPkdvsmFv
	 gu0xlWphOT5i1F4JS0Jvo6uBdJ7xiLVYLshazRwsIO1MEAzrSuHiT79A23izcWeyDCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7db2HVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B2606A336;
	Fri, 18 Dec 2026 12:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7db2HVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16E9A1F000DD;
	Fri, 18 Dec 2026 12:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598006;
	bh=B1CK+UlFkFvHCj0LJP0oOOfbBoAHEvUkYk6wV/iBFAM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K7db2HVfypx3zh8OiWBcWKPQm3FpA1Xa7lvWdo1T5OK4U6i4ts1qJsoT+DoD2RZN0
	 vPz/kuMliL8KMtD7jAXhC+iBmBVFeGKQuXqzOC07BkZrvPxZjLbgYkCFjgJMpzTp9y
	 UtaOxqlmgfyKSSFKuwcaOIcc+sKUFw8viyz0yYuprS5+gChIQEcAA9V9ybjACvn2YJ
	 me8B4XuO/T0ZrCK25ac6kyZMPCw/84kgGfEw2tZg7CDpNIgibxeG8wkWdkoTyZ0ozO
	 0HB6VqK88WHtNogW4+6kVuh57DbolEFHNLnpOQaFwc0EmzP3/lpXlBWhBkrAtoUKAF
	 psvnnUVm8vTIw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:18 -0500
Subject: [PATCH v3 09/26] NFS: keep the attribute barrier when applying a
 CLONE reply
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
Message-Id: <20261218-nfs-write-congestion-v3-9-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2558; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=7u7aYQmV0zNSHpPDAJLR2/gPL2jyNAubIeMkzNftv4E=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsm7dVtqKBST++JXf5pUw4TOfqi4QPwHAKn7
 Hd6QOov/Q+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJgAKCRAADmhBGVaC
 FV12D/9U2xoe2UKhSIJjJtOunpCA6seLyo0+UrVrTo3vk9yidXWwGJAwDChVpeUx4pUFbq/B4J/
 drpZm0pbatpMWtJEPd8rGHVe8NantmDLEUyqQVIAzv7wp/K/ycwSTtgHhe4sJDs2vyQWrFEV4Kp
 HKzHbZcltPpUs6ytWh/iQTDIM7jfak7jE1w5yREaz2F98OwkMGqm5DnZIPPPhwg3r6z+vIWqLW0
 8e6vI9jxBTRTkc7Y2KsAzu3gXM7jRQyNeBjqjVw5z7C2LROKpuT4ulCAeXLivvBhmzK/Ekm/k2u
 H+t81u02kTqwag27rZBHs/epVehJ3uHTqpVi2Vf4sJ4brGtX7qRNudx34dboAvcIBYptGm6waSE
 hoVOgbhyTxS3z1dZV2Jz/DtXOMDl11S4vUiI2bCGoeCe7TG5Cvv4znPgzFpBEfosA45W7HfeXlr
 81wtae6ftgBxvoPhc394p/Zy+KMIzQBCeCO9zB/jBxq/Vj9l7Xkr+arYatUkJBdgbUkg5lENpgR
 lCL1/3kVPJy3aSsfd2a7gO+xToEmJbxarKY2LbTAyybO7Ln7bemusX+8Ynj4k7BNLp/wxlcIe3a
 h1lCYWG/cAfIT9ouhckh76lVkrvMg2wYHmHy4jfR4xKmZii5b7qrbs2LJxWqMg1H+qwA2X+WTF2
 UFMD0TQALBYFRIw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Commit 23b9cf773211 ("NFS: stamp after the server's ctime following a
CLONE") applies the CLONE reply with nfs_refresh_inode() instead of
nfs_post_op_update_inode() when the client holds delegated timestamps,
so that the reply's ctime doesn't overwrite the client's stamp. But
nfs_post_op_update_inode() also sets an attribute barrier on the reply,
and nfs_refresh_inode() doesn't.

Without it, the reply keeps the generation count it got when it was
allocated, before the CLONE was sent, and a GETATTR sent while the CLONE
is in flight gets a newer one. If that GETATTR's reply comes after the
CLONE's, it overwrites the CLONE's attributes, such as the size after
the clone, with older ones. If it comes first, nfs_refresh_inode() can
judge the CLONE's attributes older and not apply them, unless the change
attribute shows otherwise.

Set the barrier before nfs_refresh_inode(), as
nfs_post_op_update_inode() does. nfs42proc.c is in the nfsv4 module, so
export nfs_fattr_set_barrier().

Fixes: 23b9cf773211 ("NFS: stamp after the server's ctime following a CLONE")
Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/inode.c     | 1 +
 fs/nfs/nfs42proc.c | 9 ++++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 80587008ca70..037a1a78a06a 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1832,6 +1832,7 @@ void nfs_fattr_set_barrier(struct nfs_fattr *fattr)
 {
 	fattr->gencount = nfs_inc_attr_generation_counter();
 }
+EXPORT_SYMBOL_GPL(nfs_fattr_set_barrier);
 
 struct nfs_fattr *nfs_alloc_fattr(void)
 {
diff --git a/fs/nfs/nfs42proc.c b/fs/nfs/nfs42proc.c
index c0c4d99d354b..587cdd009d1e 100644
--- a/fs/nfs/nfs42proc.c
+++ b/fs/nfs/nfs42proc.c
@@ -1323,13 +1323,16 @@ static int _nfs42_proc_clone(struct rpc_message *msg, struct file *src_f,
 				     res.dst_fattr);
 		/*
 		 * nfs_post_op_update_inode() would mark ctime invalid, so the
-		 * reply's ctime would overwrite the delegated stamp.
+		 * reply's ctime would overwrite the delegated stamp. Keep its
+		 * barrier against older GETATTR replies, though.
 		 */
-		if (nfs_have_delegated_mtime(dst_inode))
+		if (nfs_have_delegated_mtime(dst_inode)) {
+			nfs_fattr_set_barrier(res.dst_fattr);
 			status = nfs_refresh_inode(dst_inode, res.dst_fattr);
-		else
+		} else {
 			status = nfs_post_op_update_inode(dst_inode,
 							  res.dst_fattr);
+		}
 	}
 
 	kfree(res.dst_fattr);

-- 
2.56.1

