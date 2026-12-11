Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003964;
	b=w9AqCIaBxoE0HH73cOlr6oRYcJ8iBO1Ws9Frr+J5IaH1wDtJvIsdBWZJlMPNdjo5iZhF
	 7/TnfvsN7UqmkcYCH/wgfkV2OtKyMblfw8QIlt3LvzIG3uYsLHmRfKAyW548Bbw14tCRx
	 sV/VZxLmgM6B+l6SaSb3PQEqK0DY5YC4JJKbTZFyid0k11HCRnva2AkUFWsrrIj5C6hd5
	 xly2GjXjSuq14swosZkBeyXdtbQxpdHwME5bCVMgtWmCL0LZWvY3sI9wFuCdqQ+OWobK+
	 FOGzM/uHFhcTYbFrxBw1cV8Mv5AD8UQtSo+G1poy5dy96Kw0CilHpSC70SbIwdvGJsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003964;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=EkRtDEVG5TH97SZeS38JADT4UAin/gsyilhmBpfxnTc=;
	b=bzmwixIThEiMXXcF1DloP90HiAhrZRxda3IvxOP7IO8RDf5bzo1a3lIk9tvJM//lgkya
	 eZ7n/fk7XontnV/kfhy1gcx9qA92PAm/SGv9iDxBFZo1a0jWKwonT+oIt5eB5yX4ikGqa
	 CvFi1fCo8d96rDZID6gghFTsa6Vl+QoZNyPFd3rq3hs/AQ+yngFH6LvhIMu5FajW2cWZv
	 oP6wTWeZobQxiDjgV3i9tvQlEIAlL+QmCZC12V50Rr23/q3l14nOdzvVymSW8Ea7Lyie3
	 yIgmIx9BuzUqquDGCsB28jCE1MrbtjTIuclbcDqIg6+c28HqeQshc28UUKyxTUf3vNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="06j/Vy8k";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4FB606A31D;
	Fri, 11 Dec 2026 15:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06j/Vy8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=EkRtDEVG5TH97SZeS38JADT4UAin/gsyilhmBpfxnTc=; b=06j/Vy8kgP7IotzSbrjbAgnnl5
	nNoVzavBU824/NNlE3KfSXvh7zpynfcucXbcGm1+XGqVyhiJPTmP0j06vMD0vSwAz9J/x4xjBiN88
	GGBHpI3WW799av3imt9K5MjOZsZQXXohloqTS9ArH/Lrtrb9jECwlQsHqGm7CGEl/OrCR/1blU6Mr
	jgLVEZpNoCKpmfPs/14vhiq2ZP8i1Y7IPpZp5uXsU8YImcj654PeUmQB6xJiU2q4TJYN8VWIvFHQU
	TlIm9WGRzB3kOSQWvnct3rdpuyoGe4qavEv+oDzuxE03L3eZM05qPNxpkTo60RImTRI/fZ0+6k6oN
	7Nz0a2Vg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2ot-00000001DS8-2hhW;
	Fri, 11 Dec 2026 15:46:03 +0000
Date: Fri, 11 Dec 2026 07:46:03 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Jingyi Sun <1045704958@qq.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] pNFS/blocklayout: avoid 32-bit truncation in
 pnfs_num_cont_bytes()
Message-ID: <axwauyutrabMlyCv@infradead.org>
References: <tencent_224AF002687B2DAAA75DEE52BAE315AB4208@qq.com>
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
In-Reply-To: <tencent_224AF002687B2DAAA75DEE52BAE315AB4208@qq.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 09, 2026 at 08:56:47PM +0800, Jingyi Sun wrote:
> In pnfs_num_cont_bytes(), both `idx` and `end` have type pgoff_t
> (32-bit unsigned long on 32-bit architectures), while the function
> returns u64 and i_size_read(inode) returns 64-bit loff_t:
> 
>     if (!end)
>         return i_size_read(inode) - (idx << PAGE_SHIFT);
>     else
>         return (end - idx) << PAGE_SHIFT;
> 
> On 32-bit kernels, both left shifts are evaluated in 32-bit unsigned
> long and truncate modulo 4 GiB for files or contiguous write ranges
> >= 4 GiB, causing bl_pg_init_write() to request a corrupted layoutget
> byte length.
> 
> Observed on QEMU ARM32 (multi_v7): pnfs_num_cont_bytes() returned
> 0x10000 instead of 0x100010000 for a 4 GiB + 64 KiB contiguous range,
> and returned 0xfff00001000 instead of 0x1000 on the !end branch with
> idx = 0xffffffff and i_size = 0x100000000000. With the 64-bit casts,
> ARM32 returns 0x100010000 and 0x1000 respectively, matching ARM64.
> 
> Cast `idx` to loff_t and `(end - idx)` to u64 before shifting by
> PAGE_SHIFT.
> 
> Fixes: 6296556f0b31 ("NFS41: send real write size in layoutget")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  fs/nfs/blocklayout/blocklayout.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/nfs/blocklayout/blocklayout.c b/fs/nfs/blocklayout/blocklayout.c
> index 82873ff370ef..f3401b367991 100644
> --- a/fs/nfs/blocklayout/blocklayout.c
> +++ b/fs/nfs/blocklayout/blocklayout.c
> @@ -885,9 +885,9 @@ static u64 pnfs_num_cont_bytes(struct inode *inode, pgoff_t idx)
>  	}
>  
>  	if (!end)
> -		return i_size_read(inode) - (idx << PAGE_SHIFT);
> +		return i_size_read(inode) - ((loff_t)idx << PAGE_SHIFT);
>  	else
> -		return (end - idx) << PAGE_SHIFT;
> +		return (u64)(end - idx) << PAGE_SHIFT;

This fix looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

But the function look quite broken just above the context.  I don't
see how comparing end to inode->i_mapping->nrpages can be safe and
useful under any circumstances.

Normally the file systems gets the size of the writeback request
as part of the ->writepages call, but I'm not really sure how to
get this down the nfs_pageio_ops plumbing.

