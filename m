Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925243;
	b=bwFtApzeYJtu1sKNCNpvX8ZIjL3PlBRv+cglGkmMtZR7lbNVtbTHGnQkdcXGhc/CS1eX
	 zLXY5oB8tgZDz5zVfc9R3kNLO2tgip39503tpZ/frNx5N0FgsouT3gHIPnJcUxjfP96N5
	 q8qrGiF0J4rh7waSTsWLbIDgg5x0fmKQO8I5qylaHzejvvmZV4U/gU0QvwoiuWeEmwTo9
	 I7DBCZ4Fjke7isdr2QL4tLbkJ788oHCThyNDXqjrgeEkObZL7g++wOh/TLswoDvkkZO35
	 BQ1gFkKU6b2CQNvUnE35nytSGiaHgKCR4R4r6/z+PocSj67GiFCdScrbzmRCcPe8RYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925243;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OgUR7SvgYb/EVLZWHiAH88yC/fb9TVDIHQ1KYN53ntM=;
	b=a6bqYGDLdYB/6eEjp7Ij+9H7Xsr4pnN72cMWTUMH+Cw3Bwg3iym+WdOxX035TG28EvM9
	 GmdA1OYjLx0/HVpGqykI6XR8etzsoIl6D7rVV9ad4gwxnnWAGl/ism2HGmTy/ck2HMuEe
	 lFdSeGgm56YmF1m90VlG8Q0dSOZuz8W5I0DAUsLKzT64km6mbvMw4aNyvSJnsrAAy+gb7
	 Bhc8G8IXA4nGWWCqD8Ies30GxfwIT9m+9uPjsYe/7dCIYz5JiIdmJNmQ3ukcGqVbbjrTD
	 O64k9IFuwSoroTnzJIftWvcJtSUliDalVk2fJVAt4vf9NE+nZnbw3psyol611tcFpmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA4C606A31A;
	Tue, 22 Dec 2026 07:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7D0C668D1C; Tue, 22 Dec 2026 08:40:39 +0100 (CET)
Date: Tue, 22 Dec 2026 08:40:39 +0100
From: Christoph Hellwig <hch@lst.de>
To: VeroFess <coderzeng@gmail.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>, linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] pnfs/blocklayout: Enforce topological volume
 ordering and non-empty concat
Message-ID: <20261222074039.GB9653@lst.de>
References: <20261214104059.215469-1-coderzeng@gmail.com> <20261214104059.215469-3-coderzeng@gmail.com>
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
In-Reply-To: <20261214104059.215469-3-coderzeng@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 06:40:58PM +0800, VeroFess wrote:
> From: Haibo Zeng <coderzeng@gmail.com>
> 
> RFC 5663 Section 2.2.2 and RFC 8154 Section 2.3.2 require compound
> volumes (slice, concat, stripe) in a device address to reference lower
> indices in the volume array. bl_parse_slice(), bl_parse_concat(), and
> bl_parse_stripe() pass decoded child indices directly to
> bl_parse_deviceid() without bounds or ordering checks, which permits
> out-of-bounds reads on volumes[] and cyclic recursion.
> bl_parse_concat() also accepts volumes_count == 0 and allocates
> ZERO_SIZE_PTR for d->children.
> 
> Change idx to u32, check that every child index is strictly less than
> idx before recursing, and reject empty concat volume lists before
> allocating d->children.
> 
> Found by static analysis (Invar Verifier).
> 
> Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
> ---
> Follows up on Piyus Kedia and Kapil Vaswani's Dec 7 bounds-check patch
> (https://lore.kernel.org/linux-nfs/20261207170716.2905979-1-piyus@iiitd.ac.in/),
> which noted that cyclic self-references still needed a separate check.
> 
> Verification summary:
>   Entry:    bl_parse_slice() (:490), bl_parse_concat() (:513), bl_parse_stripe() (:548)
>   Property: 0 <= child_idx < idx < nr_volumes and v->concat.volumes_count > 0
>   Path:     unchecked XDR child index -> bl_parse_deviceid() -> volumes[idx] (:573)
> 
> Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): out-of-bounds child
> indices in slice/concat/stripe, forward references
> (vol[2]->vol[0]->vol[1]), self-cycles (vol[1]->vol[1]), and empty
> concat volumes all return -EINVAL.
> 
>  fs/nfs/blocklayout/dev.c | 36 +++++++++++++++++++++++++++---------
>  1 file changed, 27 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
> index b966186bd..f5b257cb8 100644
> --- a/fs/nfs/blocklayout/dev.c
> +++ b/fs/nfs/blocklayout/dev.c
> @@ -301,7 +301,7 @@ static bool bl_map_stripe(struct pnfs_block_dev *dev, u64 offset,
>  
>  static int
>  bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
> -		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask);
> +		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);

The formatting got messed up here and in a few more places.

Otherwise this looks sane.
