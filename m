Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548486;
	b=E307hvSi/r+rGpNfWA2Ud6OzLaNB2LAeH3YF6RJAmWNehxOqWHEOd8r6UrtY4CZ/GB9C
	 3NwuUAeHPOxkDyAUB14xVgNseV5P26WAXq4BXUx6e5jkNJ0OwQcC4YEP/Ys5aADSzH2vk
	 EsFwoJ30sETaqqIP0+oybq8Uq/CjPxeyCngqMQEMobReAUJeqXAWKX2IGhaZ2YKVD5rQv
	 Xb15eQNFtfGLWZt8VosNmaOWxjspzZHDkA843cKolkEKFy3X0lF5ij7IJzfTDUGQzypLZ
	 Dn/DruXZw+AwWso+JaKUrxGwkJArkH3YgFqFZDQDWV5TmX1Wq7j8J+fkfTyktnGdozw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VcfgVkNhnPYrO/AMUgkM72eXrO/rUquRVn1xZ7Xlw/8=;
	b=4PmN1PTZAvYdVGK23o9GvjTUOLW5utc81PhXexUFgnTLnJ73KADocb09Xa6GeLKrnWjQ
	 nqHtY7ua4buc3hkCoBM8VNhGVhQ89bKAL/fAHp9EFG6kI1JIvqvRokUFPWRsWjZ5UJVkT
	 UUxMzIGYew/KVCAZyEUJ4xTLPnnicUfEFBlkHhKlZEbzPp7HoK7TDxFvTg/Tirm+UNjkP
	 X2Y7snzdySzT5xenVz2DZRxPyU3f2MgxaF52oAt0iTlnAcbEQPkhZfCcdL3ajAx1QZKdB
	 yRl0tgtnbNjfi/H6Ik5Er4n6UvVUGS28p8iGenVtWCGWzskve8q6cRSvub2bkjPHAGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJOgYwRF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6F6606A31F;
	Tue, 29 Dec 2026 12:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJOgYwRF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548485;
	b=eQEAMQwRdJznjJ5gmckycizKGycJgurivZWxG2UkFfc6QtiEPs/BZ6JlFQcFOXT189D1
	 KOqf69FQ2IT7VOciTvvf/SLYECvt4LBwM/T8TXy/Ss1ND3ARntK1Q10yLKRn3AQ577uzn
	 K0ub5RHYMpbsJWgvnQ/idW2W9bzJau74RMy8h/vb9vHvldwDny1Sj1TO2BaMGqAC3YYET
	 yyekCLymElgZLSwOP/gCKArTyf40Lexzj9CGZf5x/dbwMzZTyv+7uDtxRlxGfSJE3GnD5
	 pv5q4kuJM1dY2mc48K3X+nMB08fxqpNLEbWUGtJ0HDafdf052TFg4cUtyeqejrwla/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VcfgVkNhnPYrO/AMUgkM72eXrO/rUquRVn1xZ7Xlw/8=;
	b=DT30a5tZ+DOW2zh9ebmS2Z+BXvRgbx9KyED/1lE+xaBQvA2r08UcaV098b/77icGtb7Y
	 RupChLoRHiS+CitgJkKwko6J0rXDAJhYvxjoL5rl47zaVOOiZqDo0XIeFGooUfu8uxGpo
	 9qPCLp9FOKpR4/+QzoszViZ4iXVBCFbC825NahzUC4UCpsmm/yoU0bo4gSMbsZU0IxOfr
	 j/qMEV3w0kSn371JpyXHQl51zpOSQllkZL1nTLMG/EGS1XpdcxnWJ6HWZZxEq5KFC2pWQ
	 2v0gPCg4JVJkNxDhu3Yb3aTtlhcn+Q8gnzKijJCq5TlpgS/ikt4pNv1lEB+5ClK6lMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56C041F000DB;
	Tue, 29 Dec 2026 12:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548485;
	bh=VcfgVkNhnPYrO/AMUgkM72eXrO/rUquRVn1xZ7Xlw/8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RJOgYwRFnpEWolYrvosa5jpoFqwNXL4dxeHrluF0quCU91f2spdrbLeQSZBByDXb1
	 B2ZTsJvpQAZUMgOOIe2zUGBrpQtwin+j/QxJtlBcMfq83Lcmq7BCBm2hDXwnwoPUcz
	 cda4SNsiW58HwT8bF0fejWqylPbGMYw5HdC+Rc1GsyxVvkkXmiPE/BV0dY2c+E9AG1
	 0lafvbbNr8AY8MwgVbk0ZL+T+eE7uKEfDI/lwZ9D4AFrRH/ED4hCsH30AYEG5Mdr+y
	 hF70axtRijBF1klufZG0ZKCY6Ja/zNO9aPHi4h6LAUi3CwQIZ746L2cyOr4WhS+CCB
	 0eFLhIhJTfCyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB7305863F;
	Tue, 29 Dec 2026 12:48:04 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:48:05 +0200
