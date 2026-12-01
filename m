Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142809;
	b=LOec/YB1GufYzhb3lghLyeqrQn5hkvq7Ywj2El/Q0d5RwB7KJn6sJq4jKR0h/Y70CF2G
	 bic6XqqILiBwOR9tQRkjdMh5lB9LPNKaRSkUfA8cIH6oiY1SRtf0okjgGIt/KWUK3LDAl
	 V3ec7XPpu6lDQ7shfcvjTlLLw7I1+gOa1k5ryFr2u/DN2z/WCOAAZtS5pJaufkDZA/e9/
	 IushoSW+UWE5OCh42IXvqSMcoACDwsGxmTU7zjl0wQ68zKVt4GLVTK3fYZs9THGbmBvE8
	 fy9uY5C4MjfIEkJJrdUqwwOe657NndXyCNs5nZPgfP9acjgQvnufAXSBbxGs1k+LxbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gm9pqs7LLCCV9hUTKNG4Edv3JUL/7A2rFVLqHizcC6o=;
	b=X1+TY4toVr3qQS81bCfFmYYEylnTw7GtrjJDOVBD5yz3AwwpYCADVHQ2YPZ0ffSvQNTg
	 EafSST9Ihzh8y60JGGz7gXpfB+zAHVXJUrp64zEQ0vpUdGPS4KXofaEzvb3QFdccjoB/I
	 OLtMuyLxK/pCom9Y14UC9majLLkelKq29soo3ISsznfVbK4BgtLiikuPtwIMW/OAaPdcP
	 XR3ROetAFsHhU98yzZ+3GwclwUTSIc7fjXaS1/Sa8D9iERw82p6cDKANolGkUZs7jGMMN
	 nVr17ZxDuexyUR3r5NAqlVRH5R0czoIyrp+HtF7CQirgob/fFC4YV16WyjPxsr7xOxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q6/lkjaJ";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA05A606A320
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 16:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA05A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6/lkjaJ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so8264495a91.2
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 08:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142808; x=1796747608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gm9pqs7LLCCV9hUTKNG4Edv3JUL/7A2rFVLqHizcC6o=;
        b=Q6/lkjaJ1XLzQ5hVGyhLg6nCJ3o10FsG0v0rfsTsJzxir/Gx5v64KNHHwGWnnl8pvE
         d2LwIjcTy/Ia/mPO9AFchbkXZE9jLReFMGWe3lC9tKjsb6YvfNgmJfBP/amPWsokPGBn
         omQ2RhUevjoTU7niyedBlmr8N8zA1KVSeX+XDJb7Z93SCY3ZXSflbfY2Pr94sUzGRE02
         kfSX1tWv1K02sKdC4LpGXjOQTPv1qoL+4GiCmcV8hnpqFqZeHkvM4UGeyE81lOMAfAno
         aIDGF+smX90vElur7RdXF2OSX7teplW+SscFERrw0mKePeKtZubctmBuzFGuJ0K6Oh25
         m5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142808; x=1796747608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gm9pqs7LLCCV9hUTKNG4Edv3JUL/7A2rFVLqHizcC6o=;
        b=GXLYyAt/BO27EGy6BblJBG4v3bIis9aHdJ2IHKLOU4z/zvV7Z0OcMQJ7JmSPhFzJ+Z
         CQlWZqwDGVMUPGy2P4UP6V4YRexGSlofon88e1OFdvBrZ6/Sot31wj5Kk9cfY0KIHs73
         +gZNPSRNokMmQ4QFsE5G3cwce6mV5p1cRsJ8Yjrstv4iwW5IzY4bMB6m2lnevPrXxiF+
         mH/RXBobKELjzWcuVALHYavw2B4XuhYjg960xg+RqkXF3byVfDNRJK3gI05qbum0byyZ
         refE7itYz4tnuhgOSmnM1+ItRlF8PdM62W1rn2dF8NtdYU6Yn7CZBVBdDvihCpwHh5Zs
         pl5g==
X-Gm-Message-State: APuU4Z8Uk/waqB+539/cF5vn4OwA7aCdCoch8jZZAa/LhOLyapLPuH3I
	KPFENVblK4zibYSZlAsbjsWOiov7jFpKVXcaTpQqlrg8XI7XJl81E1Xq
