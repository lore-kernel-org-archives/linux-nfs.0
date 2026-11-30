Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054663;
	b=grKttx/6HWSmIALnsMSxUVj685t7lPogXXZ2RjUGr2g3Z+Qf8yXvgTri0U9l95Umz2Dm
	 EuEFHA0wQhA3oqV/Y2PhjiQ4Eu3dVFTBCY9RGJuRjSRdSRw4GwJNyNXl9XfEsVcg9bXCb
	 rMVGjl3gFRQQNS/7ChRIK/ywlHK7h4LrFR8SyV1p/oV29WEPZg4obf67AMKvc+T5ReEKv
	 RPK963W9A1xo5expiEcA+aDoDkzA8RbOOOv1VgCFpEUj41rlo5i4J8yVZqohVCH1YDBbP
	 1vMWBzst4rclp2qa/Ue5ouduL1DjtpNcaVxIcFWwP/JC4Vre7GB7GnrUPwN9cZABeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lymYMAFOP5/Cu7ZxIy13mhtWsavdF1JKMeGpTp2X5U4=;
	b=Iki+KePWyzD89pLw4K8xug4cUnTJF6RAT8HW1MT7w51o234aYaOmOtehkAF0vIDvuqOE
	 LweJiFBRv81GbU7S79onAyqj1kyMy9Zf5EdsceF7iOCfOwfRgxcTwwj8Z0FFYJjjoSN2N
	 aDWk9rUGE7Dtw90zKF0YITbK3vXScHzPjhSXikx72g0ZfTle88R57TcusBZnJTUEWm+3l
	 7BeGlRyB4Et/bHBrEiDtss8zwEVJvl41gjxpJ+3jAoIBMedngxOiqK6bcTPVkJkhkvxRT
	 otU/H7hWrVVYquzceAsTSV1t1v5meGXWDXPBb6ifE06CbLvzp7m0i4fj2mraIR0rBbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F6EB6DOu;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF170606A33A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF170606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F6EB6DOu
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50e035a2d5so986878466b.3
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 08:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054661; x=1796659461; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lymYMAFOP5/Cu7ZxIy13mhtWsavdF1JKMeGpTp2X5U4=;
        b=F6EB6DOuPQlPLojl4975Kpfp9hROtXq2iLl1HkSlDIWjuMY/y3FyIFJ8XomsNiF6i5
         oLScD9K+P0q/umPHDR2GYHOIcLXd3JiNJjiSlnwJ0nnG7qqnB7aOyap0zIiXrQzHen0h
         hGyZRpadI2Qn+sOwWH4u64aAp7/wZ5USUeintrJWaLmHvzfuMDAMj2yshHgDZ/FnzVdD
         U0fPEfWkzBlNv9BFubcPnIFim/ArgRcHir/xNMePadeERSqkq9d4cF/xVu9UWsYI2nwu
         koCLIoVzmEateJIqJqQXXaUt81rnY471AQtGsn2s3QhKYIanXDoC7L0x8PqtfhVmwGHX
         XLFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054661; x=1796659461;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lymYMAFOP5/Cu7ZxIy13mhtWsavdF1JKMeGpTp2X5U4=;
        b=ecQI/bQgLtFx5OgKrUVH+XHzpNnoOkuo6n89mz8+HYRG4RkiODJMQKMstA+OQLIpJR
         XxGKCiaHkctWvzk8qoIUVgkimU0BLorULHP26bo7MkNYuj4S+6FjnLaknJQs9pPZpdBX
         iOR5TCrNkHyycKHdqBB/p7kfELVp8gl5lMLmYrRbMqhXDLTZr4wgq/reGW/WyGa7k2TH
         vTUGBO6ud7KORyWhmCuyo9MfV4NZ9/Re0ce1IdHmqueC8f0kYMz+DIz1Sd5FhAAtwc+U
         ZrGt+SCQvsNJf14hugim0Wnr+N5hrb5fjeXFhaQHcDkdpqehp7X7XuUKXTxSSs4RRkMr
         Hz1A==
X-Forwarded-Encrypted: i=1; AL+hErFOQlHYI8nsuoRhf1+KGXsVpZGZphMpMVe1dMT3iy3pD9+QIfakAb+lU7xXQIa1QTAUSyZHOm1Ldz0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b4tai0771gvD7Z29TXcHfLbCeOk1GPkj96n0ld/VF6cnuSU7J
	747KuS0I8rTGXO30PoFaKPm+WEklVU+Ij9ZxS2NnXtMoxbeT2Mqeb4kNaSUOJEodI8FTNzeLEQ=
	=
X-Received: from ejbmb5.prod.google.com ([2002:a17:906:eb05:b0:c2d:d1f9:b163])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:2c10:b0:c4c:b4fe:c9e8
 with SMTP id a640c23a62f3a-c513ac66fc9mr2070931066b.38.1796054661019; Mon, 30
 Nov 2026 08:04:21 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:18 +0100
In-Reply-To: <20261130160419.2644777-1-dmnk@google.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130160419.2644777-1-dmnk@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160419.2644777-2-dmnk@google.com>
Subject: [PATCH v3 1/2] nfsd: return GDD4_UNAVAIL on nfserr_acces in nfsd4_get_dir_delegation()
From: Dominik Maier <dmnk@google.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
	Tom Talpey <tom@talpey.com>, linux-nfs@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Failing a directory delegation request with access denied aborts the
entire NFSv4 COMPOUND and breaks client stat() on search-only (mode
0711) directories.

The Linux NFS client places GET_DIR_DELEGATION before GETATTR in one
COMPOUND and does not expect NFS4ERR_ACCESS from the delegation step.

Reply NFS4_OK with GDD4_UNAVAIL on nfserr_acces so the delegation is
declined and the trailing GETATTR still runs, while returning other
errors such as non-directory or stale filehandles directly.

Fixes: 8b99f6a8c116 ("nfsd: wire up GET_DIR_DELEGATION handling")
Cc: stable@vger.kernel.org
Suggested-by: Chuck Lever <cel@kernel.org>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
---
 fs/nfsd/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index bb149a3e9aa4..28e61832331d 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -2934,6 +2934,10 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
 	__be32 status;
 
 	status = nfsd_file_acquire_dir(rqstp, &cstate->current_fh, &nf);
+	if (status == nfserr_acces) {
+		gdd->gddrnf_status = GDD4_UNAVAIL;
+		return nfs_ok;
+	}
 	if (status != nfs_ok)
 		return status;
 
-- 
2.56.1.911.g883d8bcb20-goog

