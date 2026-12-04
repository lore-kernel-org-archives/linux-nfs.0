Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422268;
	b=q1H98m0rRZH62jzhkasfU0a4pnad1Mc/RWhstaTJhnN8jFlJy3stFAgBNg49eG2cDJOC
	 lYPUwk7NPTdUhkSp6398rFKP0//4Va6jRlU0Do6QshtUymv2SQVMXwFaJOFqUrKhAAn0t
	 ROUbpjjRg5dV3EEsM73PD8+uHE77eqZmx31IPPpPvHbrx0bNxcJxPn5oYuttOX9X9Dx8y
	 deIicRhxNyPQlyLZqyRVXVVDutGokdQsb5H67cjdSI4DilRxiad3WVzXft5vTH2ZCTgFG
	 PaVXSwfunzMinXGaknH8t6rapb7R+Zzt1hzFNJdA35Kmm3UNSCfPQjVZnK0E5gmdnwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422268;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ORrsqcZHEOB7y682JOh2wnpwEj8pymSNW1FMD3QBuKo=;
	b=agqs+lxQrGZGhi053lb6imsH22JZ8l7vwd01sLBNAa5qGEDPBTm3Q3UJgY5i8dFNbhs0
	 1fwH4ALA+j4VRYj+2bFTwTF/QWdx7ySV0OLmPQG4kNWb2JrHSKH4gdb3XlNrAqUjc3pA+
	 xfr+qPZ1JP201AydzY9DYJx75+wnjcXtpumf3EraBsKpQ7AicAbuYc9/SApCaVLaSoYm6
	 XQRSkJvceYdpnMCOmhm3hfWPKHBXonqsR5z2pWqIiAau9jlK5rDWQEvtpzGvXiYjbkcXh
	 l66lz9wN0yPkSj3uk12yboquLdaflOPUG3Bl/ZAHREoc42HSdl1AlaygZz3rPEn+f2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="gzsKqTQ/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xx7ZlXv6;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287DA606A68B
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 22:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287DA606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=gzsKqTQ/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xx7ZlXv6
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 6016E138030F
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:11:06 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 17:11:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796422266;
	 x=1796425866; bh=ORrsqcZHEOB7y682JOh2wnpwEj8pymSNW1FMD3QBuKo=; b=
	gzsKqTQ/ey9e0RqGn1RyY4opM8cFBMsn3E0MUbzcNS1wpfZlrcASUWLYpjp9QVVx
	UUwWa4wyIZJBncqOn+SdpKILiY2NHMvNHNZryM9J+JTYOuMTsVVaZI3OoshGBhup
	ml6w1dg7t7kzCzllpj3EyeUcOXDCt9CkS3XeF8zR7QL9rKDJ87fhs78BbZm+yoe9
	+69TaY483cfZil4tJn2uG8pDr9qO4AkC6JefRUUWU5a6GR1VueARwQkiUnqlI0Ut
	D4rHwRPt+9FcC0HG7kBBN/G65D08zKRoTOo+K80tDQEPi0HwCbfBY64GV9cV2fHJ
	UxISk3H8mUAesw+CE8qKGw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796422266; x=
	1796425866; bh=ORrsqcZHEOB7y682JOh2wnpwEj8pymSNW1FMD3QBuKo=; b=x
	x7ZlXv6Q+TrQF+Xdc8PCGVFuNzbIe3PLtVyV/04eJN4U26bgxbOrFWPHAmQEVApd
	rtJ9C0xxupuMaa77NltOMY4VfbPfqmMNMQ11TDGJKNdzsf+b7MF+fQPWzJxAwis/
	okd4xKZIoPsLzwW7wbwxh3kimWDormjUXQ7Imckb8gsdFSG9zpxX/LM8t0TPEV6E
	psNqYkzsW6LSTqJYxm2CbSkYE8uCmkyXLhIE1ewX1VlgsJLTvGU+S6mHkH4KqG7o
	RHzVRRcGzDiodxR0Q9QdUeoJDQqmhIFieHfrbne26U4xEdifK0ruwTSFSqUFnP+p
	Z3k8BW8ccesD8bStTvaJw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796422266; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KfBkBdOSKqYLdn19VyLi1EGtN2mdMeDOvslAvn38BJkxNqX
	aHmmvIt6xqg151SZS8pYvNlHJUXqiTyCecIZU3mkmg+aUiD5cWRk2llnHc3gNuW8
	ADOHJfMsR3JkZcIaUTRJNdBrAvaOlcTc3aKutbTNMKhqrhZnkYS3Sohx2cSIWphR
	HR/ljI8YTgh2kHBjBIJLbqC54IjHShpH4EawTGyL7m7xsgxWGxqzPRpb2HQaVrQH
	cXFyTwZIUDj8dqvEUOatOidvJqkJC0bLfWeR3ZTi3Z0PGp5/X9pP8xtAJly69ndo
	sKZfPwVbxIZEZwSjvQL4/zSuUz12RHvl5simtxg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ktS0P5P2gxbaL0VGTt9EtExFEbJTABV2ZEX3njBUD1A=:i3zir4ZZChIpLOi0f4gk7UccJIr3sHK/By2rMcrNu/Q=;
