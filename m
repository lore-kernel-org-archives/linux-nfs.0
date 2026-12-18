Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597999;
	b=NgipSLQuh+wlKhc/HveeGfSqKvoIqrHDT+gelZUOYgRo4xy1VUQWdeMht6nJ2nufYYq6
	 VUkj8bo3mlhlU8Hu2amn3UFat+M5EcS5igzkgrtUJEzNT7fXJHx6yRQgCoq7ue8PmKXNB
	 /DMoUlSXZRvuVTW2DOJwoq9leP6JE9EKJTncz4SRA06kLGZAFUZXTOuufPI13cia3x+LB
	 na9IpkKOWeNrk8JlXHNHNeo5H0IclCF+01xFSZzFDsATXJ2kg/kWyhW/CK9AIUJ//RyIr
	 ncTNHVbJYzcmVWIod/cJtoq+kkpJIpWEKJc0OIHgm7wcmZJ9uIjEpgq4RKA07f3z6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597999;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cThA2Qa/HjK9qr7S2ZfIIbnm2bIxMi43UjHLRcIai0s=;
	b=2x2vpuYG59LJJTeVCkfFDaPpGPBaElh7wFyXGF/z3AeI/PrI/FnKJCVWS2v1TgFfBBHg
	 zC/WoGeGd5cQrzhi4k41zC+AzZJ5EHd2dhxQsqD5gbaovvMSe5ptP1W9TWm9MY1h7RHVn
	 OGSC7zY97FXXdV0nNllFx0e3C4jyupGvt8oqOhao+QJhuN1kS0hd6ZU8UtgJhnhop73gU
	 6Q+VrKnD2AuVU3jF7zHb1DkLFBAh3agvCeZMzVaUD0z+Bdk7Lx70mhV8rNNBI1GA4KH3N
	 hi1Lc7toGMNY4EW5zmeWWQARMwGi0V8YugEVfw9aONfwoh0oaAEUPhgkm7pMN5ZwYrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlhYK7Y3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A07606A333;
	Fri, 18 Dec 2026 12:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlhYK7Y3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E8F1F000DC;
	Fri, 18 Dec 2026 12:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597998;
	bh=cThA2Qa/HjK9qr7S2ZfIIbnm2bIxMi43UjHLRcIai0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HlhYK7Y3S1Ksb68Q5WcRD1rgpgQBkLdiHKY09hIb7jL9lBOuNe5rTvzawnS/Ptx/N
	 dMoKM5f86dcf3aHi2vmKRhF5/0cFVX4LNVY2nGpd5hLg2+nEbDqLJESv7y1iJMvTay
	 QwrM9+0h5IzAppAwMtsepnb7kOeqwqeUtzj/G4xOiSZYS/gueqqmc6Xq7bRdOk1Sri
	 Lpx0ouE7kRsgt6cZcCROmNscSYRxEep5+Z1ph0qtQjSYbXAzUsSuOQ5oHGJ8u5/t96
	 dVilJTQGVK4hOOnKGgwMOiyFJTiw7xDf84eD7NNu+1aS6vIm8OnloorkhMJBW9tRUv
	 uCGT7JyhjCRQA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:12 -0500
