Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798832390;
	b=JJ4zYHYyh3Ua+bBtUOO+xuLlS872KJZqAynQR3Uu1eNHK19Rf37VrjyfZLHe0Vbzp2LQ
	 cj7VSJDE0L7Z7k9kMbxoIDXEFrDfUcBR4Ahe2tCtDJZCUpIzF+ivCpbgjDFDhdKcY6x6t
	 xl1Ixsa5uZ4QqSuoRAxFiY4UsulfDVNwbctjpx29rbN4mrM/XGj0UxxRyDoqpAkuenT+E
	 +zWAfWJ3HgegmvMCx33heNkQr0pViMFiXaJb9NthHbHgdSxK80D01oCa7IwaPn6MyXZp2
	 aKaIqSvapOaLF9FvsKvO8dHzjlmX0ub8HYB/DMXVAEpDn73DJVIcfJfni71qNj+miUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832390;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3e7lYp7vejBcg18NtmqsQOXhx6uwavV70BbLiHBuM1U=;
	b=KhnnvZmDvA2mwcWvXcO7S+d3tCHoUGpCYj2NBN0GGhSM9mH2ZojRCqQBOv0lg14gFTkh
	 EiCy/UE2+KW5YH4B5Xf24cAdGpSR3xbKEg++saF7G4bDq7BG+aCBH7+1lUwd5+IWzbizQ
	 juugprwUpGl3oG3UQqKJPZ8sYNPdiS8/BOKGF3H7lNwSAwtKjjG47k8i4FkK+JP9RJdJ7
	 2Jyirs+0wyhmf4c3CidLXm6Xc5hKKGezWOg+4VWjFDFNYHa/se00mW9klIMMvHFKIf7j7
	 6/LuT25VnF7WAu4Xo2V1o9Gq5MojWPXlzmk0XRfqJsLoloDj6EdU7vZB5sx6kGokG3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lh1LlXYB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BD5606A689;
	Fri,  1 Jan 2027 19:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lh1LlXYB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798832390;
	b=YTHKZe8Nh/1fb/3dxlvU3NA0X2dtbeMz+G8NHx8PI4wM3IM+pUK/sBtSW/XHBS1OtK+N
	 Fe3qu0ndlXaLAnHZQUP4N+u7vXp+xavcxe/ttEk4LdtSQGS47/NvsbEnVKhJUFUrHr9hD
	 hpdBPrzYhcIORXZUcjDbwSv/5Ot8oOliR8NlwuOzAznqmyAaC/Sx8Z/jp5aKYjWOkLHMI
	 3oyULa8azTD4EsHNHcjnTlA1luJrZnWN36yg4kMNttDzTZ4iZxvS1Siu8k1P7PYt+Ppl4
	 gFnYF71keQlBY6ioXrKApiGvrCTrFXMUChnaD71VcntvH3D0eRxK4SyiEqNIGrYEgeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798832390;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3e7lYp7vejBcg18NtmqsQOXhx6uwavV70BbLiHBuM1U=;
	b=IKFqp2+2qSXej2j8WTW1jn3PA7O45h3pPgQHfX8OapkPc5vzUGpkQEnmjD3M+tpCRisV
	 zeujNPqjgGF6ohXhWaXVDj23YEH3wqZXI+2DbwEjKX3SNwTqHGSquTikVeQlAmwGEg1N+
	 76iPMacaVxZq3TqzPP2V18QUtjdmBaU+JEhB+mOCudVvHJeSUeoWveKEJWgFEYP966ivy
	 c+Uk0IjcLwEskGVH6hpPr/mo8lNfaFw3k7prLWsPhgU3XWAOCnYo0FZ07wdG9yt/XEPUH
	 FXRCNEyE5RgHQd1J/kG1fxyoK6hEdvcAJoLeMGwrJvIKDHnGRs3MjLSZZjBOCqXE03Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9C731F000D0;
	Fri,  1 Jan 2027 19:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832390;
	bh=3e7lYp7vejBcg18NtmqsQOXhx6uwavV70BbLiHBuM1U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lh1LlXYBxkK6WZb1uaBaARkBSN3VFRQ7NfF8yxBQhKHkLDsX29Jwc8CB8GFoWqbMP
	 hybiv12Qp9a2DnWDzXod7TCVcuYY6Ev4VtK6UigrB51BTQTy84aTv8z1qICM7ZQjop
	 /DHztoQlsBDOtTTluJKpVqTLrfyZRtT2cNYP6M6MROaDOSCbg4nLrak9ON2fCpR1B/
	 Ha6UDb3wpHq24LMP8Za5jDrQxW+7RldcCdthNUjlzG3YuDo7HzJuCXDW4ED5bHaAjO
	 nwPqiTMuUbQxqSt1EAaF5urBh4apzN16RDdW06mC45tRf74cxxGsfqZslKY6c7VB2N
	 a9QqBTKwBypiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55AFE551B4;
	Fri,  1 Jan 2027 19:39:49 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 19:39:38 +0000
