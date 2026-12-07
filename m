Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659438;
	b=TRtvUoR4dVJ1n5CNNHEYrjkjNodrM5ThcXiSU7loM13oat7rc+nDjmrD0NHfozpzsDy/
	 UwhwSIJ4WLapRM4umjquo5EmRSdlVmEwlL8TKuukG0wDgwmwPkM141iK7Q0i57Pu0hrWa
	 s8VzftPxhH3bvozKG0vhrsvHWds9tYtwT6vQ19sOPfTBeUjUaTC6onaajI1Y18nTGwCkP
	 bMJgKSyVSQjqSxufJhiJJ7mZRrpUctrRYzXxdqZ5Oio8107VNJtzur04AfhwIyWBFiaCT
	 4+cawEi1vV8NNxEQxgX8fUjIt7oUO7R/Mdq87lAFG0Ffs/Dgn73VfIZNtSnmmsnkS1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659438;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QB+XbO+o9zo999goUbI52a/LcEIf6TtaLNXldPkNS8Q=;
	b=axGxOmX6qsLJOe7sXriIsu9tKCPZjsPqc1rrbjcx6lb/Jdt/Rzwc9aXUdneMNaZSSNKU
	 2dyjGRM7zQ7s1sU03h4IZr2uTXRTmyl/6whc4fzupFAzZraiKQn9Fm8N8UxBolzdnCePY
	 tMriX3heDC7MIfNYeMM+Z+rv/i5/L7U4GjDVnurOFaoQJNS/wMpp+AWt8CkXt6/mAyqkG
	 EpHRyxq0u7SoVb6fv/kQ7/YdY3ARvrcUJV26zpQDDOXGG/GSdh8NR/9fSuSxcswl4om8d
	 Xxp8XNe2ZWeZl0RGzepQHFptvalMNwA25oBL/XXJm4dO07ZIkJUGhpE3+iH9AI0134A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOCknCIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFC2606A33D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 16:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOCknCIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E5061F0093B;
	Mon,  7 Dec 2026 16:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659438;
	bh=QB+XbO+o9zo999goUbI52a/LcEIf6TtaLNXldPkNS8Q=;
	h=From:Date:Subject:To:Cc;
	b=ZOCknCINhD9pAmngFP6vxgjCoQ4fzM7pWPUhpQdczlRXQe/jfWeIoaCzhaDPQWCEf
	 q5PHFS53WXkSYGBZOBq4/X0AJrc+kfqp2SzX9Lz33k+ulZH9KMkZ3h/p3/Jew5LYZj
	 csfH+O7oENCEbPYf3mAueh8tsp9SOrqrAOLY+3aZ+/pSg/V6hVJrjHUlDB0Cs7CWPe
	 wtIJqJQkfC/rLOPIROST2IZb6f9LJhn5H2YdOKErYoZUVtK2OVTcd8QZYq8CP62rug
	 wdX0HqIdIizYSCmVilN1j+w6WS2bOSQv+BGSVjz/yogbwhohnPgH8FettuCx7tJjGZ
	 TLDv58BIoEdpQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 07 Dec 2026 11:03:51 -0500
Subject: [PATCH] NFS: fall back to RPC when LOCALIO can't start an I/O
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
Message-Id: <20261207-localio-fallback-v1-1-134e5e028ca0@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBPURVpXiRZmYw2JhkIE4t2Tl
 m/xf4WCmbDAzCpkfKhQih1yYOBOGw/ktHeDEmqUSmgekrOBEvc2hM26ixs3oVFiH1F76Nmd0dP
 7L5e1tQ+g2olrYgAAAA==
X-Change-ID: 20261207-localio-fallback-8c9e820d6e7f
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Mike Snitzer <snitzer@kernel.org>, NeilBrown <neil@brown.name>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3854; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=pQdp2aiA3CXMGBbnnwyhvxVux8OJrTpjvji8JqihmRo=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrFtjp+G4E/bNDqF57bsmTB9fKecMNJyEHNFp/b
 fNyDb5aZKuJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxbY6QAKCRAADmhBGVaC
 FTo8EACQzj3QfC2z9EZS5wIcI0v8ZLVX7ZiWihJjynWzk7n8hgP5PsmHYZ0+AIsPZ1D4QqiXCRr
 Z40VSdKKjH6McNuZDQJR76Bc6vI3KuuUbJH859Dd9s7vT6t/7gLwQt6aNzSGWVcZLurakhh6RAS
 b+n8sQkTsMFspXSRg/+4gsKfB3JjYW9rQX9fjlG8eJORmKYhpuqyxBN31C82aWeAmVTX6KiD/2y
 LXfIbVA4a2dcKD+JhwgBoQG/MNFUetzMIcihX9AXuWTp7Y52rPW6LaDZ363MEg7+/jNGzQoA5aU
 ByFciSOGwAwDBSq6NWf+oLImc7Vc3nLIbWi0DFMJZZiULhf9o92FbYA/IbNFLVD7tVn8SYqklz9
 Ytt/5/TFQq+eDLfHzI/p5QVyB0woXPC8fDKeQFOPZjrnyKGnbn14fDzdHpxpI/Be2qmXKcD2vwA
 QDBiQQaNvQsO4NK0D/ViujHHOFmcSW40yYEuPKpfGx4IXDWu8mErYCUBYeDUfJe8l05T2THt6lg
 QTRnYDB5tLlMmhlrCHZp8ZVzag3GzajMTwq6jFrYGin64kIBNo/qtvX0srWcd9EzJa8MIkGbpNz
 Y90HvGKFpjZnJnlryI4XBWQi0apkPrKXyOxTB3+LIDhKVwCmGQWJosQYNEeHTiisZGYfZiMK1Vu
 7mllFQD8ls0LVvw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When nfs_local_iocb_init() fails, nfs_local_doio() returns the error
