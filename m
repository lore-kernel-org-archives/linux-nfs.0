Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054662;
	b=3vsgkTB+Qk7diX7+C7rOi97DQL1DmLpviYNsQBSoWgXi2PnLqO+lxpavC0fxVKMJ7PlQ
	 RApbkXjt6aDD/1DUFTPbK46M9jaFt5vY3hPoF5/oYvA8OFd0X+tsgsJA69x6K+nDlVwDE
	 F+eJESbgGJfce5kJVunkCtU27Ge/RmkpweTIbNfvBH2r99oalm75sU9luTlREfCJZSjZk
	 slakpI4GSGEDicoaPhSwmRkcjEXecor+g34gcuLq2zRaa7G4tBcLCbxoogp+DR838/89P
	 ppzjOJasLCSCfEIfgreFvcQHQS72Zg5s38hNSF6kl+zgr5CtcXi1K8Nj0gCsFJ8uhYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FpqIbA+JIUxl77iFL7xy2IzIr++WGLRVdtFenjvqkB8=;
	b=SbBnzw39buGY8xLqFSj4+GyqxoB8MzEX7mET77rJBIX3HoAqBkME3e06NuTNxsVXPM5z
	 Wv6TvelpxdBMCWXbEzbZ1H0TfXXaXiuDRv20ofK2S6taqFgwbdvYf0fkpu+LRsqIJVfQ0
	 TFL7/9WqI2kHoEVBaRwgqW0m4uNsS5ZJ23haN66mz4hSq3EarPyS9AOgcqKO2x80D3Ucc
	 ZxzOIOGAjSL5SEHiAoYIVqoqWluvL1eNyOPI2LdhMpcmejOs7apoJdXa2tGVugirRN8WO
	 1gjO9T0R4CLZaIttXj4oRBZxlobHF7W/HOxbjsmGlQ9fSDKgRxrE/KGmEIdlew06XmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nftrPPL9;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B19606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B19606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nftrPPL9
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba01393800so29460285e9.1
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 08:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054660; x=1796659460; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpqIbA+JIUxl77iFL7xy2IzIr++WGLRVdtFenjvqkB8=;
        b=nftrPPL9dK3MPstmu5BLnIjlKsMkzLzBFf+DIb/aXCeoAH1IGJItdYgrVYR7Jlc21/
         XVL5Mra5n8LtX5UZ5yxw3P5Ob+UQj1sNlHtxhK3YoqnETpwl3TsyRzOKu5Uqg5kZhgvG
         lGb2pFsI7hhf3O2uQ916AuVGMSiXXKUZ0jYHhVVecr030zQGeSWhBhkR/jz6UFehH2uA
         POv4E9yoyMBFI0F/XDag3jSnp29uuPB4j2etyE3T4s6mWpIrpc7fLoDZFEbZrTi8lMKU
         xiKC+g4cp0osEQHcKYbjpNFRZxB192A6ZAiQl+khxbrI1k7ODuc2OZHNBficCfv0BBHr
         EfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054660; x=1796659460;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpqIbA+JIUxl77iFL7xy2IzIr++WGLRVdtFenjvqkB8=;
        b=RLlLgdIcdsj4dm+JWx5ZZ8pmVspr322W7iRhokGo7rmMBNuVSrcMXQHek0AlIIdBSv
         Ea5Cbvh4GBWcW3pWOotLfgvAKHHpa1SMiFlaXPNqQiUcZDKfFa3hgkgwoFvtto0O6Rgt
         /o41GJ0ryrlDfIaIjOOHVZSyOO9bpZVjMjlhRnNESKCKquONy0hFE+Q7U4cBO6GUnRak
         rIYZkS2VPnZ4vXxicq1MQ880DnChvGz7vmHLFoTVh9qlg15aZIVBsKS3RaNOAUCoLVQD
         0rl7Cs2hPnzOqi/8aHkHR9ybrOG+2HDbBhEqhKymabqxWj7Of3C+ehVvfFs4PhRZmNhM
         7XJA==
X-Forwarded-Encrypted: i=1; AL+hErHaGW/GJ06Ng9vu9APpeYwGDBvD2thE/Putwh2Q1Yx2JvJpzgknjDGgq1b2pliKFojO1E+81IY6PfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rT22LcjIudMeeyQbeHfLrVbO8TPman9odzuVFh+2sCCQP0zYo
	n9IFMQMdgYh3gZ9uBccsjxPOmFEFM6/LjiOaeSR90Fxm6ighxbRuZwN6UUbZ9g443nmWvtS44w=
	=
X-Received: from wmmr3.prod.google.com ([2002:a05:600c:4243:b0:4a3:5d77:a650])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:3547:b0:4a2:a6e:80f5
 with SMTP id 5b1f17b1804b1-4bb888098bfmr692719135e9.11.1796054659941; Mon, 30
 Nov 2026 08:04:19 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:17 +0100
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160419.2644777-1-dmnk@google.com>
Subject: [PATCH v3 0/2] nfsd: enforce search permission on directory delegations
From: Dominik Maier <dmnk@google.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
	Tom Talpey <tom@talpey.com>, linux-nfs@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Clients can currently acquire NFSv4.1 directory delegations on
directories they can read but not search, receiving child filehandles in
CB_NOTIFY despite LOOKUP failing with NFS4ERR_ACCESS.

Patch 1 declines directory delegations with GDD4_UNAVAIL on access
denial so compound PUTFH + GET_DIR_DELEGATION + GETATTR requests on mode
0711 directories continue to succeed, while surfacing non-directory and
stale-filehandle errors directly. Patch 2 enforces search permission and
limits the owner permission override to regular files.

Changes in v3:
- Only map nfserr_acces to GDD4_UNAVAIL in patch 1/2 (Chuck Lever).
- Add Jeff Layton's Reviewed-by on patch 1/2.
- v2: https://lore.kernel.org/linux-nfs/20261124180606.73719-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM over NFSv4.1 across 0711, 0744, 0400, regular files, and stale
filehandles.

Dominik Maier (2):
  nfsd: return GDD4_UNAVAIL on nfserr_acces in
    nfsd4_get_dir_delegation()
  nfsd: require NFSD_MAY_EXEC when acquiring directory delegations

 fs/nfsd/filecache.c | 10 ++++++----
 fs/nfsd/nfs4proc.c  |  4 ++++
 2 files changed, 10 insertions(+), 4 deletions(-)


base-commit: 6104bc60edc0d9c6bbc509ec9df4b8c26b1d31a3
-- 
2.56.1.911.g883d8bcb20-goog

