Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379112;
	b=iVpGaS+zuhlt34O3eU/KQnEdHa0YFEw1eshQWOP1MH/xdVhLCChc91ivIyHm76dbTI2P
	 c4CPflvOCsNfMGCFhqUI+zlcKHOI8AmgAv+t8c/ITUOAqu9s88jl6+Olt2Zke2ER8ttag
	 pZKlf3d+sgJxZx3RX4O7PRb2jsbjg4Yg+Z0V5T2IcroZyB39RTOMUtRQDl2hPWQgjqnMd
	 1IS+8NtHDuSLOuMHf70nfBZhtqYB9z/N+iifhWFVXtI25ZJWuLXBghQncjZmq6e1mHtB8
	 L9Pn6ac3NaPS6RqRRXBGxkZJUb26Vq8T4+W/O6yglfjKj6pWBNUx6eYW6qHIQ8uS6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/hLCcR+kBcs/fCsgtgkVmb/daSSNEk9P8ObVhu/w+0w=;
	b=AhkW06km6cHtZFpSmW0s3XU8zkELMw3VsVTNrcFqAThwdyY9IsC9v5U0IB6Ro1r+7Tvq
	 NfjfQEavCPjZN90KX+qsGv3+pXayqMZJ/7FVMHGgmEZ9JUY2Fpfuv1iF+duJWoohrMqJd
	 UgDzSN6XYIL2m9gM6ifLE+5CL4xLKgpDv6u6tg3Ma0/qkFYDWqsyOy4mDPaQpM86Q79NW
	 q16oQzyMFK0gXHzHXivCHI0iJ9n8o3NdmdpyEtjvRzcNG/7A3eX/jgbCqGomEulKIJXLu
	 zC7KTQ5SEQZEmCYkU6UL2my867ZJxJJ3ZC2MGVgj5eBC2R5A8e3VgDncO8D9iNywXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=N9LH5YWm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A744F606A321
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 23:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A744F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=N9LH5YWm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2194519eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379111; x=1797983911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hLCcR+kBcs/fCsgtgkVmb/daSSNEk9P8ObVhu/w+0w=;
        b=N9LH5YWm5ZL8S9705+I01CFklOZfEIf5/T0RKFyjW611LscBnC3DpaDW6WFD43cwR6
         nOPRa6F0CyJ3mX0ASTKw1rscUbbPzg+fYEid28E7CFAYzvyIwUkk9TInUd30Kz32e/Ff
         +S/xYd/ggd2sqAb81yWO2IBJjNqKOqbQlUrmohZ1L6SqixnJr9KpJ2Tg9y3jKokJs6kr
         mRaDx1G0RDZU5tMg3/u4HHSP1r7ifNPwfEDDqzZkeM30YxsbG979eyMgnsoV8kC23aOR
         mBKXiTzIDgcHqzdtx7c7DXoqY+1oc62Q0gxWS3SZWfuIrpEn+Sgufp8TCd8hsetZeuRh
         9oYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379111; x=1797983911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hLCcR+kBcs/fCsgtgkVmb/daSSNEk9P8ObVhu/w+0w=;
        b=mxuq2wC0GEIhPykQgK7Kz+nEy0zl286xV8+4EWaxfgKpHHG4/QBWThx8H8Cl5HyFUC
         XpoAsE1gmjT5e0GM2gv2KacVsOb9sTz6uNwcgQzWb0Qa7XzaYa0/+dQO5Nym2XGaMPHL
         0pEsNQW6WRUnaOZA+rMYe5Fc9RmeCwcupE6uKCjvt+7VdpNUUMThZ78sRUKyBnbf5qXO
         +JpT7WKlcqgz+p47gjWygGfYF770edXgjcJXt/vgJyyTJGY4F2u0gC7LLm1bt5mcNAEz
         FT1kLxyH5ur0KtUupn09rPv4fJ1HNOuaxRP1QZ+Eu6OUIrWdrw2e05u+DseGHuccUlIF
         EHXg==
X-Gm-Message-State: AB4q+uEquGhij1BlvRKtRZoPLGcAcBnezT84RvVBEcivus0i6wY9w3YI
	t4Bh/CiT0bb7OYCXogRvNy7JHG+avY0WLxRg9xnsfqUSruvd/tpVO+Yxisl9LOL1aYAtn2PIRDT
	p7GxrwVECWH8u2i+HOMUVxWIFJjIMN2xXX7tDCcNfxN6fqwoYJ4HTw3MOhMDdqEDy118nHdgXN3
	Tj/dTMCyR3R2veK6QCmwSvFrgXc4eI3pe1kjbu64gY9LIeRCge3Q==
