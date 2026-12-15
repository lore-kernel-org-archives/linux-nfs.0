Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379109;
	b=rhTDY1PCvnoei0kTK78iESgTAjiTCIfbVqZBaQ6l/XuXUd2JpLW0z9LSq1MaF6oTMVPx
	 UmrEJv9s+mBEhB4MSafak/Bbu4+s3rpfcjM+nh+F99I9I9D18Qhn36Bdp9O9IHm+lKZRp
	 CkolpqPtsa2QyUJPDzhiA5kMj33thXNKkD1tbj5wJ14CJ2fDttUOF0bpjOnjisNV/KE1U
	 T+igNNypBbrLo9j9NwPzLzTnJlj18UsnNBLfh/T/MLOUudS+AmvHKl7GSK3IGRgrw3qOF
	 0HFnZ5ew8UgebzvTK3gyFctzmVndEyI255a5WnfisvRrTn7hivhKM38ebDOaraywsEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mIUL1H2RCtgxp61DSmS4TzdTg76B7JLTulOyP87T9xc=;
	b=gyyJNvDwxn3bMTJTAcw0dWQJ46pJHUznMxBrnW82Nmsn268J9RtvQNQuwVdSJJgJ1NS0
	 U8opJAwC9W3WN2nIIpy7+I+lPzVP294Z2+Y2wbbtOicF/gR/8DhhmH87M2fqsdYnG32MW
	 Lip/cP0Ma5iTTfInMsUfb2ZAriPho7au+yqK/+/H3FoqCdsH0FzRaib8QUZ9tFem28a8Y
	 HbVDl5Kgknf8FBNva8YQga1gIyklBOUbtcS+9fRk0J7uMJ23xgAGcAw2IKnP81WP/gy5q
	 t6HJ7LWMP8ZBkkv3ttZZumrLZS+XgbldFTShQBBp5uI8vKUcK7Uv1ommxZOA/idB5Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="LbGV/vgi";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5E7606A32E
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 23:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5E7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=LbGV/vgi
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so2174902eec.1
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379108; x=1797983908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mIUL1H2RCtgxp61DSmS4TzdTg76B7JLTulOyP87T9xc=;
        b=LbGV/vgivtXLjqRd+FRVGmhgfrYkCsL+6CflLVHaAtZRyuDrZaSU6yszBNYVQuo1o5
         W7gDVMveIYm8JQmkoDCtHQKZ9CCRvktsMNmgLIhvpb917BthADSijIshP7XGVu804f0m
         R1pHbAdpVgL6dcVeCvzr81FyfEvGyVr/a/SeQTXPQHWOhrhHWmaFFmkqN3v0zUaRWpdZ
         y7y/YWJM8prpVP9itXpa5SrnPbArsN3ggvdKl18cE1jHvakhnHp306MK0H9n2OLTHe4K
         lpSVZYkrKF5W8cIMzGnQ5h2ledOyXsYcCAKHHvt28kt0UKE7wMyIM5Hv54xpk0LQ0mcO
         wBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379108; x=1797983908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mIUL1H2RCtgxp61DSmS4TzdTg76B7JLTulOyP87T9xc=;
        b=KRQbtBalDv4ivOlrFK0Is0zry+P5vT/oP9n3u+gZLahpGqXWBOEzTnM7hR+UwNuzrB
         MGVTeo/NbBKtswQe99bYi7vTNjfXCRPSGQpM0iW/KgA8YhTYuFfMfD/7DNpadYV9GkfG
         QDVf7ObQMsJhJdPaAmHMMCA3nEA+LY8uhV9K1dnJ0aC+S6xYlIu429Oe5IOOVc2kDo6q
         IT4tcav0P5H4E3SW02sayIeBZb1t65mNv4+O3qxPwz09m+oFlIbtpYljg6b7vyAscaRu
         jeH0UzRVfDQTmyMxdP/poRrF7+85XKiSnm6sOVEmnFeU4IZ+A7n9yrayGGguL4z5pwzY
         W1tA==
X-Gm-Message-State: AB4q+uE/aEaaRzKcmIObOkbo1WbyGTJQS4Fax8f9tyq4yfvOgSzkX82R
	6uaK+0nuHRQHcdMVMhHQowvbCTl2Uam/Bhscu5AYeFxgrft0529OMADIzBnvCJx2qOTUl6Usqmb
	nWHGDh06ZfJyA1Tj6DwVFkVeaBDAH006TFy+HDKvLDJobnuLlqukXAYijgohuk3tpfCISiVT7+O
	Yg+P1cbV/OiuOZYbWjadYQKojObKUKUbVxFGWI8gdJraqejVyanA==
