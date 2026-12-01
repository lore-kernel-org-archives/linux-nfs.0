Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134743;
	b=43gLl8noVeg1N0Aify3ok7aKHh8eWpqE9VHTaQzWdlZ9Ey4WwAp8kCBjMh9A17tE7NoJ
	 UhygfVftoCTxl03Wfk4crCnWYSiaO3/rbpICFzfHOzjLqGMqlRoiB2dkZKVPf9923DY43
	 s9I2bCLt3R9UU9oJG4NtOGki1KDua85HbyVAphM00h2imy6zTkCg9ChPNGRMx3sKNtVEE
	 iJMJ0mbyGxijnGiI6HvFHyXuh9hygQvr7Ce+QPP64qIp8hccXfpqGBtXdbMMBjkl6usQx
	 +bEJVk8ylEhT5zyPB8uh+bJxRoSTRIDOTWi71Utct8IJGpoyEgGA5MxeMxB63Aue49Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IMNcsSNDjw0EMavFvHeja43qHkCYb7HUBw6olrLT3QY=;
	b=TuJ/fJpSVfTBon9wVt0+vtz7Ijbja1gcd8KnngjgHGOx2dpGoHOJkhzOKZOAhnXeOrDX
	 UyXhUU2wPHQ/K4iBUO30qg8vJcATAv/YR2l0e8nvErthtX+SsYxKo3wdK+iCKT0CGd67O
	 Wl9BQ8mYr8U488tUbRYMhiaUc8HPOQUZ7ybmI81LQe3Kb0w/baibFxFwjv9u++0fGoSFT
	 fmHT8+vBCIsU6NPTDAzCrcYCuhoIhqPgBuDj1ikPZ5oz/Vb/t9dPaQfkQlsvGmDx2Oq91
	 YC2Fntgd2nAxs6Y44uUaO5tw0UbT4k4bWZhA794S4D8ebaBr25/H+6cxoM43g5m96Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJpMk3Tc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CE1606A335
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 14:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJpMk3Tc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796134743;
	b=WjHx0PLfZQzaqOMmQAprGwSCtDtF8Ah9PpvTOlJHt+BvIWWHnrCo9ham7q9yB6CBBpy0
	 FtsTPeomifgyjEn1ttVZAbQ7HxlrnMR9GSprarKmMQMPHK7vV+wcxF8I1ZdRwpIme5El3
	 pinXEyhMt6GyrcNnuvXuwLkiHXoj9ZFkys9A1RtrAiAAtdOVh5CzPjPd3pN3Dyy/9swxH
	 fmUUwVTlJ6QGJgQkq0bb7INpZ/CGAvCkP3cIcTY/VLuLSTeJ2albttA4bIGVtTsmiCecW
	 1JYnzl7y2ZUUkxjq8UNr7cwANx4Q+Je4xfeS1/s382FqhZbO0Q6ONGhdm3u7Bd62opg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IMNcsSNDjw0EMavFvHeja43qHkCYb7HUBw6olrLT3QY=;
	b=SMZAzsAvqZIwWYrO92ys22qLoI5lNr5YzVzqbBaKik0E1Obvvi45wyBaH0a4cmSUIW+x
	 +PgpZkIe6v330WEDZOlsyT1ODgzsJsVbK+YDbzXZFunsM4PILnGHQ2qD+8e1gp7ND26vl
	 oIxj/KentlF5XnYrffYZ4ASKLvivzfrY+Cr8yxE6xzkW6QVd12vLmOoWAdDfYZzh9WDv2
	 AH597im2nGbEJo0Lw7wAMuAAbSpnRRcJYTUrf/i2bSX+NHTJsqSQA76Na67qR9FM0zxir
	 SStaNFKWlDe3hvMmNqNTH0MMDL6gjvQj4WKLzQG4vzDcXH+wnOo1PuIkm5ovT6zyXHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EBAF1F00899;
	Tue,  1 Dec 2026 14:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134743;
	bh=IMNcsSNDjw0EMavFvHeja43qHkCYb7HUBw6olrLT3QY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YJpMk3TcYAPjZ199KGdsRSCzekYnaHDhX319gcgGxmxMlAzQfPlriTtcLP1OYN5Gt
	 UNQSd2CVQBzbg9UAUcXvQ0AMAG5u2goB3fjopss+C9OpXR086XSgGEmU1133rGZga1
	 Y0guVOMlEKQPQXGH+y6UhBP6edAZtciWiID9aQo2iNTvRKQ8gvw3pX/NWRseIgGU7Q
	 +WHaaBOPeyP0goEmUcjsOYjDeUnI0lClTZxcQ633sZxOtzi71oWfjHQzyo8lh6tHd+
	 qr0E84mlIMvJx+mwT9lV1F5/qznNm0S3wwI5n+S1vP9udt/JlAYfE0li9Wgw9ME5dW
	 SEWyt+MRtATIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6D1F4EE29;
	Tue,  1 Dec 2026 14:18:48 +0000 (UTC)