X-Gm-Gg: AZFdTZeIfoJWAuLFNLa+IPEO8Ne2z4QiU78KeRv6K9LAHN36VaArWGsEaSpSMEd5kOW
	4DPPL80zC8nsp0t2fO7PcQKCaMhSs6CigABPrgksxwL/0Wub1lCWstoiqWFbEtWqVZtk/LtYXmz
	7Sy7QtgQNOZrGhR1n6IiRlPzisPqSkcZnNvpEnYi1t9ZCOlK4emIVxXu2F9J4VIygLbuU03M7Ws
	NViX0Mu5EtC3z4aBZa1/JyNXIR8F/njlFFyiMCE/oiwYqNwGDFl9cH7UgD5C0/kciv8twVzXyKV
	8F0EU6Z2kqUrk4j7fepKgqFywvmq8vwEJcxiD6BZf/r4inf3CzAeGjK5qzGgb17XhdUVAZuZRuo
	Vc/ZkQhTbyMRY1nwP/i0qXjw/kssC5JCNfDb6TPkyc/JG2UMx+s4/+oRZOfDsZv2JAmnnNuU9Mg
	BWA3aLuAIslv1zx5xyNsAfEzfqnpbMSsyrJ5ymg4wOaU/mwY+v/05tAzjyfDEZkGsAWQSLN6WzK
	0VfQYEQ8c/ePZSj3mj3Me13jHz/7tUpF6A0VoInANoCDidZA//4R5ikr+uZaGxT8aHPWxzBWLTl
	+2oQc3h9NPUPSCd6sGB9svNvCkP1xInFcR7kl2626h1uBUm6bGkouRDwBLhWNsEakA6wslgplpI
	7/Q==
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr278077eec.10.1797379110516;
        Tue, 15 Dec 2026 15:58:30 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:30 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] NFSv4/pNFS: take the LAYOUTCOMMIT attribute barrier before cleanup
Date: Tue, 15 Dec 2026 23:58:16 +0000
Message-Id: <20261215235817.1045228-3-lubao@everpuredata.com>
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

Since commit d8c951c313ed ("NFSv4.1: Don't trust attributes if a pNFS
LAYOUTCOMMIT is outstanding"), nfs4_layoutcommit_release() calls
pnfs_cleanup_layoutcommit() before it applies the reply's attributes.
Cleanup clears NFS_INO_LAYOUTCOMMITTING, which lets the next
LAYOUTCOMMIT start, but the reply's attribute barrier is only taken
afterwards, in nfs_post_op_update_inode_force_wcc().

If the release is delayed after cleanup, the next LAYOUTCOMMIT can be
sent and applied first. The older reply then takes its barrier last, so
nfs_inode_attrs_cmp() treats it as the newest, and
nfs_wcc_update_inode() rolls i_size and the change attribute back:

  release of LAYOUTCOMMIT #1          next LAYOUTCOMMIT
  ---------------------------------   ---------------------------------
  cleanup, LAYOUTCOMMITTING cleared
                                      #2 sent and applied: i_size = S2
  barrier, newer than #2's
  #1 applied: i_size = S1 < S2

Take the barrier before pnfs_cleanup_layoutcommit() and apply the
attributes afterwards with nfs_post_op_update_inode_force_wcc_locked(),
as nfs_writeback_update_inode() does. Anything that starts after cleanup
now ranks newer than this reply.

nfs4proc.c is built into nfsv4.ko, so export nfs_fattr_set_barrier() and
nfs_post_op_update_inode_force_wcc_locked() from nfs.ko.

Fixes: d8c951c313ed ("NFSv4.1: Don't trust attributes if a pNFS LAYOUTCOMMIT is outstanding")
Cc: stable@vger.kernel.org
Signed-off-by: Lucheng Bao <lubao@everpuredata.com>
---

Notes:
    v2:
    - New, split out of v1 1/2.
    - Move only the barrier before cleanup, not the whole attribute update.

 fs/nfs/inode.c    |  2 ++
 fs/nfs/nfs4proc.c | 12 ++++++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 8bcf17a809fe..9b65b98bc754 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1803,6 +1803,7 @@ void nfs_fattr_set_barrier(struct nfs_fattr *fattr)
 {
 	fattr->gencount = nfs_inc_attr_generation_counter();
 }
+EXPORT_SYMBOL_GPL(nfs_fattr_set_barrier);
 
 struct nfs_fattr *nfs_alloc_fattr(void)
 {
@@ -2239,6 +2240,7 @@ int nfs_post_op_update_inode_force_wcc_locked(struct inode *inode, struct nfs_fa
 			| NFS_INO_INVALID_BLOCKS);
 	return status;
 }
+EXPORT_SYMBOL_GPL(nfs_post_op_update_inode_force_wcc_locked);
 
 /**
  * nfs_post_op_update_inode_force_wcc - try to update the inode attribute cache
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..bd2f43b6d772 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -10123,10 +10123,18 @@ nfs4_layoutcommit_done(struct rpc_task *task, void *calldata)
 static void nfs4_layoutcommit_release(void *calldata)
 {
 	struct nfs4_layoutcommit_data *data = calldata;
+	struct inode *inode = data->args.inode;
 
+	/*
+	 * Take the barrier before pnfs_cleanup_layoutcommit() lets another
+	 * LAYOUTCOMMIT or GETATTR start, so that their attributes rank
+	 * newer than this reply's.
+	 */
+	nfs_fattr_set_barrier(data->res.fattr);
 	pnfs_cleanup_layoutcommit(data);
-	nfs_post_op_update_inode_force_wcc(data->args.inode,
-					   data->res.fattr);
+	spin_lock(&inode->i_lock);
+	nfs_post_op_update_inode_force_wcc_locked(inode, data->res.fattr);
+	spin_unlock(&inode->i_lock);
 	put_cred(data->cred);
 	nfs_iput_and_deactive(data->inode);
 	kfree(data);
-- 
2.34.1

