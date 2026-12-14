Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230526;
	b=QeRmLMSdYw9ywDU38p3d+EZDeOWSKUfjoRNChxQODIzVGAvtnGramMH1NKELbb53KU/Z
	 uGVtVg71d7ZTrdAl3an4t6zoKcTCsEk6F0Wz5ExWMKjpFKPV+yHxMsUEPh2UO3f5c8Cqx
	 9J05t8aGBRyHzQ8LnekzHczfltkOj1NoklTvdhbbfLVIG/2zKKQtvs+GCOYBkoJ0SENuX
	 LtakqDHWLaoWmEyBYjEQdQaG315y102EqEVoTtb16ITjj1qgFHBhXsEsjLJmUDRiQVj/E
	 2pLYZOEBFUhTHzt7brDPJR3Uugfd5sv3EZGRdjgAfx0SIyOIF90xPOUe86mYWCvXFLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230526;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=J843lExEzC66o/w7dmIWUSKxLfzl/HSpYYesRF13gn0=;
	b=XlN9btNAWa2oFimom5oKuB4K6nY2HSpaYZTdhpT0PhriyZFPeJs1wgvV6xb34DVqop2y
	 y1l5fuv7nZii5f5wDDtLc5lgwSdsSZoUlwqE4pFoEQU45VVqWA4nth2bhpxVc6wsRwRJ+
	 NtzAymVV1ofrbArm+BvwA8xZgKwVTIonE+XS43w+U8KDJ7BB7tgoLiMALdLdwrT9OCC1m
	 nhsSXwgkkaxQMSpNpjNSGVF0YpjR9SBfCZpkAq2SCD4cl5YAJAzhe00u5kOHKpQ40ybWA
	 Tfu06/4bzFuJjWFXEUYUyzm78baPH8nzUR1rsZY3BkxDAigT/MNzs/iViepvpeJDdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D76606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 06:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id EA86268BEB; Mon, 14 Dec 2026 07:42:01 +0100 (CET)
Date: Mon, 14 Dec 2026 07:42:01 +0100
From: Christoph Hellwig <hch@lst.de>
To: Achilles Gaikwad <achillesgaikwad@gmail.com>
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>, NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFSD: Don't pass pr_ops status codes to nfserrno()
Message-ID: <20261214064201.GC7377@lst.de>
References: <20261212235354.30385-1-achillesgaikwad@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212235354.30385-1-achillesgaikwad@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 06:53:54PM -0500, Achilles Gaikwad wrote:
> ops->pr_register() and ops->pr_reserve() return zero on success, a
> negative errno on local errors (such as -ENOTTY from dm_call_pr()),
> or a positive enum pr_status code (such as PR_STS_IOERR).
> 
> Commit 8c6aabd1c72b ("nfsd/blocklayout: use ->get_unique_id instead of
> sending SCSI commands") refactored nfsd4_block_get_device_info_scsi()
> to jump to out_free_dev and return ret directly instead of -EINVAL.
> nfsd4_scsi_proc_getdeviceinfo() passes that return value straight to
> nfserrno(), which triggers a warning on positive PR_STS_* values or
> unmapped errnos such as -ENOTTY:
> 
>   nfsd: non-standard errno: 2
>   WARNING: fs/nfsd/vfs.c:118 at nfserrno+0x3a/0x50 [nfsd]
> 
> Reproduced on a pNFS SCSI export backed by an LIO iSCSI target when
> /etc/target/pr was missing, causing ops->pr_register() to return
> PR_STS_IOERR (2). nfserrno() then falls back to nfserr_io
> (NFS4ERR_IO), which RFC 8881 Section 15.2 does not permit for
> GETDEVICEINFO.
> 
> Restore returning -EINVAL on pr_register() and pr_reserve() failure
> in nfsd4_block_get_device_info_scsi().

For now this looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

But we might want to take another look if more fine grained translation
might be useful.