X-ME-Sender: <xms:ejoTa7ThchXt6zgqJrjBUOwBEjfdRnZBzaIsHkuugVJCmAt6QpacYg>
    <xme:ejoTa3mlMF4hFYsFICJA1Aqi95eyTkXW0pa87dW1QEfp1PANgyTP3kZRANG6r9Czw
    Of9hqTdY6BdpC1uS5UVN5w3xw9hA7a8oWYhVKoYZSJieYxUgZ7zGQ>
X-ME-Proxy-Cause: dmFkZTF+FJORcl1atRszSQB+cn8HTiihSAt9XYbxScvT+0oRECls2hIFCSRqvrwfGMuR90
    MbSjJ6AggCtxRG2HXFbtg24YHbCl37iUOxZjH3GfauAbuFj/75K5K1zHV6MDVg6374Cbrm
    YS8VJyHEf7XqYppLOUox7Br5AlaBTGEvi8g9VqiJAFNFDly72dPB/mb/7AdmwSSqrKS8Af
    /l+cW9HnS0HklnNWKLFwMrK6vTOLWvz9ztuNwJDPIpLTPJgfY3FRKXrXkkqp/L56T3yDTQ
    rPbGjonUdOTZ/roU55rL8dDjis8dbZVog6b9etriNc3QoDbtQ89WdV21qmNst+JFXJDsRH
    jJBOO7wGClyLLFQEWO0hyeI33qmiqF8qPNN21D0wKbUpcxXmrjuuzzxBQF52uUgbvqWYIY
    kEBtGYkYlWDhRWUy651DNemtPuR3g/KvH32HrdeIhWzzd5QIObechpIrZbREoDPP7EwM+d
    eXHNFC1AH9Jb93fFWbjW6eiW7rgVDxG+DfUPpZ82bubjkeZxWIqRCL73oUJkoBsDZMCVwl
    LbXDKItkSnQWhqj7jXauRt60+JuVoH2Kb2bwLOTTjg8fgBcfqFpvEt6zgBk36sIvc9YlZV
    mmTnjF4uxz+pXyhviyKYsh/c4TztJk5M7g9E7mNaPTR2jnrYXgIOXnQ8YN8w
X-ME-Proxy: <xmx:ejoTa_Vmwewc84b1KsR5js0jlhqpdzlvG3UQ_OCH-kuVB0E-YmWqbw>
    <xmx:ejoTa2rvHX-4s6KkTk3Ke2_zErc_Nwu9sPGJf920IQ4EMmoBcn4T6A>
    <xmx:ejoTaxnqHDqU6db8I4M5Ch22mcErI4mVS-KDyZ9YhiEye0SJ378o_A>
    <xmx:ejoTa21Al6pTHMvgjPcWKcdgSXuPE8184uJEjb1b0Mq2BW6A1ix9LA>
    <xmx:ejoTa-veTk4Dho-kB9Eb8CNvVBLVGut5HPjX8DQ41kmDsPYVfWwL9bpl>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 12842B6006E; Fri,  4 Dec 2026 17:11:06 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhA1A09r2DmR
Date: Fri, 04 Dec 2026 17:10:45 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Dave Wysochanski" <dwysocha@redhat.com>,
 "David Howells" <dhowells@redhat.com>, linux-nfs@vger.kernel.org,
 netfs@lists.linux.dev, linux-kernel@vger.kernel.org
