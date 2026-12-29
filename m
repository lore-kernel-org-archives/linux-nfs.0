Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561962;
	b=Sy6uMbsV4e6YO3n/SZ2mS1OGpQMFC+x5h0iQxZCsaFU400sFn/hGG5u9mBwNh2W0xsvL
	 /EcvNW5Ak0i0Z7wqpbQbKOw1LkwuwM/6wD8IM0fT2zHAsyrnxBv6WGbOFV3tq12ULpE4v
	 OaG0ye3jloarx9ci6/Xhg2W8hrPaUzdCGYsXbOkVcDFdJbV0oMZZfU6PYeYD+359XlndJ
	 3WQPL3PODpf1MkyS855rsgxwEcX499HQhkEMW987w7jaApT9V1h/gaWrbVMHxNsMNubsF
	 2Ijd+nsdGYbX9Csnlmg3ZbXLPXLZCeLbnJnMzkLoMHdflZiY8PWgjjs7j80gzGtAfbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
	b=onMZ3uKcCkD5zH9TmWpRIHr60dYjNgobqWiLCLEis8sI9HSw6CXDba2WXC+PWg0R6UxA
	 ADcSbGFkzN1e1FqonJl1uIPnrHqk4bLVUVC6Ex6Mdgg2XYJrKCflEgfubK814VuHSrJaO
	 p9Z53P4i+08iJbMvik2RpigEj9Wp/LhXjr3bFJI3kRN1CDLzXLKUU0r3NEp+7xVdV8u7u
	 hZl6KOzp4Jrwb7jwjLgaJqK+aqIiGwgMllTOz64mXmx44gVhYFqaQYyexGiIwXNeC0BEq
	 mtZ7bsdAFX6s+H0KJihr4ZjetSu4ZlfILH7dkuG53MEVZ30IkDPwVaaoJ29jCjiSNrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMv5ZVMO;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858A1606A682
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858A1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMv5ZVMO
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4255846a91.3
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561962; x=1799166762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
        b=sMv5ZVMOi3TMXYTH9eXENgsf22D1tfxTqs3ptBl8v/y96abqjK+gw8qHq393hdhKpR
         yvrgcI6MhsMxpc+bfPGpbHXDfAgMFfTPZQ0EOWJZAHYSQdS7jGE2v0km2cinyvA/0z/U
         ePGrl1zklbdVrkZ3F6tUEXLMmKyxT+uLj+ky1MCEqEPSzRUNM/NWJmvefEyXYOWyLwUs
         hQm8+wAj8iBhvAhl5aVtBJr0Pe3SsBiOCA1NJ7l26GmQmwjoxtJ+4o33MtLvmtwTC1D/
         ACdsnDgXR1YoHfYpnUTpgwnwOnorJv7LPl5/JJLTVelZ6MNRIiA9Bq8xUnJG4hqxtajR
         qwnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561962; x=1799166762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WwPmsNxl2eIIZ8OEk5YwvDb/WMvgip7s33mpXrDDbqU=;
        b=McG5lJXm/PtsD+o4UF93+K/z4NskCDE4J04Y+BWZH/m8lbi+KUskNsrJJVfI/gcz1+
         K3F6l/cpGztbDpUm3o8PB+0kISVm58xuaTdM8R9mHYVY4m5hJNng4mvddHK0pT5rRmZw
         Wse5pzQDwlMFiXV/OBJOq+Aki+s1ZrLM8f2gK/sALdkj7IUbij9UYxKvBJtZROxs+mVF
         LmU32jzBxne4zmeq2NQX/+pcEQKnv3fGqeD2z/ojSPrWyd5QQntQXknOSG/ZPmyhfEWJ
         vbhbdLDSQaqRzSf8GF/KW7DAEA6wXlBgv3AzpTHalEGtK9+slYL8lYuwXsI7EjR7KLs/
         RGYA==
X-Gm-Message-State: AB4q+uGUGSvVJgw8smh8aJJCp+ufzeymxpv85eRjxOS3fLHnRuKKjB18
	dVS/ep4t/jsy3GtxjAQWh/7RiR8zhwtk8Qzrylcn7hq/hb/NRLRXICn6tVsGxvUn
X-Gm-Gg: AZFdTZeO9j0P+2Mw0pIkhGZ67slqahRX2TjBjgY9iCSOAiXvl656p4ESxVhfUKqurTg
	wmazTyePHeOhaB1oO4OxaybXkS9helf8VvFM16/MuzOZDesYZTHJzIQkCW8MRwnCJAf5i3efT2O
	auHCoLzIpWBKSGJbKfe5KB8d84XKRT0KXu4H6Jg5N2u2aNhYJe+4giu772tzjv4zWdT+LNUcGNr
	bAj2sJOHZmZ94b9LlOnJH6wQhnNW6w9umbTJGPXL2qoQ29yupKf4U4eOMrji1Vqd0tUxQlIUBDe
	6BmQkUFM7XWGI1Z2UhrCZS5PdKvrfmZKmvZI6qW7va7Pys1G3a1WIWtfxOMni4YSptSFsRNju/J
	CuPqxqlW4SBARVE9hoa04lDfaEvis4twjqqEDRDU+Y+bs9V8zK/Fq390/yQH65yp+0F6E2HLl46
	AF0CiJpm8ZQUHKz2PGkowXsUOUXA5DEtKEoamRAhNGGIEJ/10nxLBMIeP80hTog8TRMO4t4zePI
	7F2JOKAwbTPtvUBCp5zwr7Eng0Ve+mU/0wPQRyItaaqSkDmfDxk0O9Xn4M8r0W4KKKRs15UlX4k
	l0tl12t2uI0Qb5KJq34cw44zZq8bIR8AaOlcyDOFDCE/4Lp83x05HeUtjgh4VZmQ5QIE7EYRHkI
	v+Qa6qUVvbfcEpCc+gyqN6ULgigeFrq7XlRWppcXOc8hxwBh2bjVNe3kkyiP80CKT9CWMl1G7Ei
	2N
