Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565718;
	b=psiQ9xIoTgYkRpIVu4Pl24y1RnENo4QWvDFrmtDX9SF21+AVYpyfCUT+Fn1V1HkuRtxf
	 VXm7YWsLcv42xfeD/6QZ8sNzq/IoSZYyprwjRYgMCsLx1gHHHuvbnQK93aFQ0b+oTsLHq
	 gcbj4SPbOkOgzZOKfLwTTRqotciQJxQcML8dTZbDzGweuJS0436IWYdG9MLoewc29HacE
	 k5GD00gn150GQm+TOUeyQzc5zbZFwVRiqSkmHXapwN52TKVIg+vDnpsaK4tNdPxj1tMsL
	 2HcqrwNR7iG52t0X+q0W+sACzLZrhCeSMHI+bIhttUDQZleWs0ROLlycivUJvzz3dKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wxtZGzwSxEzkvdcGN1KRn/NA2LLWwpU4JNLpNeXyvMA=;
	b=oRI7GNPWZSqKoixmXc/gPoQoB6dwq9hLdbiULGZJ1TcFtJ9ebv7hIW3TeLBMl4+fvw70
	 Q2fZyMcDx2VQme1+iZGTUUHJ/kQUKfmBGo7hGIb24jezjzySwjr/k55xmN6djAWFDzb6A
	 V2wH7oBmzgSG3hi8ruOOUziXtjcdi4GnF+h8E91wP1pCzogcD/CE+p68Lme8x7SNCEWyI
	 7FLSqIOUF9EnT7LP16vF8zS8V6tzOid6gw8RYXh/egl8gzmI/OdPY+lxDClVsZeo8BN5i
	 F8MFf9tP8qGvqEQ2/WEebhhslp3tX+QeL4ha59DHI6uAFLMWZoaV2wMl/de3UfpwB8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=TrQ45ErR;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26B3606A31F
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 17:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=TrQ45ErR
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so828365a91.0
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 09:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1798565717; x=1799170517; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wxtZGzwSxEzkvdcGN1KRn/NA2LLWwpU4JNLpNeXyvMA=;
        b=TrQ45ErRAlcQ738PxQ1qq+eu7RAThHSGg5mIVexsVCt+FAk6/dNfM5yW5VjMIXs497
         BFPS9g30ueEsWMeMxgce6qkhhlkiqB7HNL6YoTk80Tbghck3Ik819E9iKdG4vyTLfMEb
         bpTbmwOpqJFlUgC0Ttw/BBbTIsXtkKC+UJOD4kzAvcuz8qJFnucu3ejl7mewrz3IY0uw
         5+//HpsHV7/h1F/jaAe81zmqYU0BnMFPslqVMa9gue2XwcuwrG4VMO2/WdfjKKyZiPM9
         5Ujr+2stXkGjRyeNem5z0HM6zjxjq1c/dGkfpGR/8ODInJKRsbRJLaOgtRXPHLsYW7zb
         hCnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565717; x=1799170517;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxtZGzwSxEzkvdcGN1KRn/NA2LLWwpU4JNLpNeXyvMA=;
        b=fjBbWwC1AFuvh8fQMQjjJOx2aR+FUcTTgP5vfWJ6PAdsIEyQK6r0b4gNSHsx/qQ6nZ
         j6XE2qpH37Jjab2rEU3x6LVm89bDjd/9aMMtfmrtDK9rTC2j6rbqrl9cvHfboiMO2tRC
         jf2r7tLC9BWN4hntaJiXrMSc9M1Zf3wVTd7geiATKQVzjkBmPkPvP+r4N158xGazjQh0
         DcHjbbO6IubkzByro5AGG0OSkLkzx+nknt0woUQqXesn/+WvWBpqc58URNCX9hH/FcUA
         sWhjytFj2m7Xyd7U0BQRwHRO9SVwIRBDCU+7Zh7Ts3cdJrCuruWcAhrzgD9ANdDvva1N
         kwPw==
X-Forwarded-Encrypted: i=1; AL+hErEDspZCUALQhTp0+c592AxfCj00Nnv6WLTppi1xwgKPc9FDLsrGupyLDxqim+JZrIjzeh/4kir9RLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uENNn46SJbtDi0+/ji6Ppn1ExMKG1xwriwyrFkhMpD/MkhF09uE
	pW4f/VaHbfWWb/e9uagXR8nSGIhtqbeDKGdiHLenzEKoh8QNgkczERIvz5xDboqNUBgLh/ltPEn
	K5snWIAQqbWbxlqOOGaA1zmCnYV7HV2DLncHo
X-Gm-Gg: AZFdTZegjSeHl53z/CsF+0I4gREtwJ9FjIshR8NqAYAe2MX+cdkttGLRejeAsY6MoPK
	Wby3stBWZAOX6lXvo/igQsNDJA9qjxyVT3DygdCNHQfpPyeD1FSmTz5iGWFwukWw6FvEYXOnvjS
	7g8jhO4hZt+GywAEYgBmhhnbv0aIDzU7r/mjZ0Ue9/aDG1dNoFVrHnGIoxYIDdi3GbtPxJKwwn3
	PIl4hJ7RlYNh3CIwQDOt3RVZsgvdmFFbd6iqEjnOSKqKQGsZac2njHWJk1STB6e8noIw7apdqN8
	T1xVVkCwXaVrTng9/4oOi0CHWggcB0JbM1ehFP+c8FXwpZ0wC/b4pFcwccbZRHCnn1TlLhBatmI
	7X6iNsdLKblPkx0r5UIL8VeNaL7/d0sNe0u/37C/p66m8PTkzqg==