Message-Id: <20261204-b4-nfs-netfs-reads-v1-2-1c4b6379509c@bacik.io>
In-Reply-To: <20261204-b4-nfs-netfs-reads-v1-0-1c4b6379509c@bacik.io>
References: <20261204-b4-nfs-netfs-reads-v1-0-1c4b6379509c@bacik.io>
Subject: [PATCH 2/2] NFS: Tie the netfs reference to the pageio header
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

With fscache, a netfs subrequest is finished when the last reference to
its nfs_netfs_io_data is dropped.  A pageio header takes a reference in
nfs_initiate_read(), when its RPC is set up, and drops it at the end of
nfs_read_completion().  The two do not always go together:

 - A header with NFS_IOHDR_REDO leaves nfs_read_completion() at once.
   If a data server has failed the READ, and the files or flexfiles
   driver has sent the requests again by way of other headers, the
   reference of the first header is never dropped.  The subrequest never
   ends and the folios stay locked: the reader hangs, and so does
   everybody else who wants these pages.

 - The block and SCSI layout drivers do the I/O without an RPC: no
   reference is taken, but one is dropped.  The subrequest can finish
   while the I/O is in flight, and whichever of nfs_netfs_issue_read()
   and the completion comes second uses a freed nfs_netfs_io_data.

Take the reference where the header gets the pointer, in
nfs_pgheader_init(), and drop it in every completion.  A header that is
redone adds nothing to the result: its count, EOF flag and error belong
to the attempt that was given up.

If sending the requests again fails, whoever sends them passes the error
to netfs: nfs_pageio_resend(), or nfs_netfs_issue_read() if they went
back to its own descriptor.  The header cannot carry it: when the
failure comes in nfs_pageio_complete(), only pg_error holds it and
nfs_pageio_resend() returns 0.  Without the error, the EOF flag of
another header would make netfs clear the tail and mark folios up to
date that were never read.

A redone read now comes to an end, and its replies can be short, so this
needs "NFS: Report all of a read done in parts to netfs" with it.

Fixes: 000dbe0bec05 ("NFS: Convert buffered read paths to use netfs when fscache is enabled")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/nfs/fscache.c  | 21 +++++++++++----------
 fs/nfs/fscache.h  | 14 ++++++++++++--
 fs/nfs/pagelist.c |  2 ++
 fs/nfs/read.c     |  4 +---
 4 files changed, 26 insertions(+), 15 deletions(-)

diff --git a/fs/nfs/fscache.c b/fs/nfs/fscache.c
index 8108e53addb8f..a2ca3e00616e7 100644
--- a/fs/nfs/fscache.c
+++ b/fs/nfs/fscache.c
@@ -331,19 +331,11 @@ static void nfs_netfs_issue_read(struct netfs_io_subrequest *sreq)
 	}
 out:
 	nfs_pageio_complete_read(&pgio);
+	if (pgio.pg_error < 0)
+		netfs->error = pgio.pg_error;
 	nfs_netfs_put(netfs);
 }
 
