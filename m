Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004677;
	b=r3G/kqNMpYiAnBt2VgWoBFteayxIbAZp2h9w9Hetbv1hZMTMr0UnuDBjDINDX7NaclH2
	 DvLrQVxd0+kgfnu30EjFZss9qc6zBPxZfYfmgkmL1PVLw6Ob77FCf7ZnWdmK59e9oZozT
	 nflcSn9JtUe0rl0NPLz/sSGcx5ou3gm1w5OJfxWNwGMFh31OJA8ppGHzM3qneNEcTYdDO
	 aY3mRm+cLyUiL/mho2XTaOYfIKvxlXslab1aOsvot+Nuu/Ifs1aIJN/7Fasmq7mkkJ36L
	 6gopju9vo4BdivQeML+ERkPX/3fUWJbBZN2dbjJMtfyXZTkEc/nVJZMEeRXsPvqWdRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004677;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=cYT7aErzVUx2z2ulPVei/O8YqIPvKZiQci+8M6LSeIY=;
	b=vPi5vuwG3m2OBIrWBjGSQ1Q0xST+gezoFTzpH2MPVRTgaNbCDiGeP90WODQ3opDATKBV
	 IKE1HcS1YRQtZJ8n5hEVFVcbhMFvYxbyHRodUT+lMAz4D+0UzviKtfsN4bNk58AHAl8by
	 3/VYypimgyyaKBLuc2wCewupRTZXpYmHGkEiWuRBSIXWo6e320OA3b0Fu+aHxQYJ1spb5
	 fbP073ultwrG4nie4/KE3ooXT0q2Mv+cNfoDwm5sHyhZC8ambwlMhF21kb2GSVRajUZkA
	 r/RHQTVptJJtT3hMxL8ro3lgKNTAe3I8nMQoZPGdIa6FaSIOxog+rAWzf/mcmhWhG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W7uUFDza;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32325606A31A;
	Fri, 11 Dec 2026 15:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32325606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W7uUFDza
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cYT7aErzVUx2z2ulPVei/O8YqIPvKZiQci+8M6LSeIY=; b=W7uUFDzaQtYODx6LFlDi/vPkMT
	F4BHIzZwFCpE8xCZ4N930MwDs4VeVFb0nzJw861vayDaTOlCE3CYsgL7JM4WvDRQngAGvqwjD1w7d
	vuDOD3Q4Nc4Og5AbRJzZMqFLm7iKo5gNVWG1g47+FmTnuUUrQANLocf17+9tYNCyiUZhNDK09SWU4
	GFwrSOtd20nfpGBeJtN/mq7anDmzDaW46p7cr3GCk/vONu2CN2AYjMTDMd+QOWMrqlFGGR9KoycrW
	5KXZDaO55kE/sscmDG2vd1sTSAyKjzMwpeK51fPdcQ2YNWUtR84d/8woCDn1hMuns6VkcaCRU5VYD
	GOQc80KA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc30O-00000001EwO-08vi;
	Fri, 11 Dec 2026 15:57:56 +0000
Date: Fri, 11 Dec 2026 07:57:56 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] pnfs/blocklayout: reject a negative SCSI designator
 length
Message-ID: <axwdhPJntuGvJayM@infradead.org>
References: <20261207140553.2585663-1-piyus@iiitd.ac.in>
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
In-Reply-To: <20261207140553.2585663-1-piyus@iiitd.ac.in>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 07, 2026 at 07:35:53PM +0530, Piyus Kedia wrote:
> nfs4_block_decode_volume() stores the designator length of a SCSI volume
> from a GETDEVICEINFO reply in the int b->scsi.designator_len and checks
> it against the 256-byte designator array only after xdr_inline_decode().
> 0xfffffffd to 0xffffffff are negative there: converted to size_t they
> make xdr_inline_decode() round up to zero words and return the current
> position, "designator_len > 256" is false, and memcpy() is called with
> that negative length.  A server that offers the SCSI layout type and
> returns such a length makes the first read of a file give:
> 
>   BUG: KASAN: out-of-bounds in bl_alloc_deviceid_node+0x50e/0xd90
>   Read of size 18446744073709551613 at addr ffff888042b18014 by task poc/9486
>    nfs4_block_decode_volume (fs/nfs/blocklayout/dev.c:224)
>    bl_alloc_deviceid_node (fs/nfs/blocklayout/dev.c:616)
>    nfs4_find_get_deviceid (fs/nfs/pnfs_dev.c:217)
>    bl_alloc_lseg (fs/nfs/blocklayout/blocklayout.c:698)
>    pnfs_layout_process (fs/nfs/pnfs.c:2632)
>    nfs4_proc_layoutget (fs/nfs/nfs4proc.c:9834)
> 
> With CONFIG_FORTIFY_SOURCE the memcpy() also warns of a field-spanning
> write of that size.
> 
> Check the length, negative values included, against the size of the
> array before decoding the designator.
> 
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
> 
> Fixes: d9186c039765 ("nfs/blocklayout: add SCSI layout support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested with KASAN on d70570cf8003 (dev.c identical in mainline
> c3500c5ef648 and next-20261204) with a local NFSv4.1 server offering the
> SCSI layout: lengths 0xfffffffd..0xffffffff hit this in 15 of 15 runs
> before, none of 22 after; the volume is now rejected with -EIO, and the
> client returns the layout and reads the file through the MDS, as it does
> for a valid length naming no local disk.  Reproducer available on request.
> 
>  fs/nfs/blocklayout/dev.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
> index 00462e6affb1..2a3bf2bbca7d 100644
> --- a/fs/nfs/blocklayout/dev.c
> +++ b/fs/nfs/blocklayout/dev.c
> @@ -216,11 +216,12 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b)
>  		b->scsi.code_set = be32_to_cpup(p++);
>  		b->scsi.designator_type = be32_to_cpup(p++);
>  		b->scsi.designator_len = be32_to_cpup(p++);
> +		if (b->scsi.designator_len < 0 ||

For this we should just change the type for the designator_len field
to unsigned.

> +		    b->scsi.designator_len > sizeof(b->scsi.designator))

This looks good.

