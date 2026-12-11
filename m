Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998018;
	b=xU+SiUOf/CcGxxQ/ptzJydVSQl6Edd9hex0V/ZEWBr5bX9w61cC/ywY2GQcrvVsF6F25
	 haC/0hthEyZc0+8HWi8GDxGoEyFEbx4SfrLvyoAX3MJLuRf98O+EiTj/vFCYFTIm+0Rx1
	 Ofgw+jHEC2lhFq/uK9eX2bpMeDwJ57WAEJ/rdEMyc7MqpVfxFms/D3RCRBT7EPtiWlTDI
	 TLJSNHxAGVkTIu0LH+5yfYlUA7qkBKnA1dwU7zFDPwsqWR3ZDRi6yk03mEqdUwZq6UZsE
	 3LYFISaXtL6cDADp55wLG1Z9xjO3wC14077ky8JMftiSZpNkqhwzj5rXtZHdDTyVt9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998018;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=222l7wETc0C//k6rv3g+77sghhdnD+WSRL3xgtXnZRM=;
	b=XL7yPu3gEoy/EIpdEXWmsT0wRoiQLdxUwExy4SueqSHeuF9mj6PbsqUbsaFhVht1/JgF
	 jt84e51bitBz0njzqPcFZAeJHe0bjsCwTrI5BgMiguwHVl4//ZWPbGAn51gjCLVw0LpwP
	 4DnahSRp79/gK2BpgrlVOz31YH8zzfdyt2ssASoJQquelLT2KnylheBr/IDExa6o2Q8f6
	 TayFAeAS2dNx/RksHfac3unGqiCh/qWMik3ruQXAoIUkft8K007qofkMY2mk3LjzBytbg
	 anOojYjUlZ5cf60fMQaCZlPe4OSC5OxnSXlzLgIeCXyLhZDoLxhE2vxcSBqr6yVEISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJhoN3p3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A40606A69A;
	Fri, 11 Dec 2026 14:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJhoN3p3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DDB1F0093B;
	Fri, 11 Dec 2026 14:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998017;
	bh=222l7wETc0C//k6rv3g+77sghhdnD+WSRL3xgtXnZRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LJhoN3p3m8JpDZXg3et7sI1rLrQy6Z6PkY3SzW4xH50iQ+2pUA3s2HQes2SLMSE4e
	 ski0Qn+yp220xyuaSkNuQfdRG31EPUco4yAovyEM8Wz0iuU6FV4kLcNUTchTscF9hk
	 yZBsypjBM9j/GKNmZ0hVMDFBq83pOqOR4B8+POc1dXxbprciL+4MuzAXGHxrjTqgPB
	 GKSvFPUkwVWW5nptJZ7mW5GHdIQ9FqM9E1MidB1S06zQhhD+zwzlkvObwcLBs2GZxr
	 HUARkgzpASWso7dXNagUtEaOVtfpcsYgKWlSIKb0BO82EIHLCAqMY9fD9C/5QE71tW
	 XAM5oUAB/Ej4g==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:07 -0500
Subject: [PATCH v2 01/23] NFSv4.2: keep the attribute barrier when applying
 a CLONE reply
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
Message-Id: <20261211-nfs-write-congestion-v2-1-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2500; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=rXcDlD9eH2FLTX9Y/9Cu/n5tmjHIOKZV9/81762jIag=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN6/6SJCfy8DOR5b02D9nvWhPxBgIvE3IP6g
 /njWR2nWlCJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDegAKCRAADmhBGVaC
 FUd2D/wN8EpvjyJW1/9EmGPp6oREQSuPQxjK+5WYl7tb6S+PfT4veru8nHZVfdHB5M9XoVngNpA
 6UlanLXnaFam/A5BQ3GN9CGvrxRyuctgdHbrZW+ez7UkAVpfbJVVuqplGihoCtUTE7m2RAityTo
 voTn0HWZxLHzSDIrh5sumqMqFYkQGJg/EGeaSOc1hIoL1EZZ0Ee6TtkSbDZ3Ck77xZiPi6JKQym
 pCTxUVVuVUwCIb/dB9fv/yjO22ISfmwTcTOrH20rkp/uNO11wE730R4aONk2n5Varhxk5Zx6coy
 6TJpwM2gFrNrPprAfg9E8GYQ1pMZhAChuWwa2+/zv/MN+00HZLf7HqmWh6+NS8Apfs5f6gIX/m5
 Lp36bx4hlue1OBEp+ysuhxAGc2qpVVV537yZh9ou3wp4d3l6VAYPOIHUof1D0d/1+B/Y5/Bz2u8
 kyjzgDabxXnNJ+xKBR8fFCfsSLsBNgjsUW74bO141XQGIcGSvOWtPMZxd4EchP+s2zU9nO6tEs/
 jUD7WNJz4vZMyPvDD5zkimCGaU4gc2gjwgoHbbRwqwMkNnM414mBRE3g52kVmNWtJSaRnuGceX8
 mOD2lDPKETd0v9OzGeEj74vo1kkta7G+AJxyal436iASgrvIJ3jBCu2buTpvSzUlKm9MK27jE9f
 oJw5/j9WVZtQVfQ==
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
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/inode.c     | 1 +
 fs/nfs/nfs42proc.c | 9 ++++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 1d79ee0ce3e3..ad44b7d77291 100644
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

