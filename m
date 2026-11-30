Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074351;
	b=Y06jtZhhCMbaG7aqnxjqYAMG7A2wImkPGTOgvQ+9l8FNfshiXgu77Z2UA6+h6VRpoZZ3
	 +Jl/hSItFxuZdrXYOxU171Gzxliu3fQDUhERA4iOgWVb/tpK+NPDzE92DSTf3TMgCjpDE
	 gyKtEf7k0zkOcpKm/PU+OUM6R1ZHsb22B37JZGzUeZc/X2JjUR9tgCEx6zab4drxQ/9OU
	 8igTM6hAV/g6wAzyj1AgowmrU5gA3Sw5skhL/ImlzaRh/wpELtcfwf3anMKI6ORYlQt+n
	 8luKrq66mQI0Rl7QqaT+4p24fJ5p9/F/l4OZnSvO0Oj2fZoofTKjzTwLw8HEXK8zBNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=rBW0pPtZJbzb1ks13kZj2BKPUOxdqIyuMNQPIrhxgx8=;
	b=iM0ef6RTa53VJjGXI5ejqkgVjADI9h99hkgxaCrY3JkMfczXutWzxVXUX/pANTMqCVkc
	 Ogq2XJvhlFPUWsX8+SpHK4eOyJMbMwjcHA+2ieDYcc9aKDvxsXQ4DHVevYRVeXeKK4ILn
	 rxR7wWWqf2rngWBk5vZBshdQzHKFOqku9lp9BCmfn+wMtG+nUqjKMECKPSK2V7zoT43Cl
	 2OeARPo6WZtRPntWy0V/UsCAsjkLCxTSvjj/OROO8ccFHgo5LHdiSqybMVZO1atAYrLYU
	 UJTeAkhfCvrboLkisnVdB4xsduNrG0iZ2Jt+/KcDDx4gvRVYvY2sXHo03HUuiMOsUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=OygrCDUZ;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC4E606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 21:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=OygrCDUZ
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so7204536b6e.0
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 13:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796074350; x=1796679150; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rBW0pPtZJbzb1ks13kZj2BKPUOxdqIyuMNQPIrhxgx8=;
        b=OygrCDUZDjUJK2blC4JFRxALneo8nHOsiepw3dOd5rngUzLsQYtrJg8R8VaiLx6Pln
         biOu/8Hc0gq+LuG4r9Fr86yLD2Uf/oTNxJClcQjlWcewjeflgAq4rXfa4mn+nZ8FahN9
         JOFwrEtIfgyZwdmnm9G9JC8CZP8Gth710RlWZf95wEPzKBe30pMhuGlhjNcWWgKejDCi
         54QbMxeSXzUpRBc3ieytyhRJsQxofG5t4YE7byP/EpVnAZ9Z6dZG68VZArIgYsI7/rN1
         o/jmISTGAUNbvk8FtUCfUhVmcSCJZVp8l5WRZ3AryqewgGbL5Xd94Nli4slGRpqgQzpJ
         Kvzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074350; x=1796679150;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rBW0pPtZJbzb1ks13kZj2BKPUOxdqIyuMNQPIrhxgx8=;
        b=M21lV1K6TdPrJdASeBrsWnNENQiTUNFJ2Iqqc+dD2pLykCZ1OW+6u00FzgE6bV6mPd
         kgwEFwhYRGCbZqN/aJAo/CMVdqIktL6JEfTs2QOPzpHmjX0NNTK5H1JB8zshAij8t1w9
         2+TpWlgykHEarSMnb1wI4mrAiroqR0egsW6IgmP/fQk7niEyR62Bex6MrOcBt47BH/ae
         +EdpvWh3aOLN9TyzQp31ro7mueFxbsnDbSA+UZauUFgBgHyd2W9rCf713ll3sazZjo3n
         WQBE4YTbH423zraTmMiWYcAYejsRjIH4HVPzoqelCDc+dY92daI+uPpcRWEdsbXDEqBO
         Jq7Q==
X-Forwarded-Encrypted: i=1; AL+hErGkyLAwmDKVPjRcNpNE27/ceT8mFtad2QVwH3ySZv1zTJluzpn1qp0AagChuXi2UG8IiNLuX9YWfmM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fBOJ98xcJdGJPS69PB2Z6NsnNY2T1j5d50qaGFgC2wbD/laI4
	/XNnsZExhOO10c5yJA0DP5UxXTdxWciioCWuO/errC9EytleuyaFV9aGeImqOZ6MQi0=