X-Gm-Gg: AZFdTZdGxE37mMrzXJbmwq94GaZwLH2m/eW17aCTNOdvsIjwJrUo8IxpL4QWLlVLlzB
	BDxk1mlHu5E+wMtVdSJn/hRkMLKjDm9vdHBL8lbd1zVlATWK/LgjXmK8+sA8GF8qcbazuw3N2bg
	gEtR1qrIPsLQIgBHgswZobkOYzIacD1FSqWymsrRErd7STPI8S1r1DSIXeLb+5Qr3iRgrsWk9fn
	erQOsYpBoxq3pfx+kxjqN5pbFg3iCkvwuqF8T/vdYqK+4frblVkFdAgMtFNyua76THz48xJgQnZ
	4GBYrIcDGSrGcPydPmOCfG1VGJ/6VKOWX6u2xpOZkeZE2p5VwNSaM3X9fi16aYySKQhODzbbAZ3
	zt/QH6rboAARQmeq59+1qKV9jz9DjYi4HahgBIrZw3F+m8ZkKva/Mveg3YStXIAka1n3PhK0v+p
	EN7kWWHAW1L4HWpHqRnqVx6ivlHq0rtjeIDlELXeHr6FhT69d4WfbqA/u3BWv+HA0hNLwrfngA4
	Cql2/9Qb1uPyjWn/K1eqkQvJxujJ8ugDS1y+4nRkqpj2EG5dAjGn4JL3oo0UTk6UztHQ30Fm+eE
	QAP510BfFz1C5cc2qc4W/EfaUIn2B1GCXW+EinYS01Lddg9XNw==
X-Received: by 2002:a17:90b:2c84:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b41c7b6864mr34805206a91.1.1796142807803;
        Tue, 01 Dec 2026 08:33:27 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm61123762a91.4.2026.12.01.08.33.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:33:27 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH v3 1/2] nfsd: reject LAYOUTGET on non-regular files
Date: Wed,  2 Dec 2026 01:33:14 +0900
Message-ID: <20261201163315.15426-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201075502.22214-1-dwdnlzj@gmail.com>
References: <20261201075502.22214-1-dwdnlzj@gmail.com>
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

LAYOUTGET expects the current filehandle to identify a regular file, but
nfsd4_layoutget() passes a zero type to fh_verify(). A client can obtain
a directory delegation via GET_DIR_DELEGATION and use its stateid with
the matching directory filehandle. This passes the filehandle match in
nfsd4_preprocess_layout_stateid(), allowing an RW block layout for the
directory.

With a nonzero minimum length, the block layout provider asks the
filesystem to allocate the requested range. On XFS this can create
noncontiguous directory data blocks. A later CREATE can then index beyond
the leaf directory bests table and cause a two-byte heap out-of-bounds
write.

Check the dentry type after fh_verify() so its security and access checks
retain their existing order. Return NFS4ERR_WRONG_TYPE for non-regular
files before any layout provider or filesystem callback is invoked.

Validation used an arm64 kernel with 64 KiB pages, Generic KASAN, and
lockdep. The full kernel built with GCC 13.3 and CONFIG_WERROR=y; the
changed object also built with W=1.
The unpatched three-block directory layout trigger reproduced the
out-of-bounds write twice. With this change, directory and symlink
LAYOUTGET requests returned NFS4ERR_WRONG_TYPE, while a regular-file
LAYOUTGET succeeded. The CREATE following the directory request and
NFSv4.1 mount, write/readback, and unmount tests completed without a
KASAN, Oops, or panic report.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 8b99f6a8c116 ("nfsd: wire up GET_DIR_DELEGATION handling")
Link: https://lore.kernel.org/r/dded948f-dfdb-4919-aae1-bf84147bcd72@slotpi15m67/
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
Changes since v2:
- Add the Tobabz team research and validation credit to the commit message.
- No code changes.

Changes since v1:
- Explain the GET_DIR_DELEGATION prerequisite.
- Correct the Fixes tag.
- Add a separate LAYOUTCOMMIT fix as patch 2/2.

v2: https://lore.kernel.org/r/20261201075502.22214-1-dwdnlzj@gmail.com/
v1: https://lore.kernel.org/r/20261130070511.65684-1-dwdnlzj@gmail.com/

 fs/nfsd/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index bb149a3e9a..92a92b3e6d 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -3082,6 +3082,10 @@ nfsd4_layoutget(struct svc_rqst *rqstp,
 	nfserr = fh_verify(rqstp, current_fh, 0, accmode);
 	if (nfserr)
 		goto out;
+	if (!d_is_reg(current_fh->fh_dentry)) {
+		nfserr = nfserr_wrong_type;
+		goto out;
+	}
 
 	nfserr = nfserr_layoutunavailable;
 	ops = nfsd4_layout_verify(current_fh->fh_export, lgp->lg_layout_type);

base-commit: 3c6328ce32970f15f882ff3c6ab1b1648723b000
-- 
2.50.1 (Apple Git-155)

