Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051329;
	b=QO5hRENa408tGlIG2PJzSwMQ1q8nK3SYLyScQSi91XwH84P4IX8ev7IYzzRYP2U1jk7p
	 2pqtnGti8ReSN1olCyXXLiBUTlwY5TFKJvgVvSLHlnEOTUwZkLg76bF4o+IlzDkX3Wdq0
	 elzGSJsWpScQdY/at6RSGKB0PvlRlvpnr5FIxI0+J9MwAylKb0pQ+zL1zFufRjmMCGMV8
	 z3ydH2txz/Do7/YlCKDpDTmlVii0zw5SLmBYaduEtPfxiLZyxjud4uKR8ZP6mGQvXTOGV
	 oocJG7wUbEYLBkZ/OF+Lo/C3hKkNws12FYLJgewtxDa15goZnQpykm4JVdeOnLlKyUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051329;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i/bNr1ekIAFEHQo24QCvsdh4Yyf6AEhp3tdZDg6CBxk=;
	b=GwjyL349cufQCMyMRVPFccPlyio2Nc+j0R6GgQz8oquWTblLU/agru+4ffVoXuq1K86h
	 mlLqeMshPXchGjGktSlINQCIyHkrLyS49uBa5ODs0DZNcInUIlcfQ4f6kBQtG7VUMbMcB
	 jaglK9Cam4O0SPWwVlETscnMPXVeX6tp3QKtYPjxXr9y4e7dWmooUBRI4oMMjVn1R+oCF
	 uWEfRMnMVKKAWi6byRJJTIZSrY2mYyB8zNq9mqjIx76RdOK+MFbvsSUHRll0lWaCbuIBJ
	 7bWZn87JZZJ++JEzdNgnLArmQY1KTc52/6cG8Nbs2uU5AtvhHq/4H79igHzKPkInk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6uJmbF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF573606A332
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 15:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6uJmbF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C771F00896;
	Mon, 30 Nov 2026 15:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051329;
	bh=i/bNr1ekIAFEHQo24QCvsdh4Yyf6AEhp3tdZDg6CBxk=;
	h=From:Subject:Date:To:Cc;
	b=n6uJmbF1ANqhjvo/n9TGyvz7KyNd+RkxMmgqCYWrqOTOSqyRva8tEirGVndaFA24g
	 BMje7mRD/nKt9Ee21tkD5kFKfom9U/eGl7G0Fu1Es2IAfHqrQeo8Kp3yfj6VP5/DzG
	 Q9FuRw2bpjr3SPmtlrsXs1Ywtu1ZbxsxiEhVSacK5s+cDpUUowFRGgPy9MOQmqbyIm
	 zKw6OH4Hy469NFSFq1292dB9LfxuvYECPUKp+cxb9KmjSTXAZ4WgXn/8Jw60Yphoz+
	 Q8sxSmCE/C0I+MOzpQrS7s3mgMajEKb+lccU/5aWFXRH8CDu9JLJX6wKoZJLaMhttp
	 L15N+vPDqqQ6A==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH 0/3] SUNRPC: Reject GSS headers that do not reside in
 head[0]
Date: Mon, 30 Nov 2026 10:08:38 -0500
Message-Id: <20261130-gss-rpcstart-oob-v1-0-8ce0f5b82c5a@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WASi1CvIi6S6TSNSFJmUhFK7
 26qy/f5722gLIkVbt0Gwu+kqeQG9tQBzT5HxjQ2Bmfc1dqLwaiKspBWLxVLCWgNDz0NrndsoGm
 L8JQ+v+T98Wddw5OpHp3jEbwyBvGZ5mMifp3zpCNW1ppyhH3/AjWVUiqXAAAA
