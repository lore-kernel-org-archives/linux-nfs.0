Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798635466;
	b=4pftgG5TAQyvWYexIqo3RfLhCSD8jYZ3iIy5TKVifO0DhwSX3EFlHiTeSbBuj/wKSMNU
	 5xSO47CZiOjbIzALsleFnwaHMU9sTys8CHIUg/4wZt2dSepWD93awdVl1HduaM7GeGFEm
	 S1BvEQZBiG9HxxndObm7FArUBE/jTatB0brUWgaVHUMk1CyEKwhMKUU45rJmuoCXQIAbf
	 88oV4IsKdAkDnMcb3zBFUMnCP6AAxA7sWOcnk3wkuZ8207tS7sZ81m5HFsmxP+N4WtnKQ
	 L/qCnAW4cz7+gyWsKkNKirD8mHRCJUKcPsQZliZZnnYCOmgtiz0a2e3151vAw31RHRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rbe+8sdn7k9uZZnkL6LMpuePW6/cUnDOiiDjMyqT+7o=;
	b=Y9PJFj4iEAB3y0oqlv5+5DR39asYLyqn4AXYVzlOR9xTFMfOCXXZ0IV9Eqo68qD1I8U0
	 8u2UaaxRsA1Q/TiGISE8A/s8a9+vI5Csxc1nuT2Lnq2BwSw5MFPRwC8URRzzQOY+GWJdF
	 BUA6JFzvl9KvJOAZVoNK2wYwZtZO0lfw7I0rW8Wj+BWsdwYMMhvXfU/XIYL0X821+a9ib
	 brtYIK5StCv1B4tRTO8pepZ6mymE20adldQQpQ3TfYqPI09C9aDThNRIsEbk0d4nRHqqg
	 1n2vlHgiSF4ZziP45xkcDJNOCrF6qA1Mi9+2Xm8tFKTaaW7ztEykobagpC+22rujhQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fFfG/f5F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD0E606A31F;
	Wed, 30 Dec 2026 12:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFfG/f5F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798635466;
	b=FBnkgF5YX76V3yUCjq+JpO9KxSI3akRfS1J7Ib3HQSHB3ETMEOw/WL6m174PdD7CjajG
	 /vkUf50jP6D6C6g5s72k3nMNKz9v9CkfjpwzoTWo8MeQhaqxlkR5SopMqg18q+ItpY1Wz
	 K4ukhVe7+AzD+3a7SEzwqRB/zTl8fOIesvmwGA237a794+nJ6UdaR3JhBuZc/9CytX9cc
	 V8sPYyBW9XsnOKoBGCuyR2uF/hNecHOsJ1l06/42DM8ngaGw7m7KoJAEzfos22zWDztDP
	 6gSXhvcV8NJubxJ/IvTcoY9WeKgg3NF1P1KZOPUtpVMShQIl/RA3WVUHhN4slvEB6vQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798635466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rbe+8sdn7k9uZZnkL6LMpuePW6/cUnDOiiDjMyqT+7o=;
	b=B3d/nI0M3jH3/Qc/iuOBL0zmqIuu7I/oWloAHDNWP9lEf1N78H1wsEAUV/e0XLPeMkdv
	 c086qwgrERwGsImb1elfGLXhHbIykdnaw6DGV5JABmz/3yrYmQLCy6yV5uhkGBEq/Chem
	 4aJ6XX3x+zLbngOVYkeOWR1333u4NY/1Xzi2NCxNVm99ffWyW/cnXmsyiBA+m0ES3WHlI
	 UzO5e4+DTuUZV6qH0q9dAa1ESq5TZuybNP46+BG5wiOK/uYW31/kMEZMymtmae76iJl3n
	 7Hy90Vm3TI9fKHt4bd5gt5HY7d9Hezeg6Lo4k31Up6uIaiy/8fG2Cfa0Wo+B/lgDi+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE2641F000D9;
	Wed, 30 Dec 2026 12:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635466;
	bh=rbe+8sdn7k9uZZnkL6LMpuePW6/cUnDOiiDjMyqT+7o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fFfG/f5FGv/tsXZaE9bACymB2eV3bUk3vf8OGkhdi8I8mFzezo0D8WStCxdKTrZEc
	 B9cGNDY5sUQvuGxFdWWy0jSeVPZ/4dUP8SCpxo2vzJ06RGZFabZHKMn7kLHNroCCfx
	 fXSFxKEIxvyqCaTyf9tHmSNNCusUrKI+M1O8xD7rmO6Vr4190xJ5aNLzGaIEV+Ot5q
	 MHJKfeTgN3KTIRwe42NAQZfpsqDBL169HHOpVrEiIcbCX8rZFv3IAO1fnkPkGEDp4W
	 4x2gO6uMlXAJysvi03+Mmyt/zfZHGeGst5qB59SjZ89ua/EcF5vS3rQPMXGqxrzYJh
	 J/HDokRRWBqFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 721D358B30;
	Wed, 30 Dec 2026 12:57:45 +0000 (UTC)