Subject: [PATCH 2/2] NFSv4: Do not merge clients with different transport
 security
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
Message-Id: <20270101-nfs-xprtsec-merge-v1-2-fbbeaa262370@jamessawyer.co.uk>
References: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
In-Reply-To: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798832388; l=4259;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=Hi338OzOWvgFhP4CtZQCthKnZ0H7P/6IY26mn5OF5PM=;
 b=aeWrPLDW+knnM0XDiEIfSkQJv2MuPWFb4hdHDLnfw91D+pUJOug9+5CKMIZnUkDASokcyeady
 ehD7+58Oa7XCupSyGt1B39mf+NpTEYRrZGOylyEjmNPG2Z1WYUXDalf
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

nfs_match_client() compares the xprtsec policy and the certificates, but
trunking discovery runs later and does not. Two xprtsec=mtls mounts of one
server with different cert_serial= values end up on one nfs_client, and
the second mount silently uses the certificate of the first.

Move the comparison to a helper and use it in the trunking walk as well.
On a mismatch fail the mount with -EPERM. Keep the client ID in that case,
because the older nfs_client is using it.

Two such mounts of one server now fail instead of sharing an identity.
Making them work together would need an owner string for each certificate.

Fixes: fb2cba0854a7 ("NFS: Check the TLS certificate fields in nfs_match_client()")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 fs/nfs/client.c      | 10 +---------
 fs/nfs/internal.h    | 11 +++++++++++
 fs/nfs/nfs40client.c |  8 ++++++++
 fs/nfs/nfs4client.c  | 11 +++++++++++
 fs/nfs/nfs4state.c   |  1 +
 5 files changed, 32 insertions(+), 9 deletions(-)

diff --git a/fs/nfs/client.c b/fs/nfs/client.c
index 400539cdb0ecb..33315339a238f 100644
--- a/fs/nfs/client.c
+++ b/fs/nfs/client.c
@@ -355,16 +355,8 @@ static struct nfs_client *nfs_match_client(const struct nfs_client_initdata *dat
 				continue;
 
 		/* Match the xprt security policy */
-		if (clp->cl_xprtsec.policy != data->xprtsec.policy)
+		if (!nfs_match_xprtsec(&clp->cl_xprtsec, &data->xprtsec))
 			continue;
-		if (clp->cl_xprtsec.policy == RPC_XPRTSEC_TLS_X509) {
-			if (clp->cl_xprtsec.cert_serial !=
-			    data->xprtsec.cert_serial)
-				continue;
-			if (clp->cl_xprtsec.privkey_serial !=
-			    data->xprtsec.privkey_serial)
-				continue;
-		}
 
 		refcount_inc(&clp->cl_count);
 		return clp;
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index b1f7ed6730732..e9351d02f6c79 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -92,6 +92,17 @@ struct nfs_client_initdata {
 	rpc_authflavor_t authflavor;		/* Auth flavor to use for DS connection */
 };
 
+static inline bool nfs_match_xprtsec(const struct xprtsec_parms *a,
+				     const struct xprtsec_parms *b)
+{
+	if (a->policy != b->policy)
+		return false;
+	if (a->policy != RPC_XPRTSEC_TLS_X509)
+		return true;
+	return a->cert_serial == b->cert_serial &&
+	       a->privkey_serial == b->privkey_serial;
+}
+
 /*
  * In-kernel mount arguments
  */
diff --git a/fs/nfs/nfs40client.c b/fs/nfs/nfs40client.c
index f44d68faea937..0a249642242e6 100644
--- a/fs/nfs/nfs40client.c
+++ b/fs/nfs/nfs40client.c
@@ -149,6 +149,14 @@ static int nfs40_walk_client_list(struct nfs_client *new,
 		if ((new != pos) && nfs4_same_verifier(&pos->cl_confirm,
 						       &new->cl_confirm))
 			continue;
+		/*
+		 * "pos" does not have the transport security that "new"
+		 * asked for. Fail the mount instead of using it.
+		 */
+		if (!nfs_match_xprtsec(&pos->cl_xprtsec, &new->cl_xprtsec)) {
+			status = -EPERM;
+			goto out_unlock;
+		}
 		/*
 		 * But if the cl_confirm's are different, then the only
 		 * way that a SETCLIENTID_CONFIRM to pos can succeed is
diff --git a/fs/nfs/nfs4client.c b/fs/nfs/nfs4client.c
index 440f8496b7176..0cfbe0c2783b3 100644
--- a/fs/nfs/nfs4client.c
+++ b/fs/nfs/nfs4client.c
@@ -623,6 +623,17 @@ int nfs41_walk_client_list(struct nfs_client *new,
 						     new->cl_serverowner))
 			continue;
 
+		/*
+		 * The server takes both for the same client, but "pos" does
+		 * not have the transport security that "new" asked for. Fail
+		 * the mount, and leave the client ID alone: "pos" is using it.
+		 */
+		if (!nfs_match_xprtsec(&pos->cl_xprtsec, &new->cl_xprtsec)) {
+			new->cl_preserve_clid = true;
+			status = -EPERM;
+			goto out;
+		}
+
 found:
 		refcount_inc(&pos->cl_count);
 		*result = pos;
diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c0..a3ea9fbee33ee 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -2299,6 +2299,7 @@ int nfs4_discover_server_trunking(struct nfs_client *clp,
 	case 0:
 	case -EINTR:
 	case -ERESTARTSYS:
+	case -EPERM:
 		break;
 	case -ETIMEDOUT:
 		if (clnt->cl_softrtry)

-- 
2.98.0