X-Received: by 2002:a17:90b:39cf:b0:3b9:b4a2:3cb4 with SMTP id 98e67ed59e1d1-3bbbb6b5678mr20234084a91.27.1798561961798;
        Tue, 29 Dec 2026 08:32:41 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:41 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 02/14] SUNRPC: Only accept an RPCSEC_GSS handle with the version it was set up with
Date: Wed, 30 Dec 2026 02:32:10 +1000
Message-ID: <20261229163222.2650404-3-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

RFC 7861, Section 2.2 says a context must only be used with the
RPCSEC_GSS version it was set up with. The server only refused v3 child
handles used with version 1.

The upcall that creates a context does not know the version of the INIT,
so note it in the rsc when the INIT completes. Refuse a handle used with
the other version with RPCSEC_GSS_CREDPROBLEM.

The Linux NFS client uses version 1 throughout and is not affected.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index fb8207324b1d..418bbfffa20a 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -389,6 +389,7 @@ struct rsc {
 	struct gss_ctx		*mechctx;	/* the parent's, for a child */
 	struct rsc		*parent;	/* NULL unless a v3 child */
 	atomic_t		nchildren;	/* for a parent: children alive */
+	bool			gss3;		/* set up with version 3 */
 	struct rcu_head		rcu_head;
 };
 
@@ -462,6 +463,7 @@ rsc_init(struct cache_head *cnew, struct cache_head *ctmp)
 	new->mechctx = NULL;
 	new->parent = NULL;
 	atomic_set(&new->nchildren, 0);
+	new->gss3 = false;
 	init_svc_cred(&new->cred);
 }
 
@@ -475,6 +477,7 @@ update_rsc(struct cache_head *cnew, struct cache_head *ctmp)
 	tmp->mechctx = NULL;
 	new->parent = tmp->parent;
 	tmp->parent = NULL;
+	new->gss3 = tmp->gss3;
 	memset(&new->seqdata, 0, sizeof(new->seqdata));
 	spin_lock_init(&new->seqdata.sd_lock);
 	new->cred = tmp->cred;
@@ -1132,6 +1135,7 @@ svcauth_gss_proc_init_verf(struct cache_detail *cd, struct svc_rqst *rqstp,
 			   struct xdr_netobj *out_handle, int *major_status,
 			   u32 seq_num)
 {
+	struct gss_svc_data *svcdata = rqstp->rq_auth_data;
 	struct xdr_stream *xdr = &rqstp->rq_res_stream;
 	struct rsc *rsci;
 	bool rc;
@@ -1144,6 +1148,10 @@ svcauth_gss_proc_init_verf(struct cache_detail *cd, struct svc_rqst *rqstp,
 		goto null_verifier;
 	}
 
+	/* RFC 7861, 2.2: note the version, which the upcall does not know */
+	if (svcdata->clcred.gc_v == RPC_GSS_VERSION_3)
+		WRITE_ONCE(rsci->gss3, true);
+
 	rc = svcauth_gss_encode_verf(rqstp, rsci->mechctx, seq_num);
 	cache_put(&rsci->h, cd);
 	return rc;
@@ -1861,6 +1869,7 @@ static int gss3_create_child(struct cache_detail *cd, struct rsc *parent,
 	memset(&rsci, 0, sizeof(rsci));
 	cache_get(&parent->h);
 	rsci.parent = parent;
+	rsci.gss3 = true;
 	rsci.mechctx = parent->mechctx;
 
 	status = -ENOMEM;
@@ -2191,6 +2200,7 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 	struct rpc_gss_wire_cred *gc;
 	struct rsc	*rsci = NULL;
 	int		ret;
+	bool		v3;
 	struct sunrpc_net *sn = net_generic(SVC_NET(rqstp), sunrpc_net_id);
 
 	rqstp->rq_auth_stat = rpc_autherr_failed;
@@ -2238,8 +2248,9 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 		rsci = gss_svc_searchbyctx(sn->rsc_cache, &gc->gc_ctx);
 		if (!rsci)
 			goto auth_err;
-		/* A v3 child handle is not valid with an older version. */
-		if (rsci->parent && gc->gc_v != RPC_GSS_VERSION_3)
+		/* RFC 7861, 2.2: only valid with the version it was set up with */
+		v3 = gc->gc_v == RPC_GSS_VERSION_3;
+		if (READ_ONCE(rsci->gss3) != v3)
 			goto auth_err;
 		switch (svcauth_gss_verify_header(rqstp, rsci, rpcstart, gc)) {
 		case SVC_OK:
-- 
2.56.0

