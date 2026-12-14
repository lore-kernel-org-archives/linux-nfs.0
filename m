Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282102;
	b=3+n8zzJCx6IlpRZScdD8g9buDR4IX22RBzXIYdtgc8hELm4N88PxAERG/m6NgnaKJf+V
	 /OM+Zdd7HKeQVtEX2jy10l32wVZ/Go93hSqgQKtnNm+6WCTmjg+am4lfKZjFGqQHKz0oG
	 Np+TOo2vvgDkQMDsVkpTOpfKaBg3eG6AovqA19gPRQIlFRPUQMli+yZb4CWmafJic6g/5
	 7yVZtSpKz4S5VDkxuvOq2YIK1yFSD+/kxsL79J6R0DAki9Sg9IiP8T7EeSZmLnaoRyYlO
	 BAMq8ylKEtS+RPcrmobYciA6n8kgvgSNEKJbQhvGDoQ4MIssFZktLu1QN38jscTd9Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jKYgOWfLIXV8vfWZm7oZaNbOqIwiIt40NRwoKJ5Laps=;
	b=azRnShAD1rfrhvi9lqS4UVAjFb2KDmbmOUNANwClq5kBPts1Zn7fZxB+GFgex7tVveTP
	 pa+7ntCy+KxMqvd+cyCGLd4phbMai/XqTWrcrI7j93mqS77N5VSR13DLtJ+4AeGdnhaB5
	 u2PZiusKCB4oBMa2YIXFRaunu5rsn652I2fLG9ioMLNwJ0cflZzpkQ6+6EyFBdBybN1Gh
	 gU6MWsxBF09IRwDPoiM4t5BuNGsN/AcjbH8vpszbSTdO9zWgkh1qm02P2S4IdIEwdV/PP
	 exK92lQNDJlP/VvJQktIGDGyix/iEhW9o+VKMW/HuZ3+2HEya4HL1jc8L5qPTavcbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Likigxyb;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4C3606A322
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Likigxyb
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so2575967a91.1
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282101; x=1797886901; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jKYgOWfLIXV8vfWZm7oZaNbOqIwiIt40NRwoKJ5Laps=;
        b=LikigxybolDiaTMlsHI6NsIwVW+6xaav78EbemeAsEqSY6+uCy+RNenV+Pt+id2xoK
         /YCDuWGsiiDr4ul6vMc1Ov8Qb1P1TkmrdPlbJPtPG3SzfTUCN+T1dKV6KgXvmu47cTSa
         ORhtJs1pCKvGdSso/3ljGGk5WjwSup6I5XM3KQtXj+WhkKIUQFAuZVML/iX1WuPyTzJB
         sNOJJ0vw3/cHyEJUk+TA3epP/+sYOBtWeP4BxCPOIO+tqrTbWxLr0FZN1y/SQhs2Fv2M
         2QEKyAGjBOR3dBILQuvNZwWNVGCWqHoxcq6wflBbudIdThr8eeNhP8CCtuj9TEFOWLyI
         GS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282101; x=1797886901;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKYgOWfLIXV8vfWZm7oZaNbOqIwiIt40NRwoKJ5Laps=;
        b=2FOfKerIXiCsWDJI0rybBGrOK5ufupq0mm0I4IEDGXOkh9dMSVsMhkwfgZa/lZ01Y9
         iRzsGnHo3yqwrsLpCVJpZ2ix3V6y7Y1PPeIQPeuipYOwpm9Q+PSybPq6Amo2KIkWPFfp
         oM3fLCfl4xHi0m9eLZAmMHmboqartRJmwNiAsiPhxrgqur4UeDrUY8rCmY1MkH7lgKgr
         f02s0CrczV2OzfvfOUpjMhG4vBfNr5E4B0aJBjD2RkINOL3L4NMdHpk6L39ca1JlHkG8
         YqLz6qAGm3wsbaWk0yoP4LYde5kblpoTaeFRGHKhgJe0FdSlUTnOQQNM9O17NMC/V86b
         HvMg==
X-Forwarded-Encrypted: i=1; AL+hErE4ZPJOE2o1IKX4gtfuAPfPrT5LxBQ9sEeg+mar25tzbLAJkmVlsH0t94bP+XhP0mWfci7X2RnR7f4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6QoIsWoFTvaDEjj3Bz2QBbWTv7Z5iO01aRF0V6hCspGEUpMXH
	zCUIzeE91vT9NPajhNSApNEZ+kTZbmoDU1SRwouLakt+eU+1z2hnt4kFGm5SOQx281/45eo/g8S
	YIU9Lg8B3D1x8JGjTwtp8FmRoz82nZmgEQnNy
X-Gm-Gg: AZFdTZfg9o6G4zVWhC8r0X6VyMgTd8rUMYYV5UqjMx9yLhthF+9Gcayg3ULbNUh8gSI
	WqROSpvMA24dII6KLX4jvWURuUJL++ZXLVblnD/owDJPDhnsm6vX4aQAx12Is3w8WBYDr4qQaM+
	DT1hFD8DOBzQijP4w0mur5cpNU9ZDDPIiqP0A1MgbktA6sfKE/xwcdjJOXpFlEoPpQGQQ8s7nvL
	TiJKIrMRUqWrfnPCmkXatq7y+7zGxL5ZUaOOiFDy6bq4JeOoegxFikiU2G616nxS4ee8de0rc5+
	S5M7LMPZItCRsEOy9ZVaAhDLF8RJtTioH/Kdc2EdM3QSVQklMgAVg8wsRQiSp+K+nvvrYOIEn8G
	GyTH/48xduPcrdko5fcPgmZyj9t6J/u6z3OPo+mE=
X-Received: by 2002:a17:90b:3f90:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b8e9fdcc0fmr7299943a91.18.1797282100684;
        Mon, 14 Dec 2026 13:01:40 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b91484absm3144000a91.0.2026.12.14.13.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:40 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 05CBF340614;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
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
Subject: Re: [PATCH v2 02/23] NFS: refresh the delegation's change
 attribute on reclaim
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-2-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-2-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209128.3021263.6165179013142293985.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=1061;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=ih8W/r2Zx9zWbzluRJhfyjPY3/S6m2z+Rpb2NPv1qpY=;
 b=HgbrqkhnoWIpJwfAJq0jN6dKUeFj2ILcfeA7pv22T42wULajp0enwbcELlRqCUtqECm3h7yqR
 J7EbBCoIZKeCw9kHfUn8i5zt0BPFI/y3B5eO0lynGoIDpxD8zLtDPSx
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:08 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> nfs4_callback_getattr() answers CB_GETATTR with delegation->change_attr,
> plus one if writeback is pending. The server compares that with the
> change attribute it recorded when it granted the delegation, and treats
> a mismatch as a modification by the holder.
> 
> nfs_inode_reclaim_delegation() updates the stateid, type and cred of an
> existing delegation but keeps the change attribute from the original
> grant. After a server restart, the server records the file's current
> change attribute when it grants the reclaim. If the file was written
> before the restart, that differs from the client's value, so every
> CB_GETATTR reply looks like a modification even after writeback has
> drained. knfsd then marks the file modified, or for a delegation with
> delegated timestamps, recalls it on the first GETATTR from another
> client.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