-void nfs_netfs_initiate_read(struct nfs_pgio_header *hdr)
-{
-	struct nfs_netfs_io_data        *netfs = hdr->netfs;
-
-	if (!netfs)
-		return;
-
-	nfs_netfs_get(netfs);
-}
-
 int nfs_netfs_folio_unlock(struct folio *folio)
 {
 	struct inode *inode = folio->mapping->host;
@@ -365,6 +357,14 @@ void nfs_netfs_read_completion(struct nfs_pgio_header *hdr)
 	if (!netfs)
 		return;
 
+	/*
+	 * A redone header gave up its requests, so its count, EOF flag and
+	 * error say nothing about them.  If sending them again fails, netfs
+	 * hears of it from nfs_pageio_resend() or nfs_netfs_issue_read().
+	 */
+	if (test_bit(NFS_IOHDR_REDO, &hdr->flags))
+		goto out;
+
 	sreq = netfs->sreq;
 	if (test_bit(NFS_IOHDR_EOF, &hdr->flags) &&
 	    sreq->rreq->origin != NETFS_UNBUFFERED_READ &&
@@ -376,6 +376,7 @@ void nfs_netfs_read_completion(struct nfs_pgio_header *hdr)
 	else
 		atomic64_add(hdr->good_bytes, &netfs->transferred);
 
+out:
 	nfs_netfs_put(netfs);
 	hdr->netfs = NULL;
 }
diff --git a/fs/nfs/fscache.h b/fs/nfs/fscache.h
index 9d86868f49984..a50a3cecb578b 100644
--- a/fs/nfs/fscache.h
+++ b/fs/nfs/fscache.h
@@ -82,7 +82,6 @@ static inline void nfs_netfs_inode_init(struct nfs_inode *nfsi)
 {
 	netfs_inode_init(&nfsi->netfs, &nfs_netfs_ops, false);
 }
-extern void nfs_netfs_initiate_read(struct nfs_pgio_header *hdr);
 extern void nfs_netfs_read_completion(struct nfs_pgio_header *hdr);
 extern int nfs_netfs_folio_unlock(struct folio *folio);
 
@@ -149,6 +148,9 @@ static inline void nfs_netfs_set_pgio_header(struct nfs_pgio_header *hdr,
 					     struct nfs_pageio_descriptor *desc)
 {
 	hdr->netfs = desc->pg_netfs;
+	/* Dropped by nfs_netfs_read_completion() */
+	if (hdr->netfs)
+		nfs_netfs_get(hdr->netfs);
 }
 static inline void nfs_netfs_set_pageio_descriptor(struct nfs_pageio_descriptor *desc,
 						   struct nfs_pgio_header *hdr)
@@ -159,9 +161,16 @@ static inline void nfs_netfs_reset_pageio_descriptor(struct nfs_pageio_descripto
 {
 	desc->pg_netfs = NULL;
 }
+
+static inline void nfs_netfs_set_error(struct nfs_pgio_header *hdr, int error)
+{
+	struct nfs_netfs_io_data *netfs = hdr->netfs;
+
+	if (netfs && error < 0)
+		netfs->error = error;
+}
 #else /* CONFIG_NFS_FSCACHE */
 static inline void nfs_netfs_inode_init(struct nfs_inode *nfsi) {}
-static inline void nfs_netfs_initiate_read(struct nfs_pgio_header *hdr) {}
 static inline void nfs_netfs_read_completion(struct nfs_pgio_header *hdr) {}
 static inline int nfs_netfs_folio_unlock(struct folio *folio)
 {
@@ -198,5 +207,6 @@ static inline void nfs_netfs_set_pgio_header(struct nfs_pgio_header *hdr,
 static inline void nfs_netfs_set_pageio_descriptor(struct nfs_pageio_descriptor *desc,
 						   struct nfs_pgio_header *hdr) {}
 static inline void nfs_netfs_reset_pageio_descriptor(struct nfs_pageio_descriptor *desc) {}
+static inline void nfs_netfs_set_error(struct nfs_pgio_header *hdr, int error) {}
 #endif /* CONFIG_NFS_FSCACHE */
 #endif /* _NFS_FSCACHE_H */
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index 71f0ce2bc4eab..f7e7eef0fdff6 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -1438,8 +1438,10 @@ int nfs_pageio_resend(struct nfs_pageio_descriptor *desc,
 			break;
 	}
 	nfs_pageio_complete(desc);
+	nfs_netfs_set_error(hdr, desc->pg_error);
 	if (!list_empty(&pages)) {
 		int err = desc->pg_error < 0 ? desc->pg_error : -EIO;
+		nfs_netfs_set_error(hdr, err);
 		hdr->completion_ops->error_cleanup(&pages, err);
 		nfs_set_pgio_error(hdr, err, hdr->io_start);
 		return err;
diff --git a/fs/nfs/read.c b/fs/nfs/read.c
index e7497b029d6ce..a79941e9a463c 100644
--- a/fs/nfs/read.c
+++ b/fs/nfs/read.c
@@ -203,9 +203,8 @@ static void nfs_read_completion(struct nfs_pgio_header *hdr)
 		nfs_list_remove_request(req);
 		nfs_readpage_release(req, error);
 	}
-	nfs_netfs_read_completion(hdr);
-
 out:
+	nfs_netfs_read_completion(hdr);
 	hdr->release(hdr);
 }
 
@@ -215,7 +214,6 @@ static void nfs_initiate_read(struct nfs_pgio_header *hdr,
 			      struct rpc_task_setup *task_setup_data, int how)
 {
 	rpc_ops->read_setup(hdr, msg);
-	nfs_netfs_initiate_read(hdr);
 	trace_nfs_initiate_read(hdr);
 }
 
