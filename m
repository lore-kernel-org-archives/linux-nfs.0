Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798635337;
	b=GPAm/bgWV9DqDVTtaQUwpxfgV9Rebyy/Fe9W8EWkajHGQDYp7qEb5gIdemGbW3Eyn/7p
	 rpgJ3NS5U8Yxz1qjPrulkA43E7UbUrNlDHZswHu9EOe3ZRfnOfZG+LpLOjFqe6O9FSJ6y
	 ZK6N00pr92qXj0SnORIH2QMoWAQNNKxstV/YC+lYo1UC9Re8eEH1ENW1ZaCiLnWu37A33
	 2Z1b/15ZKM7y9NhqYFuV6g04hXcPdB6J8o6aW360XQiWuY/58YkptxA1GSudY/1xVWy1p
	 4mekr7Rly6RMRHnIPHCaEJ0N7yq6YiWftkF1p0taBqKv1D7T8LZgZB4pgja/ftheS+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635337;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tXRQnGS6UELKUvcuWQtyqJOt+eyE3fHVmSCUj359wE=;
	b=yjFSAxl2/xqaQiUxuehlgrMPNGjMSEf7T6+BMA0+1bAPXC//wTjtflhJJa3k1qJ6gvAM
	 NrhxhQt2KI4NHx0UCT6qygQK26vyPwosyv3amwLE77AUnFZQwWF4iIWLJBSJfN0oaUDvK
	 T2k+w3BCssLMutDhSokQrei8ncJL5lcN/jSEF3EO5sMN96XgD67OZfTIzaRLliN3upsUT
	 qKxSJMbuvYzyvWeYa12amj4IpeDy043szpKh1Tp9Sx7+n++DVNa1azZHR348pG7wouamh
	 7IJc4RPuhmvI9LFcPytR2ZWoK2j2lDNEye7djpr1BVKZCs7dcWvMdAerWsBD3VfrALg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMIAEPxF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F622606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 12:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMIAEPxF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798635337;
	b=RP+HwFdZ0mYCZTxrdu+5gIczmK77hudYKZNFWLC4QNhORZpZH3EneS4Px0Bon9YQw909
	 ltGk/0ljLU/2aUXTqDzIArCB3l5jwMo+L5y/xf5vB18BXctkIMejQ15eP4xpfMojJdJK0
	 Oauh+1pQtUI46Nf7S3U/rfpCdoEotUcAVy/Q4FAizEkgTNMkBZ3fNB7szWL172TCGpxxF
	 CWGmQXpEzgLV9DKM6G59KP1l3Nuo+pshmr80bWvv5a5ygLXTAjywKWextYTAeG6A1aQWG
	 PfpfWsastFT5+x2YJz5WrrzhK1qAf84x5l9ilzx8H0onEbF1mYvQpPmDQjJ1lV1pYOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798635337;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tXRQnGS6UELKUvcuWQtyqJOt+eyE3fHVmSCUj359wE=;
	b=ywwcNjlhJ4CIp2nxYHm0d+i9/LlTabvwZliDt0U0GnKif9gOuzTHguIvmUDRBP2fx21r
	 BTKJ/1BWco2gNJiiz+ntc2Wlm/KO3JV3Jq1lcLHE1drOz91/kukux0gTH+vMnxR7z8nBe
	 6DSQk27hOApJpXKnH7eBUa92/pWmEyE5kAmyaYHrYzRk1HN70W10kRfe8J+Jvekvnm6v4
	 5xA+0E10JwhKlarM8emJ/FsGIDAS6ZRR7fXgo2I94rtXRcrZi+xjEknTwK8JEcw0jbeEx
	 I1YjbsXylxBTzV4VWDoguKbXFoGbG2wV/rWnFciLdOiHG5O/Ob6pfda0A7Yhtl4nOiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F262C1F000DA;
	Wed, 30 Dec 2026 12:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635337;
	bh=7tXRQnGS6UELKUvcuWQtyqJOt+eyE3fHVmSCUj359wE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CMIAEPxFn93E1+gXASds18NcrmI9ZxIKX9G+tBpcIWefT3of384sqEWm96UfHTFNv
	 QdDDCzObXy+rJGa5+yN2wpi4R+jlpBRMNmZZtK0+sScHOZMw8V8OrG0BCI9JP+4SxA
	 MZ3wu+pMe7rJhEDzMTTaANeC4BXKrI5MOXl2ZKFY8+p9tUhlJPRDhYMdbtHMt0PZ2H
	 agnpQmu8qmQvnshl9KlSni1T2hFU/Hac3BVkXVO3OEb4zpOf1UG/yNN3pXSnIWV8+Y
	 KU+2SLX2S0jErXuA4vjfT5CU/vVw7IuwKgiPZcXaobs6k2CU0cV8fVLF6eE7gwA696
	 +sFHHgWDjTeyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57EEB58B33;
	Wed, 30 Dec 2026 12:55:36 +0000 (UTC)
