Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429129;
	b=AZ0P41CgxM1MWndO4s+OTdxzrBZE4i/TSNscQnfewssr0xGBubM3aN6H0bdkGZ2ouJ/l
	 pP+JaZhj+K2ZEQKMUdAq3ki3ZMlSINGsCp8VXRtfMJU9UXUCOeTyWuru3pBbYN+mkzapl
	 frGFbIrSdw4yHgPmSMwIS9Yf1bRTJpps3AaidlrpPxax9IbwmsEu7IO9K6olAi36y3U4V
	 sBlUKDEZKMNLofJF/UYxKlp0NXDrC2AYKK1OKzYSNZGWLf/D+7YT6FA1MH2vpixqEBal0
	 IXdO5/Tade3va8J8R8ahywZYee9SXVPke/cJ/vGdy87GEF5q1kPWvvD6qCjP7TrmwAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QLDRLUYB6kqEiFcO3WV7gK5lPz8MgjLuXDgN6AZR770=;
	b=gsQvc3ZpwCICtyzbr2Si7B8IR8WkU/hI3R131wjoCgs0JVC4IHcndUo2rewdlaTVOhII
	 90OFJXIYGbfPsJex+9zbIs8QgGJ7V6LPANXiSWOWFWMwFxmOhrwk08zF6eb6Ra7mlQhiu
	 oRykKTHngJfvp4WOGwqJXuUFZyaWKxL59NB1P6Ys68+pVByM4gKBxNrTDpwSV+Fnty6Rl
	 SCE78t6bHo798+YD/2iUqRP73sNZHgluCRiKZAbP7mxSo0M0IUKxiEoW35dl7eBUEpdo0
	 GRmr5PRSrzduus1iI/a2Qqk2DXBI7XP/DoJhh7sKePXI6JNL6zbKLOBu58lGo4tEXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="n/U40VJ4";
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6D2606A31D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 13:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n/U40VJ4
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso17341315e9.3
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 05:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797429127; x=1798033927; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLDRLUYB6kqEiFcO3WV7gK5lPz8MgjLuXDgN6AZR770=;
        b=n/U40VJ4xZFuxwxQeHX7uQuYM6FVyzkdolpD5WskumbqCTCxQjkcvdYQfNS4K7883s
         oYGJkURPtJJSnmCwEAq27R5XIQJYLKoSq+RhM2MvCJUx7OpbjwcNWolUeS6J6ozk3P44
         i6XyjYv8MPG3D4sU4nDOo2W01U0pVPQSEGjtQNVjyw9jYEVtiOIpTO2A9M6eW+/ajosV
         w8HhaB+8HZqxFCtSgiOifCUMU9qvqIV1IpBMJ+2DKFrdtl1R2keH1qYoT68eOFyo2hoO
         vdvc9uGN/sRBk/HyaVERxXtFcJxxCJyXf9K+e6sx0CKqSGyW3D4P5zt3OMYODConpuly
         YpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429127; x=1798033927;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLDRLUYB6kqEiFcO3WV7gK5lPz8MgjLuXDgN6AZR770=;
        b=mCdY260ageFqGt6P49wplQII3AhHQQIlHzhHTRNlvv+ZQKV/91VWQvh1Qo5wBR7Z6/
         rQ/EnsXhqUC4EJgOpzWOV6Oc6oLN3tE5JVfwlnCCDpYtWx93DBxUBoyK0e3qztvjr7cc
         mQwX1s0ooBotp2lOJgS94qJygWztenfSivBAoSNcFNV+edwzU6bHNdnVX7cNYEd4nciu
         adfKIzilN2ht/RuLqY/O/beG3z+3CR+v88DV6B2Z5xD2JiFiq2Ltntxr5BEAQJKik14C
         I3lgDzdKOfz7jZVbh2QY1AdU8kf/KaQaVqBnOjRgX90fGc+TtjfpaFd2h7s5p1TK81J1
         gBtw==
X-Gm-Message-State: AB4q+uEy5z82HMSaWLiY3a9grddUTB7CmvXkKOiPpYb8Vad++7SGUfAy
	F300KEdM1d55rcj1VHpnJf8NIucFA/ZVLaUxR9ZuB1CKjLKd0sKZ4sybIX5lUO4jH+J269A4qg=
	=