Subject: [PATCH] NFS: free the losing client of nfs_get_client() via
 nfs_put_client()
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
Message-Id: <20261229-p-09-v1-1-5a795cf685a2@akamai.com>
X-B4-Tracking: v=1; b=H4sIAASsM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdA0tdM8s0C6MUc3MLA+NUJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAEy+/JZoAAAA
X-Change-ID: 20261228-p-09-69f82d77803e
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Andy Adamson <andros@netapp.com>
Cc: Trond Myklebust <Trond.Myklebust@netapp.com>, linux-nfs@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548484; l=3006;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=U2Y6hYFqqbjACdz1wiJX3uJPKt+zjhgm6EFiZR+/1Xo=;
 b=28mvjEjDrWLqukJADvS6aGKL9AhJrWQekNURCEBk2qjn8Xlhnb/9eMdbus/pCtliXcEnu5PEU
 kI7jB+MlNUZDNqbtybaNOkxaC6VE/184yx7wKq9OIdX+CwTUBusDJ+1
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

When two mounts of the same server race in nfs_get_client(), the one
that finds the other's client in nfs_match_client() frees the client
it allocated with ->free_client(). For NFSv4.0, nfs4_alloc_client()
has already registered that client in cb_ident_idr, and only
nfs_put_client() removes it from there, so the IDR keeps a pointer to
the freed client. A later CB_COMPOUND carrying that callback ident
makes nfs4_find_client_ident() take a reference on freed memory.
->free_client() also ignores any reference that such a lookup took
while the new client was still registered.

Commit d05c2007b3d8 ("NFSv4: remove callback IDR entry on client
allocation failure") fixed the nfs4_alloc_client() error path, but not
this one.

Release the losing client with nfs_put_client(), which removes the
callback ident under nfs_client_lock and frees the client only when
the last reference is dropped. The client was never added to
nfs_client_list, so initialise cl_share_link in nfs_alloc_client() to
make the list_del() in nfs_put_client() safe.

Found with an AI-assisted code review (Claude Code). Tested on a KASAN
kernel in QEMU with a reproducer (fake NFSv4.0 server, two racing
mounts, then a CB_COMPOUND for the loser's callback ident): before
this patch KASAN reported a slab-use-after-free in
nfs4_find_client_ident(); with it that CB_COMPOUND gets the same error
reply as an unknown ident, with no KASAN report in 6 runs (3 with the
loser racing, 3 with it killed while waiting in nfs_match_client()).

Fixes: f4eecd5da342 ("NFS implement v4.0 callback_ident")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
---
 fs/nfs/client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/client.c b/fs/nfs/client.c
index 400539cdb0ec..a724b8e2aa23 100644
--- a/fs/nfs/client.c
+++ b/fs/nfs/client.c
@@ -161,6 +161,7 @@ struct nfs_client *nfs_alloc_client(const struct nfs_client_initdata *cl_init)
 	clp->rpc_ops = clp->cl_nfs_mod->rpc_ops;
 
 	refcount_set(&clp->cl_count, 1);
+	INIT_LIST_HEAD(&clp->cl_share_link);
 	clp->cl_cons_state = NFS_CS_INITING;
 
 	memcpy(&clp->cl_addr, cl_init->addr, cl_init->addrlen);
@@ -454,8 +455,7 @@ struct nfs_client *nfs_get_client(const struct nfs_client_initdata *cl_init)
 		clp = nfs_match_client(cl_init);
 		if (clp) {
 			spin_unlock(&nn->nfs_client_lock);
-			if (new)
-				new->rpc_ops->free_client(new);
+			nfs_put_client(new);
 			if (IS_ERR(clp))
 				return clp;
 			return nfs_found_client(cl_init, clp);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-09-69f82d77803e

Best regards,
--  
Shahak Morag <smorag@akamai.com>