Subject: [PATCH v3 03/26] NFS: fall back to RPC when LOCALIO can't start an
 I/O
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
Message-Id: <20261218-nfs-write-congestion-v3-3-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4552; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=VUFNQOsDSK+YNBgTca7QCe6qL6AKsntFVToI9mwBDaQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSskLh/9zo8HNHdHrgVuQnTQ30N3Z9IWnaANU
 tm1lJ2wrFCJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJAAKCRAADmhBGVaC
 FRRAD/9gZdkXQ8IYIy5joUqG/rbN8/rPfln65JCTAQtEnHdneV6PKu7v/fjwKjOivR8hLG6ehZx
 K1IihBFnh3Yi+T3Nb8DbYcFyR/xUjmx+cuynCOqjFzVs4FxCNpz4CVlop7azh20TXVxvKwI4vQG
 s6dBuoGgMx3TXwb+BbiCoZyAqNDiSHCKPbicFpk9v4rD2IA2cz4guhzgejaDrAaFb1uA4N1Mb3a
 SRxVuwLdqPIn6tWu1qQjUHI2QdR0GBAo3GFd5dlHhUXLyPSxGdWKpUNsA0m+Q6gUa4Wm3ssRLI/
 uCAOJXjOuXhEk/BHBOHFOBv3m2ykObG5Hhl1WfA+HKMslnm4MoVe4nUjabZo9LTaTKSo4DmRdB4
 pOJh9QTvUKsxXbvaUi8MkKtLPUpAmHYimmopeF/q+8pc79IlaS/s6zDXpiAhXJoIrgQZSlANA9R
 Eav9fSNAzZnHblpynAEDhonTW0VojpqG+j1XqA5kXw4p+Ow6Ss9UkITTGvB1BJGqfYqRiERBkdV
 fU6TZDz2mDV4IhGsBbRbDjbxVZ7dPLh8c6A+lvSOwjSXErvk1mqQE6MhEDohDpdk+tC9JUgt8Oc
 lQx+Qx1mwZSgbHuDWvJ2Tqsd1xpyd29AC0/a73qWAiTmGo4mLa/D5T/dl7Hs2i4U3w5HSnuElF4
 EAmpWPspG7wNHHg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When nfs_local_iocb_init() fails, nfs_local_doio() returns the error
without completing the header or putting the nfsd_file. Since commit
e43e9a3a3d66 ("nfs/localio: refactor iocb initialization"), that
happens on a GFP_NOIO allocation failure for a WRITE, or when the local
file has no read_iter or write_iter.

nfs_generic_pg_pgios() records the error in pg_error, but by then
nfs_generic_pgio() has moved the requests to hdr->pages, so error
cleanup finds nothing to clean up. The flexfiles layout caller ignores
the return value. Either way the header leaks, with its requests still
locked and its folios under writeback, and anything that waits on that
writeback hangs. A header with a zero byte count leaks in the same way
through the early "return 0".

The RPC path is still available, and nfs_initiate_pgio() has already
set up the RPC task. Have nfs_local_doio() put the nfsd_file and return
-EAGAIN when it can't start the I/O, and have nfs_initiate_pgio() send
the header over the wire in that case. This covers the MDS path and the
flexfiles layout. The files layout never uses LOCALIO.

Make such a WRITE NFS_FILE_SYNC. The COMMIT that follows an UNSTABLE
WRITE decides on its own whether to use LOCALIO, and it usually still
can. A LOCALIO COMMIT returns the client's boot verifier, not the
verifier that nfsd gave the WRITE, so the client would redirty the
pages and write them again. A stable WRITE needs no COMMIT, and costs
less than an UNSTABLE WRITE, a COMMIT and a second write.

Fixes: e43e9a3a3d66 ("nfs/localio: refactor iocb initialization")
Fixes: 70ba381e1a43 ("nfs: add LOCALIO support")
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/localio.c  | 27 +++++++++++++++++++++++++--
 fs/nfs/pagelist.c | 11 ++++++++---
 2 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index 68b24872f752..fbaebf9cc580 100644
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
+ * latter case @localio has been released, and @hdr is ready for the caller
+ * to send over the wire instead (a WRITE is made NFS_FILE_SYNC). Any other
+ * error means that @hdr has already been completed with that error.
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
@@ -1148,6 +1160,17 @@ int nfs_local_doio(struct nfs_client *clp, struct nfsd_file *localio,
 		nfs_local_hdr_release(hdr, call_ops);
 	}
 	return status;
+
+out_fallback:
+	nfs_local_file_put(localio);
+	/*
+	 * A COMMIT may still go through LOCALIO, and would return the
+	 * client's boot verifier rather than the one nfsd gives this WRITE.
+	 * Make the WRITE stable so that it doesn't need a COMMIT.
+	 */
+	if (hdr->rw_mode == FMODE_WRITE)
+		hdr->args.stable = NFS_FILE_SYNC;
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

-- 
2.56.1