From: Christoph Engelbert via B4 Relay <devnull+me.noctarius.com@kernel.org>
Date: Tue, 01 Dec 2026 15:18:37 +0100
Subject: [PATCH 3/4] pNFS: reclaim uncommitted layout writes after a server
 restart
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
Message-Id: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-3-d2b7dff70c94@noctarius.com>
References: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
In-Reply-To: <20261201-pnfs-layoutcommit-reclaim-nfs-testing-v1-0-d2b7dff70c94@noctarius.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Christoph Hellwig <hch@lst.de>, Chuck Lever <cel@kernel.org>, 
 Christoph Engelbert <me@noctarius.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8308; i=me@noctarius.com;
 h=from:subject:message-id;
 bh=Gd1SacRsXv74sFiS2PUWYF9YBPC8vHoPLzr3ygRgIGE=;
 b=owEBiQJ2/ZANAwAIAVhbnBNI3YM5AcsmYgBrDtdFzPld9c75p6BR4BZVsHcjXQDNOmQUmPoQO
 glneCbDsBSJAk8EAAEIADkWIQS7rwhH2diBc7a5gYtYW5wTSN2DOQUCaw7XRRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQWFucE0jdgzmV6RAAgZ4IZWFu3OU7uLJ2j6Q5G1ypdOCRIZL
 yS5DvV53ihAnf+L8ABMRg4QZVim0jG30tBTSkYVbrm/6HiT6JQEm8q1I+vVqlR+mBoOZVUVrOUR
 zVhSDlBgqWpOhEIYkR+cvizeY/jX8jKG26OSPZLNdfqUYjqSb6jfsU45vLjM9bjSdXw3MahVIm4
 kRWz/fMFi5IfB2NEXzT0GsO5X42ukn5GkKvJbfM7CVBJqB4wX2Z5qHr8GL5ukMEFw+dL9SNXVzu
 PBL8/0NhSUjz6ZluDj8vtK1w0fEQHfvwEfZkxNQZ4PvnJ/HS6JBRoqH6SDmhTjkRV8LsuYd4HGJ
 ATlmIbUeY7YRQ2GEEDdH29UY3te3YPpUDa+w3vfe5DHwyC6OBAambl9nmpwBWqoz/krDUkr2cLe
 laAlBZXGjGoMHo7K4nj7OY/yXLthETZClV9YM2mBwhym1QRqu/mj2S5k6hsjBrqWH49tuc4cNmy
 60YkzzrFQvGr9qZohW67Jsqhvk62TxFQe5FPDHj2A6dExc5/QBFOtEW4swnVDsHKOmsxEY2osGg
 +Xj0P1Tv/zo22teBViPBE846Y6xN9rWm1eJoBXLclS8KuFxCVGHcU+G4ZKlcZZmiOP99H4550Rb
 nqMdd4W1DKledzjwFR+JDMztgFIUyu97SllUBdgg3+ihZRoAy47M=
X-Developer-Key: i=me@noctarius.com; a=openpgp;
 fpr=BBAF0847D9D88173B6B9818B585B9C1348DD8339
X-Endpoint-Received: by B4 Relay for me@noctarius.com/default with
 auth_id=1712
X-Original-From: Christoph Engelbert <me@noctarius.com>
Reply-To: me@noctarius.com
Content-Transfer-Encoding: 7bit

From: Christoph Engelbert <me@noctarius.com>

A client that wrote to the storage devices through a layout, and had
not committed the layout when the metadata server restarted, has data
on the devices that the server does not know about. On a block or SCSI
layout it sits in blocks the server allocated as unwritten, which every
other client reads as zeros. The writer finds out only if a
LAYOUTCOMMIT it sends after the restart fails.
RFC 8881, section 12.7.4 gives a LAYOUTCOMMIT with loca_reclaim set,
sent during the server's grace period, as the only way to recover it.

The client never sends one. On a restart, pnfs_layout_handle_reboot()
returns and invalidates the layouts, and the layout driver's record of
what was written under them goes with them.

Add a prepare_layoutcommit_reclaim operation for layout drivers that
can say which writes the server has not acknowledged, and send a
reclaiming LAYOUTCOMMIT from pnfs_layout_handle_reboot(), which runs in
the state manager after the opens are reclaimed and before
RECLAIM_COMPLETE, for every layout before it is returned or
invalidated. The reclaim does not take NFS_INO_LAYOUTCOMMITTING: a
commit sent before the restart may still hold it, waiting for the
recovery this runs in.

