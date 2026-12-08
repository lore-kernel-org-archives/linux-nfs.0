Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744253;
	b=5LySOB3pQEmfRx9ldmAK5745ctkPI53mFDw0HwXuZ9TeFMF0z7hqqtw7sQymM7G6WmG8
	 K7B6WrRG7xmann52TGo3dkJ8shUTzsI79qQBttkGXmf64Y41k1lJlsva2cRFTWgXPFjiv
	 bFIy3rtEWl9rn1c+5RHN/2dvWFu6U2mEdJ+jUS2e0p1LXCA4T4lpTQesJNS1SRZCrI3Zn
	 nwQsAGkrhQCOydIuGLmI70NgA2uULJtCpTlXMXwlNTIoHHwwTcRnLIGtWsXG1gnAer7hy
	 CWP9CXVjgycbGvcKKMxA7huz+v7EtFpQ+nBb/aDSSVfBPemZC2OpC+AqnYxUO6rMIeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SFnwvNRY4JrGR+lMmpa9MZKuHN0jKiP+HoURsbUZsw4=;
	b=D99GBdRoQxqNbfyxtC43peyg4px14ZA1sHLF0Q+Lr/4ejsRKJQwI4ojYX+JvrAjgB/hn
	 qi5Q5CmUL6+WchhwF31PE1ZXSOJyKTNtit9261z5vXEZYds9BK8mxsXsb0GYhjIuNklaB
	 P3Y7L1BuSdAAaIGqut3xrrqvOiJz9Lrkzbazq+am/23W5+zbrZ8nXQM7TSi4TwVqDknkH
	 xRNIOmlpm9/yNbNCypiDPxixUZqu0/6wlPiocDQW7Kxg1kAJvUNnTmFpXNveLkM5837Lk
	 KYeI61KcEGyfqeH462EE1VojQVcz0lnu3bjusSAxLwfDYdsHMFKbQZ5hLvWIB+JT7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=SprYIYh6;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D3D606A32F
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 15:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D3D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=SprYIYh6
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86428dfb8a9so437a34.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 07:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796744252; x=1797349052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFnwvNRY4JrGR+lMmpa9MZKuHN0jKiP+HoURsbUZsw4=;
        b=SprYIYh6JlbW6dXsyN4czwFXQ1zCkA4fD3Grh8iBJr+wYhePIish1rnK/vYeXMxBN/
         MFBTcdE2h6SvqzUzotsxNE/SdaVF9Uu1WQhb48kSQXIeT88LUcFW8SNT81Sq9Jm5mH+8
         vmrFgkfTdO5Q5NW3ol/NetwIo/C+0xHT4kAID07t0u3ZT9NcrUaZ5lXR06HrXMlNbaQj
         g8/zRnAyCwqaMMVy+itRlbCqLNAKagHp6USpQm6vi8yh22NFzoYqmpEK8IwnwNKDeADO
         7tSm2DyHSfELXJMAYVr05ZgfQcm9iRhe7WWXfSRTHxjiWQvM43vJ+ynX9B4ssrKzgAMW
         UV9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744252; x=1797349052;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFnwvNRY4JrGR+lMmpa9MZKuHN0jKiP+HoURsbUZsw4=;
        b=vAC90dO7FIdAmUhTGAFml4JP3o5ehCrNDk91vKlBM1ReYl8D8rdPbwcDFWiH3xHBGu
         g1myD+VfZ/uVIeeuxxKkIAunsdzwY7BOkdRPhTU7ATpyX69RIg3iAqvw/PbjXW/Q1OVm
         zgK5FeDxT+7HevN6JaXqcxgG9T8dMcFUVGKYZF5ndRzxnuajA2XZ/SUL1NY0YXwHhlX8
         7fdVq7GVctMODpqgJMWHqvrIB03kU0PAMkWZilTI6oExuGbbA5GfkwmiQ0Y93KmM+o2F
         VUzA/WSL8SeHp26Epf01nkGYl6/xHpMVfDxmQ2j6SwY749dxwNqFifMBFvacrDCe5ukI
         RXog==
X-Forwarded-Encrypted: i=1; AL+hErH+5nN6DP4p4irXSmF8HpsAHqwEltux2NEscz53N/B7h2qrDE3SnUlBkDkazoeYfjpyB1llA8+hXWE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bqFk4frlFTN1wEHF8enk2wtXiWFs1uGKPzCuFdRGjDfvEDaKD
	7phNbR5Ixmv7/oK25C42o/seEZiD7Ons2nJg2gVPyfirQGE+I/IV+iipPe+qVSpsSY5NcJ9KE70
	Af/Uk
