Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660530;
	b=cHEielephigl1JelTo4HiNs1IRDp1BPExpVb+R1ioCkCSjh/yG7ppBa8llUWl7iPSrU9
	 aZbqtnZZWuDRJptcuOvKujhWjbS7h6CuUzYVtgFXttzuxavvPgEZol8huYGS5UuMl4u6k
	 +wvE78j+uxIawkgURgoBCwdVAQWAFtL0p1YdIU1VNgaiqUmNO15Wc2mZPFkzPoS3jwlJY
	 hkxY7dBQvRKFfDeYldS2l3oj9w2Ul9vH4w/h03Rq12zbS91dg+MOM32Sag16aANn5ok6Q
	 bgVnCqV+eI6igqzzr0xFc6FXjAdpovOFIzBIi1TuT/GXVNIAZrn83xxMQFKIXqwm12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660530;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=v2o8nayQwv023QaInrCNBsg6iQa6dWAwHqzNH9efJcQ=;
	b=HDQdmX7f9CwBHEaEz3qOIWfEC9fj8d2tVlaFJpfUBjadfOyMXwSKLnHW7eoI2cYcvoC+
	 8f5urZcs+W0R0tlU0RUlNFh59RUUlteXlFZyHfxclHZSfOcZQVlHuZKnB2rvbPMh2YDxu
	 xk0L0g1muHSQZ1vuTAI1+I0V6aVvEQQUUazhntzAkDorD8BOfNd4wFQmKNMa/herov14I
	 e0XHLUcvCRSLSVtZTsWJRH8NTdFe+ZKWszHAjslV1TdtABByvLa5nhpkYUJbhLpMmjoof
	 M9ebaG2swBrnaSFMrPGmzochoRKUPL1hm9xDUV1ui9GvqA2oUsqo3tmEfXrIgxtEi7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBxWKrXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDBE606A68E
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBxWKrXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A76F1F000DA;
	Wed, 30 Dec 2026 19:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660530;
	bh=v2o8nayQwv023QaInrCNBsg6iQa6dWAwHqzNH9efJcQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MBxWKrXsFBeyuvagBrleVFaz6IcC6TfkmYe0mdeDMgBkNrlRwRU2d2TNGh9VYnruQ
	 b/2WOuqXKt0LgXzEL9shsxNSuFjD1M/Ym0Sauso5NeCaXlLr6FFJCd6ueIkUpZkJzn
	 odjLXpEsm2I9UCLnL3MplIXpZs8BbRAL+cEMpMB5Ci7DNusKZCLnzkRR9jsEirAMqQ
	 Wls8RxuSTKIfNaKYqAmnBDmUL0wRIjV5MqRAtYt9SRQych6rw3Kktuzs5/71jO+Adn
	 LVI2xGdT7DtoQJXzIJLbZNV/NfYQ7tIMgXmoMc1WK8Hd+GmfOwXVqr5tb9tDs1ENhF
	 6A+wbDGV4WfLg==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 30 Dec 2026 14:55:19 -0500
Subject: [PATCH v3 5/5] NFSD: Fix a referring call list leak in CB_OFFLOAD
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
Message-Id: <20261230-nfsd-bc-fixes-v3-5-2260221d95e2@kernel.org>
References: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
In-Reply-To: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1428; i=cel@kernel.org;
 h=from:subject:message-id; bh=QQYi01CNrdfD+mV1fXutYkONX5NxKp3GMNrLz2pzdq8=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNWGrPgXtEP6rM/hSJF6hSQzZ9rdkhzWOvSPvj
 JhioHRPxkKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazVhqwAKCRAzarMzb2Z/
 lzeYEAC8thNLPzbgeBS20TKFeWFibXWKPWxVaNp16YunoFZ/1tZjucc36r1D1zLLSofjp1NayYM
 v8xllmXvw1LUkGFlH9U9Q3P8WHfb1lNd8XMROsDPCIyXzVWDli4XulaEB6DgezfPaUNPCshMEdG
 eaqxcm/8em3/L+PwFSU+cDM8FdP8E569qHEAR4bkwnMP+aRSBAABv7fS2/y+Xj1O691VwWJ10Q/
 lZzpStNJWQ3yGv55vQg+7YX3J8HDCM6bUhWG1IoCikhmLAvfo5v89rfLj+6ggYVBislk6LYvBDI
 AaDb/oEmYX/66bFrTnnAAzAyDpl3jPRd5JgnOf9sAmS4r3dmppvoMM3hDeS0XC/+C1k3OaZ/U0B
 /OJIf8o15Hk3gJjn3BtEp7CJTuBZO9JnSlfQo8HbEtuq3DF8u4VZJxSs4VqdN4UHh59UVhOcVv+
 oywt41RetCimLiLlOMbBpjLnbtjmHYmNUU19BzlAXFTf0CnO6UEamnrz1gR6ALXHnsBfy90MKCl
 dB86IWjctY1QHSAMrdqEYLKkvo5pxQH4b7lYEijdU3yAQdNet87BIjI5zWMzttwrvPG7s94O3xG
 yk7JrBehs/C5PO3sM4S7vW1fD3DToF7YLCQOjb0AiToCNB8fgPSOj2VmggZUB2kL+Y3lHCmcmHu
 BzhWxMST0/WDoGw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_send_cb_offload() allocates a referring call list for each
CB_OFFLOAD, and only nfsd4_cb_offload_done() frees the list. NFSD
does not invoke ->done for a callback that it never sends, so the
list leaks when the NFS client has no backchannel or is in courtesy
state, or when rpc_call_async() cannot allocate an rpc_task. The leak
was found by code inspection.

Free the list in nfsd4_cb_offload_release(), which runs once for every
CB_OFFLOAD whether or not NFSD sent it.

Fixes: b53a42970fa4 ("NFSD: Record each NFSv4 call's session slot index")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4proc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 2c339098fa75..bab6fc6a6ff2 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -2215,6 +2215,7 @@ static void nfsd4_cb_offload_release(struct nfsd4_callback *cb)
 	struct nfsd4_async_copy *copy =
 		container_of(cbo, struct nfsd4_async_copy, cp_cb_offload);
 
+	nfsd41_cb_destroy_referring_call_list(cb);
 	set_bit(NFSD4_COPY_F_OFFLOAD_DONE, &copy->cp_copy.cp_flags);
 	/* nfs4_put_copy needs clp; cl_cb_inflight defers free_client. */
 	nfsd4_put_client(cb->cb_clp);
@@ -2236,7 +2237,6 @@ static int nfsd4_cb_offload_done(struct nfsd4_callback *cb,
 			return 0;
 		}
 	}
-	nfsd41_cb_destroy_referring_call_list(cb);
 	return 1;
 }
 

-- 
2.56.1

