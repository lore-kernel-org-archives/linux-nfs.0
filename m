Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429127;
	b=GoJfw01Ng5//WBptYAo8PQM9PU1StOReBgbVt0Gu1v1S1umMmAOCYM2CWEaB8JGi8Q7F
	 sq3dZkQHEOfgWYxhZxS2g3LaHHtvv4zoLefsng8Qu6GmxZXIwrwYCh6RwkgebBkNoBHZw
	 8Ccfm+wvWWnCxIsKEka/homU5I5wZSsw7RSLxkx1i7XnCtNK43GnFy6GvHWoX8cmmOByu
	 Fro67O5keKvblrri2T1QuZnojjhPfIxdUOCA4gzvF0LoFz8w1Wsi0EG1bpWMLc495x3vO
	 b30cUVsTGXq/jC5jVOG/FXY1DxoDbtg8C31qHCIk0405JluSLPi7S3QQDjdK4LN+7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=PHK8DJ6c/+m1u0Nq7he/ADYy6XSsGcrKZBWQy6ZVhRM=;
	b=FoM3aAUkuHqrg8WDY2NoXeCVJIi9qvF6BpNdbyGIQQvVla2leUhJ+qBlQlVjMFPHkKxf
	 ioILhUTJooa5G2QeciCjtdDpAOVBPUtfRqxDyka9stmpahtWKQ7Qd0crCJVPLF3giy4Ye
	 MmWvR0qTvubRlfHjeGp3qrVfeY4IMW1uGDhnR7vtF+AvYNDJw+IBhMTnsi8QXtF8wpn/Y
	 r+9aA+KIHKh2CwKlvnADwkkkrTW8nudkvDyiLmIyLC98gnYPUHGGHHYRNsQ/uwwfeTbs7
	 0d2YE3zcu+yPr7tVN7LEimd5PB5BqkYUnzxsBamcMB4StPS6AX19DTGB8eHZMOPYpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZPO8wzUk;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD80F606A332
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 13:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD80F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZPO8wzUk
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso15174475e9.3
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 05:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797429125; x=1798033925; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PHK8DJ6c/+m1u0Nq7he/ADYy6XSsGcrKZBWQy6ZVhRM=;
        b=ZPO8wzUkqaXYLiq5l0FFjiAh5zWZ7P+fHVbhcDZCLTt3dw08fUQiBA9waqcPX1hi46
         64yuJw+LjkfthU5zELMbFOzJlaZUT28+XUFoOKLoNVjJZgflTiDGlX0TxdRmgWubPVkj
         Vt9ki37HOkYHa3rFLVAnan9Caf3H/xj2WkvFdh+RZL95M+b3XGM+czDElHAlK65MhDmS
         h+jNTHYjRc/Zd8ibsst+Wupoxr0xhbKhJ5G3Lpw694gqUdaBqgFxTVV3N7Ah5e1G5D8W
         3Uf3JtUBh7mIRsTNFWwd4N8acU2pcdvgOJ+ObFpsO4SiyHr3cssAkWHmISVuGVrDpjD+
         4VVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429125; x=1798033925;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHK8DJ6c/+m1u0Nq7he/ADYy6XSsGcrKZBWQy6ZVhRM=;
        b=NsZRW2qobVs7k8flB5wul6lTdbmcJWTAhdkXjsOxaOjribqyTcGUDDwIre1VIvdhXj
         H1LVEsaVOB7qjcTQ/jsMlozooCGozbIwwGrjVKie/tgEpUDCypaIiICQpBV1jtx119FO
         o3rLjE0yLATF55HKFhJtjdgqVcHAEBb3CvR5M39Eg6lobm6byTAR8gl2WD9/bdUix9zG
         WeQOc3bZUjTg2B/iDUL4c7pRKSTr63sAh8l4pMrZspqcIIMCyXv5sW6gbE+xOqWtCaUZ
         QJP+UbjldWtnApHC8tkfYmQ2f/rHbEsBqTinOCoFYZTXSf0fhXx9zzt438r/iYei5IlT
         Q3Qw==
X-Gm-Message-State: AB4q+uGHmqduZAkjHSWuUOeXEQHGR092n3nlYvaRb9/fRWL9OS+FboQ6
	isjyDYHk03y+Y792jO6fsf3t0GFj3Y4K6dD3HRJT3/MFO6noFS7f3l26AvvytbI43K+q0eK6Mw=
	=
X-Received: from wmcq8.prod.google.com ([2002:a05:600c:c108:b0:4bc:960b:72db])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:699a:b0:4bd:9135:5a95
 with SMTP id 5b1f17b1804b1-4bd92c778cemr54218735e9.2.1797429124872; Wed, 16
 Dec 2026 05:52:04 -0800 (PST)
Date: Wed, 16 Dec 2026 14:52:01 +0100
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216135204.22245-1-dmnk@google.com>
Subject: [PATCH v4 0/2] nfsd: enforce search permission on directory delegations
From: Dominik Maier <dmnk@google.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Clients can currently acquire NFSv4.1 directory delegations on
directories they can read but not search, receiving child filehandles in
CB_NOTIFY despite LOOKUP failing with NFS4ERR_ACCESS.

Patch 1 declines directory delegations with GDD4_UNAVAIL on nfserr_acces
and nfserr_perm via a shared out_unavail label so compound PUTFH +
GET_DIR_DELEGATION + GETATTR requests continue to succeed, while
returning non-directory and stale-filehandle errors directly. Patch 2
enforces search permission, limits the owner permission override to
regular files, and updates the nfsd_file_acquire_dir() kernel-doc.

Changes in v4:
- Handle nfserr_perm alongside nfserr_acces via a shared out_unavail
  label with the RFC 8881 comment in patch 1/2; drop Reviewed-by on 1/2
  due to the nfserr_perm addition (Chuck Lever).
- Document the read-and-search requirement in nfsd_file_acquire_dir()
  kernel-doc in patch 2/2 (Chuck Lever).
- Rebase on current nfsd-testing.
- v3: https://lore.kernel.org/linux-nfs/20261130160419.2644777-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM under KASAN, UBSAN, and lockdep over NFSv4.1 across 0755, 0711,
0744, 0400, fanotify -EPERM, regular files, and stale filehandles.

Dominik Maier (2):
  nfsd: return GDD4_UNAVAIL on permission denial in
    nfsd4_get_dir_delegation()
  nfsd: require NFSD_MAY_EXEC when acquiring directory delegations

 fs/nfsd/filecache.c | 14 +++++++++-----
 fs/nfsd/nfs4proc.c  | 32 ++++++++++++++++++--------------
 2 files changed, 27 insertions(+), 19 deletions(-)


base-commit: 959f772d0364d4890e5b435e904774e0c7b743ed
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