X-Received: from wmsl24.prod.google.com ([2002:a05:600c:1d18:b0:4bc:1bca:b9c8])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:6209:b0:4bd:98bf:d9b3
 with SMTP id 5b1f17b1804b1-4bd98bfdbc5mr5875795e9.26.1797429126547; Wed, 16
 Dec 2026 05:52:06 -0800 (PST)
Date: Wed, 16 Dec 2026 14:52:02 +0100
In-Reply-To: <20261216135204.22245-1-dmnk@google.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216135204.22245-1-dmnk@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216135204.22245-2-dmnk@google.com>
Subject: [PATCH v4 1/2] nfsd: return GDD4_UNAVAIL on permission denial in nfsd4_get_dir_delegation()
From: Dominik Maier <dmnk@google.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Failing a directory delegation request with access denied aborts the
entire NFSv4 COMPOUND and breaks client stat() on search-only (mode
0711) directories or when an LSM or fanotify denies the open with
-EPERM.

The Linux NFS client places GET_DIR_DELEGATION before GETATTR in one
COMPOUND and does not expect NFS4ERR_ACCESS or NFS4ERR_PERM from the
delegation step.

Jump to a shared out_unavail label returning NFS4_OK with GDD4_UNAVAIL
on nfserr_acces and nfserr_perm so the trailing GETATTR still runs.
Return other errors such as non-directory or stale filehandles directly.

Fixes: 8b99f6a8c116 ("nfsd: wire up GET_DIR_DELEGATION handling")
Cc: stable@vger.kernel.org
Suggested-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
---
 fs/nfsd/nfs4proc.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 4b433794e6dc..f6f33cd8b1c5 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -2952,6 +2952,8 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
 	__be32 status;
 
 	status = nfsd_file_acquire_dir(rqstp, &cstate->current_fh, &nf);
+	if (status == nfserr_acces || status == nfserr_perm)
+		goto out_unavail;
 	if (status != nfs_ok)
 		return status;
 
@@ -2970,6 +2972,21 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
 
 	gdd->gddr_notification[0] = requested & SUPPORTED_NOTIFY_MASK;
 
+	dd = nfsd_get_dir_deleg(cstate, gdd, nf);
+	nfsd_file_put(nf);
+	if (IS_ERR(dd))
+		goto out_unavail;
+
+	gdd->gddrnf_status = GDD4_OK;
+	memcpy(&gdd->gddr_stateid, &dd->dl_stid.sc_stateid, sizeof(gdd->gddr_stateid));
+	gdd->gddr_child_attributes[0] = dd->dl_child_attrs[0];
+	gdd->gddr_child_attributes[1] = dd->dl_child_attrs[1];
+	gdd->gddr_dir_attributes[0] = dd->dl_dir_attrs[0];
+	gdd->gddr_dir_attributes[1] = dd->dl_dir_attrs[1];
+	nfs4_put_stid(&dd->dl_stid);
+	return nfs_ok;
+
+out_unavail:
 	/*
 	 * RFC 8881, section 18.39.3 says:
 	 *
@@ -2982,20 +2999,7 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
 	 * return NFS4_OK with a non-fatal status of GDD4_UNAVAIL in this
 	 * situation.
 	 */
-	dd = nfsd_get_dir_deleg(cstate, gdd, nf);
-	nfsd_file_put(nf);
-	if (IS_ERR(dd)) {
-		gdd->gddrnf_status = GDD4_UNAVAIL;
-		return nfs_ok;
-	}
-
-	gdd->gddrnf_status = GDD4_OK;
-	memcpy(&gdd->gddr_stateid, &dd->dl_stid.sc_stateid, sizeof(gdd->gddr_stateid));
-	gdd->gddr_child_attributes[0] = dd->dl_child_attrs[0];
-	gdd->gddr_child_attributes[1] = dd->dl_child_attrs[1];
-	gdd->gddr_dir_attributes[0] = dd->dl_dir_attrs[0];
-	gdd->gddr_dir_attributes[1] = dd->dl_dir_attrs[1];
-	nfs4_put_stid(&dd->dl_stid);
+	gdd->gddrnf_status = GDD4_UNAVAIL;
 	return nfs_ok;
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