without completing the header or putting the nfsd_file. Since commit
e43e9a3a3d66 ("nfs/localio: refactor iocb initialization"), that
happens on a GFP_NOIO allocation failure for a WRITE, or when the local
file has no read_iter or write_iter.

nfs_generic_pg_pgios() records the error in pg_error, but by then
nfs_generic_pgio() has moved the requests to hdr->pages, so error
cleanup finds nothing to clean up. The flexfiles callers ignore the
return value. Either way the header leaks, with its requests still
locked and its folios under writeback, and anything that waits on that
writeback hangs. A header with a zero byte count leaks in the same way
through the early "return 0".

The RPC path is still available, and nfs_initiate_pgio() has already
set up the RPC task. Have nfs_local_doio() put the nfsd_file and return
-EAGAIN when it can't start the I/O, and have nfs_initiate_pgio() send
the header over the wire in that case. This covers the MDS path and
flexfiles; the files layout driver never uses LOCALIO.

Fixes: e43e9a3a3d66 ("nfs/localio: refactor iocb initialization")
Fixes: 70ba381e1a43 ("nfs: add LOCALIO support")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/localio.c  | 20 ++++++++++++++++++--
 fs/nfs/pagelist.c | 11 ++++++++---
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 68b24872f752..6e90dfc177a2 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -1115,6 +1115,18 @@ nfs_local_iocb_init(struct nfs_pgio_header *hdr, struct nfsd_file *localio)
 	return iocb;
 }
 
+/**
+ * nfs_local_doio - start a READ or WRITE through the local server
+ * @clp: client the I/O is for
+ * @localio: local file, whose reference passes to this function
+ * @hdr: the I/O to start
+ * @call_ops: completion callbacks for @hdr
+ *
+ * Return: 0 if the I/O was started, or -EAGAIN if it could not be. In the
+ * latter case @localio has been released, and @hdr is untouched so that
+ * the caller can send it over the wire instead. Any other error means
+ * that @hdr has already been completed with that error.
+ */
 int nfs_local_doio(struct nfs_client *clp, struct nfsd_file *localio,
 		   struct nfs_pgio_header *hdr,
 		   const struct rpc_call_ops *call_ops)
@@ -1123,11 +1135,11 @@ int nfs_local_doio(struct nfs_client *clp, struct nfsd_file *localio,
 	int status = 0;
 
 	if (!hdr->args.count)
-		return 0;
+		goto out_fallback;
 
 	iocb = nfs_local_iocb_init(hdr, localio);
 	if (IS_ERR(iocb))
-		return PTR_ERR(iocb);
+		goto out_fallback;
 
 	switch (hdr->rw_mode) {
 	case FMODE_READ:
@@ -1148,6 +1160,10 @@ int nfs_local_doio(struct nfs_client *clp, struct nfsd_file *localio,
 		nfs_local_hdr_release(hdr, call_ops);
 	}
 	return status;
+
+out_fallback:
+	nfs_local_file_put(localio);
+	return -EAGAIN;
 }
 
 static void
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index c76c32a33be5..88944a210bec 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -809,9 +809,14 @@ int nfs_initiate_pgio(struct rpc_clnt *clnt, struct nfs_pgio_header *hdr,
 		hdr->args.count,
 		(unsigned long long)hdr->args.offset);
 
-	if (localio)
-		return nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
-				      localio, hdr, call_ops);
+	if (localio) {
+		int ret = nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
+					 localio, hdr, call_ops);
+
+		/* Not started locally: send it over the wire instead */
+		if (ret != -EAGAIN)
+			return ret;
+	}
 
 	task = rpc_run_task(&task_setup_data);
 	if (IS_ERR(task))

---
base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
change-id: 20261207-localio-fallback-8c9e820d6e7f

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