X-Received: by 2002:a17:90a:10c2:b0:3bb:f56f:e19 with SMTP id 98e67ed59e1d1-3bbf56f143amr8410741a91.22.1798565716654;
        Tue, 29 Dec 2026 09:35:16 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c6c8b43fsm10779446a91.0.2026.12.29.09.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:35:16 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 58A1C34028F;
	Tue, 29 Dec 2026 09:35:14 -0800 (PST)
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
Subject: Re: [PATCH 1/3] NFS: Restore O_DIRECT error reporting for a failed
 pNFS resend
From: Tim Menninger <tmenninger@everpuredata.com>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, linux-nfs@vger.kernel.org, 
 Eric Badger <ebadger@everpuredata.com>, 
 Jon Curley <jcurley@everpuredata.com>
In-Reply-To: <9ab9f8691b52e397a831dc360832da02dd0a6fb7.1798080623.git.snitzer@kernel.org>
References: <cover.1796732784.git.bcodding@hammerspace.com>
 <cover.1798080623.git.snitzer@kernel.org>
 <9ab9f8691b52e397a831dc360832da02dd0a6fb7.1798080623.git.snitzer@kernel.org>
Date: Tue, 29 Dec 2026 17:35:04 +0000
Message-Id: <179856570489.3087028.17009878692186117564.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565714; l=3546;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=XDqFKN7i6IODyWnE1U1TjdkQjPrHTcLeQjZiwE8Ke8Y=;
 b=YhNRXDTgsDKkZa7I9zlswkhB0YTjxMIW9MSg/GtPWGVF7bo9nmjAUFeABBvBULPEl0vIbIrRE
 HeZqHt//SjSDhS3mp6/6QULhi7I51YSm8K6RjFJvzeW5+0iMCcIz3Mw
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> Commit eb2c50da9e25 ("NFS: Ensure O_DIRECT reports an error if the
> bytes read/written is 0") fixed O_DIRECT losing the error when a resend
> of pNFS I/O fails.  nfs_pageio_resend() records the error in the old
> nfs_pgio_header, and nfs_direct_read_completion() and
> nfs_direct_write_completion() copied it into the nfs_direct_req before
> returning early for an NFS_IOHDR_REDO header.
> 
> Commit 031d73ed768a ("NFS: Fix O_DIRECT accounting of number of bytes
> read/written") moved that copy into nfs_direct_count_bytes(), which
> both completions call only after the NFS_IOHDR_REDO check.  Since then
> the error nfs_pageio_resend() records is dropped again.
> 
> It is seen with flexfiles.  A READ to the DS fails, or is aborted
> before it is sent.  pnfs_read_resend_pnfs() sets NFS_IOHDR_REDO and
> resends, and the new LAYOUTGET fails with NFS4ERR_IO.  The O_DIRECT read
> returns 0, which the application takes as EOF, while a buffered read of
> the same file fails with EIO.  Writes resent through the MDS by
> pnfs_write_done_resend_to_mds() lose the error the same way.  The failed
> header is not always the last one of the request.  Then later headers
> still advance dreq->count past the range that was never read or
> written, and the short result is reported as complete.
> 
> nfs_direct_read_completion() and nfs_direct_write_completion() already
> call nfs_direct_count_bytes() for a header whose READ or WRITE RPC
> returned an error.  nfs_direct_count_bytes() records the error in the
> nfs_direct_req and ends the request at the start of the failed header.
> Now also have them call nfs_direct_count_bytes() for an NFS_IOHDR_REDO
> header when NFS_IOHDR_ERROR is set.  Only nfs_pageio_resend() sets
> NFS_IOHDR_ERROR on such a header and has already moved the pages off
> the header.
> 
> Fixes: 031d73ed768a ("NFS: Fix O_DIRECT accounting of number of bytes read/written")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
> ---
>  fs/nfs/direct.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
> index a3c6e8f4ea06..16eb95196658 100644
> --- a/fs/nfs/direct.c
> +++ b/fs/nfs/direct.c
> @@ -304,6 +304,8 @@ static void nfs_direct_read_completion(struct nfs_pgio_header *hdr)
>  
>  	spin_lock(&dreq->lock);
>  	if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
> +		if (test_bit(NFS_IOHDR_ERROR, &hdr->flags))
> +			nfs_direct_count_bytes(dreq, hdr);
>  		spin_unlock(&dreq->lock);
>  		goto out_put;
>  	}
> @@ -776,6 +778,8 @@ static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
>  
>  	spin_lock(&dreq->lock);
>  	if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
> +		if (test_bit(NFS_IOHDR_ERROR, &hdr->flags))
> +			nfs_direct_count_bytes(dreq, hdr);
>  		spin_unlock(&dreq->lock);
>  		goto out_put;
>  	}

I hit the same bug on 6.8 and wrote an equivalent fix.  Mine clamped
dreq->count and dreq->max_count at the failed header and set
dreq->error by hand.  Calling nfs_direct_count_bytes() does the same:
nfs_set_pgio_error() has already set good_bytes to 0 on that header, so
it clamps at the header's start and records hdr->error.  It is simpler
than mine, and it also covers the write completion, which mine didn't.

We have carried an equivalent read-side fix in our 6.8 client for about
six months and have not seen the lost error again.

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