From: Henrique Carvalho via B4 Relay <devnull+haraujo-de-carvalho.tuxcare.com@kernel.org>
Date: Wed, 30 Dec 2026 13:57:40 +0100
Subject: [PATCH] NFSv4: remove callback ident when nfs_get_client() loses a
 race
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
Message-Id: <20261230-b4-nfs-cb-ident-v1-1-8da39dae768e@tuxcare.com>
X-B4-Tracking: v=1; b=H4sIAMT/NGsC/x2MywqAIBAAf0X23EKuPbBfiQ5Wa+3FQiOC8N+Tj
 sMw80LiKJxgUC9EviXJEQroSsGyu7AxyloYqKZOk6lxbjD4hMtcBIcLXU+erHbGcgulOiN7ef7
 jOOX8ASeWn9phAAAA
X-Change-ID: 20261230-b4-nfs-cb-ident-a72f291a39e5
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>, 
 linux-nfs@vger.kernel.org, stable@vger.kernel.org, 
 Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798635465; l=2485;
 i=haraujo-de-carvalho@tuxcare.com; s=20261230; h=from:subject:message-id;
 bh=FOsIeARUp+N22KgzKZCW4kb7oC/ULm49lVD36e8yBxQ=;
 b=/GtxuNV/qSLAJZwuxzKFHA3GB38hEHzylhsJpEzFIV4HujMtocAIJdSRelX723zXPJXvjeB1m
 eP7iym7FC0fDxuVEsiipDWrCMJ6YfR0qdToxLU/DgF1YVuKPDwxEcSy
X-Developer-Key: i=haraujo-de-carvalho@tuxcare.com; a=ed25519;
 pk=SCoN19f3P5jbeXhD7SbYFh0LcvsOFO6WM+xJsy/6O5Q=
X-Endpoint-Received: by B4 Relay for
 haraujo-de-carvalho@tuxcare.com/20261230 with auth_id=2054
X-Original-From: Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>
Reply-To: haraujo-de-carvalho@tuxcare.com
Content-Transfer-Encoding: 7bit

From: Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>

nfs_get_client() drops nfs_client_lock while it allocates a new client.
If another mount of the same server adds its client in the meantime, the
new one is not needed and is freed with ->free_client(). The same is done
if nfs_match_client() returns an error at that point.

For NFSv4.0, nfs4_alloc_client() has already stored the new client in
cb_ident_idr. This path never removes the entry, so the idr keeps a
pointer to freed memory. A later callback with that ident makes
nfs4_find_client_ident() take a reference on it:

  BUG: KASAN: slab-use-after-free in nfs4_find_client_ident+0x7f/0xe0
  Write of size 4 at addr ffff888005598000 by task NFSv4 callback/84
  Call Trace:
   nfs4_find_client_ident+0x7f/0xe0
   nfs4_callback_compound+0x2f0/0x1430
   nfs_callback_dispatch+0x85/0xf0
   svc_process_common+0x104b/0x1950
   svc_process+0x5ff/0xb80
   svc_recv+0x18e6/0x2530
   nfs4_callback_svc+0xbb/0x140

A similar fix, commit d05c2007b3d8 ("NFSv4: remove callback IDR entry on
client allocation failure"), fixed the error path of
nfs4_alloc_client(), but not this one.

Drop the new client with nfs_put_client() instead. The new client was
never added to nfs_client_list, so initialise cl_share_link for the
list_del() in nfs_put_client().

Fixes: f4eecd5da342 ("NFS implement v4.0 callback_ident")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>
---
 fs/nfs/client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/client.c b/fs/nfs/client.c
index 400539cdb0ec..fa30bbf1449b 100644
--- a/fs/nfs/client.c
+++ b/fs/nfs/client.c
@@ -173,6 +173,7 @@ struct nfs_client *nfs_alloc_client(const struct nfs_client_initdata *cl_init)
 			goto error_cleanup;
 	}
 
+	INIT_LIST_HEAD(&clp->cl_share_link);
 	INIT_LIST_HEAD(&clp->cl_superblocks);
 	clp->cl_rpcclient = ERR_PTR(-EINVAL);
 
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
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261230-b4-nfs-cb-ident-a72f291a39e5

Best regards,
-- 
Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>