An error that leaves the server unasked keeps the layout and retries
recovery. A server that refuses the reclaim has lost the data, which is
recorded as a writeback error on the mapping, so that the next fsync()
or close() reports it instead of returning 0.

Fixes: 863a3c6c686d ("NFSv4.1: layoutcommit")
Signed-off-by: Christoph Engelbert <me@noctarius.com>
---
 fs/nfs/pnfs.c | 130 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/pnfs.h |   8 ++++
 2 files changed, 135 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index d2ff78acbed9..f0906f27f99c 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -919,6 +919,110 @@ pnfs_layout_bulk_destroy_byserver_locked(struct nfs_client *clp,
 	return 0;
 }
 
+/*
+ * Errors after which a reclaiming LAYOUTCOMMIT is sent again on the next
+ * pass of recovery, rather than taken as the server's refusal.
+ */
+static bool pnfs_layoutcommit_reclaim_again(int status)
+{
+	switch (status) {
+	case -NFS4ERR_DELAY:
+	case -NFS4ERR_BADSESSION:
+	case -NFS4ERR_DEADSESSION:
+	case -NFS4ERR_BADSLOT:
+	case -NFS4ERR_SEQ_MISORDERED:
+	case -NFS4ERR_CONN_NOT_BOUND_TO_SESSION:
+	case -NFS4ERR_STALE_CLIENTID:
+	case -ENOMEM:
+	case -EAGAIN:
+	case -ETIMEDOUT:
+		return true;
+	}
+	return false;
+}
+
+/*
+ * Send one reclaiming LAYOUTCOMMIT. Returns 1 when the layout driver could
+ * fit only part of the writes into it and another has to follow, 0 when
+ * none are left, and a negative error otherwise.
+ */
+static int pnfs_layoutcommit_reclaim_one(struct inode *inode)
+{
+	struct pnfs_layoutdriver_type *ld = NFS_SERVER(inode)->pnfs_curr_ld;
+	struct nfs4_layoutcommit_data *data;
+	struct pnfs_layout_hdr *lo;
+	int status, more = 0;
+
+	data = kzalloc_obj(*data, GFP_NOFS);
+	if (!data)
+		return -ENOMEM;
+
+	spin_lock(&inode->i_lock);
+	lo = NFS_I(inode)->layout;
+	if (!lo || !pnfs_layout_is_valid(lo)) {
+		spin_unlock(&inode->i_lock);
+		kfree(data);
+		return 0;
+	}
+	nfs4_stateid_copy(&data->args.stateid, &lo->plh_stateid);
+	data->cred = get_cred(lo->plh_lc_cred);
+	spin_unlock(&inode->i_lock);
+
+	INIT_LIST_HEAD(&data->lseg_list);
+	data->args.inode = inode;
+	data->args.reclaim = true;
+	data->args.bitmask = NFS_SERVER(inode)->cache_consistency_bitmask;
+	nfs_fattr_init(&data->fattr);
+	data->res.fattr = &data->fattr;
+	data->res.server = NFS_SERVER(inode);
+
+	status = ld->prepare_layoutcommit_reclaim(&data->args);
+	if (status == -ENOSPC) {
+		more = 1;
+	} else if (status) {
+		put_cred(data->cred);
+		kfree(data);
+		return status == -ENODATA ? 0 : status;
+	}
+
+	status = nfs4_proc_layoutcommit(data, true);
+	return status ? status : more;
+}
+
+/*
+ * Commit the writes made under a layout granted before the server
+ * restarted. The data is on the storage devices, but only a LAYOUTCOMMIT
+ * with loca_reclaim set, sent during the server's grace period, makes the
+ * server record where (RFC 8881, section 12.7.4), and once the layout is
+ * destroyed the layout driver no longer knows either.
+ *
+ * Returns -EAGAIN when recovery should try again. A server that refuses
+ * the reclaim has lost the data, which is recorded as a writeback error on
+ * the mapping for fsync() and close() to report.
+ */
+static int pnfs_layoutcommit_reclaim(struct inode *inode)
+{
+	struct pnfs_layoutdriver_type *ld = NFS_SERVER(inode)->pnfs_curr_ld;
+	int status;
+
+	if (!ld || !ld->prepare_layoutcommit_reclaim)
+		return 0;
+
+	do {
+		status = pnfs_layoutcommit_reclaim_one(inode);
+	} while (status == 1);
+
+	if (!status)
+		return 0;
+	if (pnfs_layoutcommit_reclaim_again(status))
+		return -EAGAIN;
+	mapping_set_error(inode->i_mapping, -EIO);
+	pr_warn_ratelimited("NFS: %s refused to reclaim writes to inode %llu after a restart: %d\n",
+			    NFS_SERVER(inode)->nfs_client->cl_hostname,
+			    inode->i_ino, status);
+	return 0;
+}
+
 static int
 pnfs_layout_free_bulk_destroy_list(struct list_head *layout_list,
 				   enum pnfs_layout_destroy_mode mode)