X-Gm-Gg: AZFdTZe+1zGUZ2E7ox+PbOMRXguq/dKDpWZ2lTprnSbLuRc8MNDPcjgzNHfUzBByYap
	xq8+G61MKyDpyTvmgb5WMJ1oWGXJe3SFoHFcpOdJQaSfDTzq81B9kXkHPWFngib9kE6Gs3Ti/uP
	EiUYpdQP+AkeMEfjKTW67yNzR/giZRsNeHnsWVgweLgCvY0CpJBdgOXZ1fpTBhAEvDffx0pgKSv
	fdOKcWHgDLmmCX6GFqTwRPco8P7d1d2B1QtXkeNKJryirpGCxWidISjqib9B4gZxczdjzU8hxZD
	uHbmKASY+cKiZIglaQpnLpuYZAXjCUQIP01B5qNY8aluiEu7y4VKt0gdVwIfyT7W+hvslSHxnpL
	jUj56Qmpwm10ZkUoXNIr7SZg8C5F0oz6GITcPh55SuNOIWaudAvXy7WrwtDQa5hkvqzhp6oJzlI
	hd0NzstDR2fYyIb/Jb61LD8xX3ZJqvzkrtlmNZYoLkXNPIPXCwxKQbVgDtFY3tR5y+BT18SM595
	1u2oYtWiZ/RSoYe4cKb+1N7lF1pQ4sHX4RU8eTHt4sHMFDQGEY7B+hijU/R6jz1dhNq+QaWUmNZ
	ouhSsegftyG4O26LdcwWms4NFp2mim/zAzUC0v3NQhgUTw25
X-Received: by 2002:a05:6808:2216:b0:57e:dbc0:270b with SMTP id 5614622812f47-57edbc02769mr907466b6e.59.1796074350321;
        Mon, 30 Nov 2026 13:32:30 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31928e6dsm24788935b6e.2.2026.11.30.13.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:32:29 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Trond Myklebust <trondmy@gmail.com>, Trond Myklebust <trondmy@kernel.org>
Cc: ben.coddington@hammerspace.com, anna@kernel.org, snitzer@kernel.org,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH v3 5/6] pNFS: answer a file recall with NFS4ERR_DELAY
 while I/O drains
Date: Mon, 30 Nov 2026 16:32:25 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <51BECE43-C268-4BA8-BF5E-38CDB4C7C491@hammerspace.com>
In-Reply-To: <e25aec7d635a3e9f3a59ca0d97ba9aff6ee5cacc.camel@gmail.com>
References: <9a4784a439d540b7ffdba1c201fce5f87e351b1e.1793627813.git.bcodding@hammerspace.com>
 <e25aec7d635a3e9f3a59ca0d97ba9aff6ee5cacc.camel@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 29 Nov 2026, at 17:08, Trond Myklebust wrote:
> The cancellation is skipped whenever NFS_LAYOUT_BULK_RECALL is already
> set.
> That includes a flag left by an earlier bulk recall or CB_RECALL_ANY on
> the same invalid layout, not only by an earlier file recall.

Yes.  The bulk recall cancels I/O on every segment it finds in use, but a
descriptor still holding pg_lseg can send more after that, and the file
recall then leaves it alone.  I'll cancel on every recall with
clora_changed set.

> For a recall that covers only part of the file, or only one iomode, the
> resend is answered NFS4ERR_NOMATCHING_LAYOUT once the matching segments
> are freed. The flag stays set until the other segments are freed as
> well, and LAYOUTGET for the whole file is blocked until then. This is
> after the server has seen the recall complete, so "a LAYOUTGET the
> server won't grant while the recall is outstanding" no longer applies
> during that time.

Yes, that's wrong for a partial recall.  I'll rework this so a file
recall doesn't block LAYOUTGET past the point the server sees it
complete.

> Can this flag stay set for good on a file whose layouts carry
> FF_FLAGS_NO_IO_THRU_MDS?

Yes.  I reproduced the O_DIRECT case on v7.4-rc3 without this series,
with an FSID recall of a valid layout.  The buffer was one page held
with userfaultfd, then an mmap of the same file with its pages evicted,
so the write stopped after its first wsize chunk with desc.pg_lseg held.
The recall was answered NFS4ERR_DELAY, then NFS4ERR_NOMATCHING_LAYOUT on
the resend a second later.  The writer stayed in:

  ff_layout_pg_retry_wait
  ff_layout_pg_init_read
  nfs_readahead
  filemap_fault
  pin_user_pages_fast
  nfs_direct_extract_pages
  nfs_direct_write_schedule_iovec

asking for a read layout once a second, until I killed it.  I haven't
reproduced the writeback case.

> Does the read-side wait, or a writeback descriptor holding pg_lseg
> across folio_lock(), need to be dealt with before file recalls start
> setting this flag?

Yes, and 4/6 already widens it to invalid layouts, so it needs fixing
for that too.  The two cases need different fixes: the O_DIRECT writer
waits on its own pg_lseg, so it has to put it before faulting in the
next chunk.  For writeback, the reader could wait for the layout with
the folio unlocked.  I'll send those ahead of a new version of this
patch.

Ben