X-Gm-Gg: AZFdTZcZVMaoTaBior2FBWDJXyx/1hb1uRSva2h37q8c63UIFcUGSEw709QjBTobmpi
	vXAzjaftVWmmW2d/+p4cadRTx0TY3idnegFh65+K2Ryu7p2f6fxwX4TV5so4gaATTiFbOmWVmcy
	Gsa12FCVoCQsWO3E2Qxs3i9HLPO4IWw7aflSDed1f7Y/vFgZESW/1zsmxfTZvzz8zjjgPwifk6e
	G9V1zFNWx3v4LSlgmPdAqeOke6RrsZXezFn6VwHfvpD5r9gUTr9jZAZjy1pbJ8iFA1USds3ukRi
	bjWl7S4wbj/POxXX8DH3oYRItCdeBrQZp/k80qzpuaWea7exxJpm2sa7KEtExAxu1wOqjSGOJZn
	aubMUfhDmSclJ+IyzKWx+Gq9HrGedAaYy6rySYStkiCSg89FCC16J6aQ7jPUq9vlPDczd1Tisrc
	xUHuFEMaqLlI+62jFZfKCLcUZEZoyvTxqAYBAkGKXnBCeSE93pgIxjWot8h5s7jpbDkEQ+NWG8t
	gt33lYh62CDfdxcxtYCNR11WnGy4oHQZuZmzdiPhmhQHcT8EEjAm5pkhw6CSP89/Su1JwfngCGS
	iaEyzVacCAVGn2wY1GVFlombDMuoVPmCIvGbbvscyCj7u/3kXaCKZoq0hjr0bvRVQpwE1B6dnJm
	oew==
X-Received: by 2002:a05:7300:7496:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38a5439ab0bmr1368051eec.15.1797379107571;
        Tue, 15 Dec 2026 15:58:27 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:27 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] NFSv4/pNFS: prevent i_size regression while layoutcommit is outstanding
Date: Tue, 15 Dec 2026 23:58:15 +0000
Message-Id: <20261215235817.1045228-2-lubao@everpuredata.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215235817.1045228-1-lubao@everpuredata.com>
References: <20261215235817.1045228-1-lubao@everpuredata.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

For layouts that need LAYOUTCOMMIT, the MDS does not learn about data
written to the data servers until it processes the LAYOUTCOMMIT. Until
then, any size it returns may be smaller than the client's i_size.

The client already ignores a smaller size from the server while its
writes are in progress (nfs_have_writebacks()). Once the data server
writes complete, that check no longer applies, but the LAYOUTCOMMIT may
still be pending or in flight.

Commit ac46bd374c9a ("pNFS: Ensure we layoutcommit before revalidating
attributes") stopped ignoring attributes while a LAYOUTCOMMIT is
outstanding, and instead sends the LAYOUTCOMMIT before the GETATTR in
__nfs_revalidate_inode(). Replies to other operations, such as OPEN,
CLOSE and LOOKUP, can still carry the old size. For example, with a
single client appending to a file:

  1. An O_APPEND write reaches the data server and completes.
  2. Before the MDS processes the LAYOUTCOMMIT, the file is opened
     again and the OPEN reply carries the old size.
  3. nfs_update_inode() writes the old size to i_size.
  4. The next O_APPEND write starts at the old size and overwrites the
     data from step 1.

Unlike nfs_inode_attrs_handle_layoutcommit(), which that commit
removed, this does not drop the size, change attribute, mtime and ctime
from replies while a LAYOUTCOMMIT is outstanding. It only ignores a
size smaller than i_size, and still applies a larger one.
nfs_writeback_check_extend() never passes on a size smaller than
i_size, so its updates are not affected.

nfs_wcc_update_inode() has the same problem with the LAYOUTCOMMIT reply,
which is applied with pre_size taken from the current i_size. If more
data reached the data servers while the LAYOUTCOMMIT was in flight,
i_size is already larger than the size in the reply, and the reply
shrinks it.

Fixes: ac46bd374c9a ("pNFS: Ensure we layoutcommit before revalidating attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Lucheng Bao <lubao@everpuredata.com>
---

Notes:
    v2:
    - Moved the nfs4_layoutcommit_release() change to its own patch (2/3).
    - Rewrote the changelog: the race involves a single client's own
      replies, not a truncating OPEN. Explain the nfs_wcc_update_inode()
      hunk.

 fs/nfs/inode.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 5a682f74d7d1..8bcf17a809fe 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1677,7 +1677,9 @@ static void nfs_wcc_update_inode(struct inode *inode, struct nfs_fattr *fattr)
 	if ((fattr->valid & NFS_ATTR_FATTR_PRESIZE)
 			&& (fattr->valid & NFS_ATTR_FATTR_SIZE)
 			&& i_size_read(inode) == nfs_size_to_loff_t(fattr->pre_size)
-			&& !nfs_have_writebacks(inode)) {
+			&& !nfs_have_writebacks(inode)
+			&& !(pnfs_layoutcommit_outstanding(inode)
+			     && nfs_size_to_loff_t(fattr->size) < i_size_read(inode))) {
 		trace_nfs_size_wcc(inode, fattr->size);
 		i_size_write(inode, nfs_size_to_loff_t(fattr->size));
 	}
@@ -2433,7 +2435,9 @@ static int nfs_update_inode(struct inode *inode, struct nfs_fattr *fattr)
 		if (new_isize != cur_isize && !have_delegation) {
 			/* Do we perhaps have any outstanding writes, or has
 			 * the file grown beyond our last write? */
-			if (!nfs_have_writebacks(inode) || new_isize > cur_isize) {
+			if ((!nfs_have_writebacks(inode) &&
+			     !pnfs_layoutcommit_outstanding(inode)) ||
+			    new_isize > cur_isize) {
 				trace_nfs_size_update(inode, new_isize);
 				i_size_write(inode, new_isize);
 				if (!have_writers)
-- 
2.34.1