From: Henrique Carvalho via B4 Relay <devnull+haraujo-de-carvalho.tuxcare.com@kernel.org>
Date: Wed, 30 Dec 2026 13:55:32 +0100
Subject: [PATCH] NFS: drop redundant wait in nfs_found_client()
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
Message-Id: <20261230-b4-nfs-cleanp-v1-1-440f45661910@tuxcare.com>
X-B4-Tracking: v=1; b=H4sIAEP/NGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3SQT3by0Yt3knNTEvAJdUyPDREsTgyRDIxNzJaCegqLUtMwKsHn
 RsbW1AD8hC9FfAAAA
X-Change-ID: 20261230-b4-nfs-cleanp-521a940b1247
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>
Cc: linux-nfs@vger.kernel.org, 
 Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798635335; l=1805;
 i=haraujo-de-carvalho@tuxcare.com; s=20261230; h=from:subject:message-id;
 bh=de0RY9jfAdVfU5/+Meo7McxN3JHcD8eIzYDN2Vt4Ssw=;
 b=v/dW558khREB71MP6GveXOCX4nEAflLWBVEGG2YlGkqey+OfB/ueQNJNo2lrXoH2QvpM6FQJn
 nseJ4tmxBMPDz2fx412vuOvwKF4kImzaq1lf0IooPkzA9ntWFkMwQgA
X-Developer-Key: i=haraujo-de-carvalho@tuxcare.com; a=ed25519;
 pk=SCoN19f3P5jbeXhD7SbYFh0LcvsOFO6WM+xJsy/6O5Q=
X-Endpoint-Received: by B4 Relay for
 haraujo-de-carvalho@tuxcare.com/20261230 with auth_id=2054
X-Original-From: Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>
Reply-To: haraujo-de-carvalho@tuxcare.com
Content-Transfer-Encoding: 7bit

From: Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>

nfs_found_client() waits for the client to finish initialising. This was
needed when nfs_match_client() could return a client that was still
being set up, but since commit c156618e1510 ("nfs: fix a deadlock in nfs
client initialization"), nfs_match_client() does that wait itself and
only returns clients that have finished initialising.

Remove the wait and get the result with nfs_client_init_status().

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>
---
 fs/nfs/client.c | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/fs/nfs/client.c b/fs/nfs/client.c
index 400539cdb0ec..d21b7712eed4 100644
--- a/fs/nfs/client.c
+++ b/fs/nfs/client.c
@@ -408,7 +408,8 @@ int nfs_wait_client_init_complete(const struct nfs_client *clp)
 EXPORT_SYMBOL_GPL(nfs_wait_client_init_complete);
 
 /*
- * Found an existing client.  Make sure it's ready before returning.
+ * Found an existing client.  nfs_match_client() has already waited for it to
+ * finish initialising, but it may have been marked as failed since.
  */
 static struct nfs_client *
 nfs_found_client(const struct nfs_client_initdata *cl_init,
@@ -416,14 +417,8 @@ nfs_found_client(const struct nfs_client_initdata *cl_init,
 {
 	int error;
 
-	error = nfs_wait_client_init_complete(clp);
+	error = nfs_client_init_status(clp);
 	if (error < 0) {
-		nfs_put_client(clp);
-		return ERR_PTR(-ERESTARTSYS);
-	}
-
-	if (clp->cl_cons_state < NFS_CS_READY) {
-		error = clp->cl_cons_state;
 		nfs_put_client(clp);
 		return ERR_PTR(error);
 	}

---
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261230-b4-nfs-cleanp-521a940b1247

Best regards,
-- 
Henrique Carvalho <haraujo-de-carvalho@tuxcare.com>