X-Change-ID: 20261130-gss-rpcstart-oob-10e94c9242e0
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=2198; i=cel@kernel.org;
 h=from:subject:message-id; bh=YoywcBJPSOOEqIs8CNAdHa68jr/v1Pq35cBvOEBqjG4=;
 b=kA0DAAoBM2qzM29mf5cByyZiAGsNkXehtS+yMNsVAjY+zQvUDbqM0R/RG6Lk/8b6heAZboRZU
 YkCMwQAAQoAHRYhBCiy5bASht8kPPI+/jNqszNvZn+XBQJrDZF3AAoJEDNqszNvZn+XZ6AQAL+I
 KKDITub3OTHwXnm0Lci22vC6Pf/CpokR2n0/LJAG0ukeYKDQvdN3nmfBlrc3WOCnQWq5cH+9SAu
 A3uTLXFp0FDhazDVpZZqZ+JLDgSzKGteSGhLO4VfVrgVnmG2OHW5pswnV+ZO2Vb7rJvL7A4FNHT
 /YTKoLVIUyCXph3tYeEJh8Ige7lEniKj9ibb74QaLGOijSeoqNriWrxOV/EdWaJUHrEyS2l60BV
 mMp4ORa+AMV+Ik/sWJ3LjUsvt1PTX3asJuQqIRWO9y9MMKOtUG87hBFnmVCybWfbMhx2U48d/8P
 NeQzCv1wzudrivpAoc9TWc1emDr9MWZd6OFWfTpQjxitYxNUs9STJ/3aCQ3uU9LiHZ8G6VSuM+o
 hWijVnD9+ryL5tJ5eKcKXbGE28c0HkSVrjU7/gyi0E06RHBd9X8zLWkNU8tTmUDe+ukjJMtjeos
 Z61DDnQJal8LjReTFscY+Gf2BNEEncm665nr3CLNtuJuDwZEhe3Egrh0XKL/tZl5dF5a1YHFc/1
 cp5UHJh+628AglzyYUwYO0n82bm+wIWEAzx1kQ8HQWJK5gE71bvfejeznm3r2neBxqjr2EJZJlu
 6VptSIREZn6533sKG7ZoG8tC2xX7hbjTKqaooM8mCDGSFak/XGFTZ+wML4iwvHEcQxjsqVzcgRi
 2yrzH
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

Since v6.3, svcauth_gss_verify_header() runs gss_verify_mic() over
one kvec spanning the RPC header from the xid through the end of the
GSS credential, assuming that range resides in head[0].
gss_krb5_unwrap_v2() makes the same assumption about the privacy
token header.

Nothing enforces these assumptions. svcrdma accepts a Read chunk at
any 4-aligned position up to the inline length, and an RDMA_MSG call
with a chunk inside the RPC header ends head[0] at the chunk
position. gss_verify_mic() and gss_krb5_unwrap_v2() then read
outside rq_arg. Only a nonconforming Requester sends such a call,
but anyone holding a GSS context handle that NFSD knows can send it.

After this series, svcauth_gss denies these calls with AUTH_BADCRED
instead of decoding them. The credential check alone is not enough,
because a chunk placed after the credential passes that check and
still moves the privacy token header out of head[0].

The head[0] bound relies on svcrdma placing an RDMA_NOMSG call at
offset 0 of rq_pages[0], and on TCP and UDP keeping the first page
of a call in head[0]. This series still does not reject a Read chunk
positioned inside the procedure arguments, which RFC 8166 forbids.

The new KUnit suite was run with kunit.py under QEMU on arm64. With
the head[0] bound disabled, all 17 reject cases fail and the 3
accept cases pass. The suite checks only whether the decode accepts
a layout. It does not detect an out-of-bounds read.

---
Chuck Lever (3):
      SUNRPC: Reject a GSS credential that does not lie in head[0]
      SUNRPC: Reject a GSS privacy token header that does not lie in head[0]
      SUNRPC: Add KUnit tests for svcauth_gss_decode_credbody()

 include/linux/sunrpc/svcauth_gss.h   |   6 +
 net/sunrpc/Kconfig                   |  16 +++
 net/sunrpc/Makefile                  |   2 +
 net/sunrpc/auth_gss/svcauth_gss.c    |  10 +-
 net/sunrpc/tests/svcauth_gss_kunit.c | 255 +++++++++++++++++++++++++++++++++++
 5 files changed, 288 insertions(+), 1 deletion(-)
---
base-commit: 36fd4049e3c2bb901118e11be63bf7a7922bea8c
change-id: 20261130-gss-rpcstart-oob-10e94c9242e0

Best regards,
--  
Chuck Lever <cel@kernel.org>