@@ -935,6 +1039,21 @@ pnfs_layout_free_bulk_destroy_list(struct list_head *layout_list,
 			lo->plh_inode->i_ino);
 		inode = lo->plh_inode;
 
+		if (mode == PNFS_LAYOUT_REBOOT &&
+		    pnfs_layoutcommit_reclaim(inode) == -EAGAIN) {
+			/*
+			 * Keep the layout for the next pass: once it is
+			 * invalid, its writes can no longer be reclaimed.
+			 */
+			spin_lock(&inode->i_lock);
+			list_del_init(&lo->plh_bulk_destroy);
+			spin_unlock(&inode->i_lock);
+			pnfs_put_layout_hdr(lo);
+			nfs_iput_and_deactive(inode);
+			ret = -EAGAIN;
+			continue;
+		}
+
 		pnfs_layoutcommit_inode(inode, false);
 
 		spin_lock(&inode->i_lock);
@@ -1054,6 +1173,10 @@ static int pnfs_layout_bulk_list_reboot(struct list_head *list)
 
 	list_for_each_entry(lo, list, plh_bulk_destroy) {
 		server = NFS_SERVER(lo->plh_inode);
+		/* Returning the layout ends the record of what it wrote. */
+		ret = pnfs_layoutcommit_reclaim(lo->plh_inode);
+		if (ret)
+			goto err;
 		ret = pnfs_layout_return_on_reboot(lo);
 		switch (ret) {
 		case 0:
@@ -1081,8 +1204,7 @@ int pnfs_layout_handle_reboot(struct nfs_client *clp)
 	pnfs_layout_build_recover_list_byclient(clp, &list);
 	if (!list_empty(&list))
 		ret = pnfs_layout_bulk_list_reboot(&list);
-	ret2 = pnfs_layout_do_destroy_byclid(clp, &list,
-					     PNFS_LAYOUT_INVALIDATE);
+	ret2 = pnfs_layout_do_destroy_byclid(clp, &list, PNFS_LAYOUT_REBOOT);
 	if (!ret)
 		ret = ret2;
 	return (ret == 0) ?  0 : -EAGAIN;
@@ -3741,7 +3863,9 @@ void pnfs_cleanup_layoutcommit(struct nfs4_layoutcommit_data *data)
 
 	if (nfss->pnfs_curr_ld->cleanup_layoutcommit)
 		nfss->pnfs_curr_ld->cleanup_layoutcommit(data);
-	pnfs_list_write_lseg_done(data->args.inode, &data->lseg_list);
+	/* A reclaim takes neither segments nor NFS_INO_LAYOUTCOMMITTING. */
+	if (!data->args.reclaim)
+		pnfs_list_write_lseg_done(data->args.inode, &data->lseg_list);
 }
 
 /*
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index bbe56b682dc0..b4d212e990cd 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -127,6 +127,7 @@ enum pnfs_layout_destroy_mode {
 	PNFS_LAYOUT_INVALIDATE = 0,
 	PNFS_LAYOUT_BULK_RETURN,
 	PNFS_LAYOUT_FILE_BULK_RETURN,
+	PNFS_LAYOUT_REBOOT,
 };
 
 struct nfs4_deviceid_node;
@@ -198,6 +199,13 @@ struct pnfs_layoutdriver_type {
 
 	void (*cleanup_layoutcommit) (struct nfs4_layoutcommit_data *data);
 	int (*prepare_layoutcommit) (struct nfs4_layoutcommit_args *args);
+	/*
+	 * As prepare_layoutcommit, for a LAYOUTCOMMIT with loca_reclaim set
+	 * after a server restart: encode every write made under the layout
+	 * that the server has not acknowledged, including those of a commit
+	 * still in flight. Returns -ENODATA when there is none.
+	 */
+	int (*prepare_layoutcommit_reclaim) (struct nfs4_layoutcommit_args *args);
 	int (*prepare_layoutstats) (struct nfs42_layoutstat_args *args);
 
 	void (*cancel_io)(struct pnfs_layout_segment *lseg,

-- 
Git-157)