X-Gm-Gg: AZFdTZdOY5BKa1EPB9HRunl5HuCIKOdc0MKGWF/FjLytejAQ93CvpJB3Jm+GZoGZlUy
	FOWDKiODtpPaI2oZHuikm0OB6g3VifHpAg1jaKVxckiL2Mf6qRwtQscL26GBG4XqxME73oV/oDX
	J3tp208WX9c87im8Ze2idtxELLCdiVPIe//M92704vxLHT+aNvrF9NgyWbzvAYUQO8GBv9EQKY0
	+/TM04DhofcZ0tVCBtCRNq3K2hat3jG1wxh1ERGrHTZwm0aN9qJs+rsyqWoh6LIsCh8XpWzedlK
	R1zwTSWe85xZxq79xrg+3g0n7BKeUNp2ntOmBOJqrVWspCCdfHMeueIy+qYqpCT+zgRZUDGTxgA
	2fj/muLU72KNSVU1uiaLEr5707AuBU1gXcmEZ9xDmaGN+SLv4X3Dqn3Z/PV+nptsYy0o86grOor
	WEYPoL4iVgHetsgmD9eseqWf0FFtbLUhedMEew6Yv15q2ttPtWSNUpc6JyZzsv0dtYU9oEn66gF
	MrYCh7P9EmYHOlbeySWhnHSQw43Rr/rGWlCyDFp8s0379zVnChYxzLfMvfqiZxmTiR48IpFsWUS
	PSGOrrENpkcBwASDOL+cVnq51vU8+Vy6LCpI7Qri72s6Exzf2lnWPysuyoI4vURezqMtXQ==
X-Received: by 2002:a05:6830:440e:b0:862:c685:849a with SMTP id 46e09a7af769-863f88505ecmr13073197a34.0.1796744251579;
        Tue, 08 Dec 2026 07:37:31 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e6241sm14237962a34.4.2026.12.08.07.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:37:31 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Mike Snitzer <snitzer@kernel.org>, NeilBrown <neil@brown.name>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFS: fall back to RPC when LOCALIO can't start an I/O
Date: Tue, 08 Dec 2026 10:37:29 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <242363F1-64AF-4DB7-AE91-41CA06F741D2@hammerspace.com>
In-Reply-To: <20261207-localio-fallback-v1-1-134e5e028ca0@kernel.org>
References: <20261207-localio-fallback-v1-1-134e5e028ca0@kernel.org>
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
Content-Transfer-Encoding: quoted-printable

On 7 Dec 2026, at 11:03, Jeff Layton wrote:

> When nfs_local_iocb_init() fails, nfs_local_doio() returns the error
> without completing the header or putting the nfsd_file. Since commit
> e43e9a3a3d66 ("nfs/localio: refactor iocb initialization"), that
> happens on a GFP_NOIO allocation failure for a WRITE, or when the local=

> file has no read_iter or write_iter.

There aren't any exportable filesystems without read_iter or write_iter
in-tree, but if there were taking that path would previously turn off
LOCALIO for the whole client.

>
> nfs_generic_pg_pgios() records the error in pg_error, but by then
> nfs_generic_pgio() has moved the requests to hdr->pages, so error
> cleanup finds nothing to clean up. The flexfiles callers ignore the
> return value. Either way the header leaks, with its requests still
> locked and its folios under writeback, and anything that waits on that
> writeback hangs. A header with a zero byte count leaks in the same way
> through the early "return 0".
>
> The RPC path is still available, and nfs_initiate_pgio() has already
> set up the RPC task.

^^ hmm.. technically no - but it has created the RPC task setup data!

> Have nfs_local_doio() put the nfsd_file and return
> -EAGAIN when it can't start the I/O, and have nfs_initiate_pgio() send
> the header over the wire in that case. This covers the MDS path and
> flexfiles; the files layout driver never uses LOCALIO.
>
> Fixes: e43e9a3a3d66 ("nfs/localio: refactor iocb initialization")
> Fixes: 70ba381e1a43 ("nfs: add LOCALIO support")
> Signed-off-by: Jeff Layton <jlayton@kernel.org>
> ---

Looks pretty good -- I have a comment down below inline, but as-is:

Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>

=2E..
> diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
> index c76c32a33be5..88944a210bec 100644
> --- a/fs/nfs/pagelist.c
> +++ b/fs/nfs/pagelist.c
> @@ -809,9 +809,14 @@ int nfs_initiate_pgio(struct rpc_clnt *clnt, struc=
t nfs_pgio_header *hdr,
>  		hdr->args.count,
>  		(unsigned long long)hdr->args.offset);
>
> -	if (localio)
> -		return nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
> -				      localio, hdr, call_ops);
> +	if (localio) {
> +		int ret =3D nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
> +					 localio, hdr, call_ops);
> +
> +		/* Not started locally: send it over the wire instead */
> +		if (ret !=3D -EAGAIN)
> +			return ret;

An UNSTABLE WRITE that takes this fallback gets nfsd's real write
verifier, but the COMMIT that follows will usually go through
nfs_local_commit(), since the local file still opens fine, and that
returns the client-side cl_nfssvc_boot verifier from
nfs_set_local_verifier().  nfs_commit_release_pages() sees the
mismatch and redirties the pages, so the data is written twice, on a
machine that just failed a GFP_NOIO allocation.

Could/should we transform the write to NFS_FILE_SYNC for this case?

Ben
