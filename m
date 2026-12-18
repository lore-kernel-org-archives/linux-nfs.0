Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608136;
	b=sCTlXB3Oq9VozsQRemUXn18BhyQ6ZT9UIlAW0gAJucySPe0Qz6Rfgsat66YJ7vayuCZG
	 CC0XLyWdHoGg8Fkjgw2QBhQCf+u8BXaacLK9U/v2JyOo0tIjLSkWRyVUyM8G/Jsr8K6dJ
	 btTbdZVKW5TdvuZy4Xc+wEmX81FUnmSpJhNhp0sSnN/C9+E4TLj0dENuqm/EpUX4I7gCh
	 ebKLV8MrF4us5essTTClM3n/CTqi7Ycfw3mkru045Y4ku/BZG+NDgLbo7EBfSYWm2rcYb
	 Lxi7/D3lDmA1x33xwACdlpODE2sxZ/XoM827MCfyOV/Fyvze6B1MEeqasdJSvczuVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608136;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=TPSX5KKP2Nw2h3Nb9PL20xBmTjJNpZVilgTRCe4W/N8=;
	b=sVp/GK8yJFc+WODiDiu7f2JbgdJyT3rC+K6myb+Rr5u3wohKp1AOPU4ax3QnyF9gztPv
	 JXTtfu3CxagbhqbxF2+PO2TVvNAldIXVL4UZ7syR7hPh3HlAPsadQ2mlkP7vxoC4oa0EV
	 LQE3U4zoKalv3E1Yw6gUZBBwlD3Fb+opnlSd9shGYZFktlGioY9UEabSXrbXX4oZsFuiK
	 tAv0gLNcgZBL9jwAC2lywa0bSu3INfwPGwj5e/gUYDpEM9EHtbaelgSd9TBK926VgnBQA
	 6bSWJR7QvEKKg33gdtiBCyb8KrXHJIxvukRbXReSSXP2LyX38dMwWxJhGdG25LvGrvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAk0ATJS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1F5606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 15:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAk0ATJS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760601F000DE;
	Fri, 18 Dec 2026 15:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608135;
	bh=TPSX5KKP2Nw2h3Nb9PL20xBmTjJNpZVilgTRCe4W/N8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TAk0ATJSkePXkix2stofV59B0IdKLnYg7YrNnXnVNYFcZFjhpjnObc9uy0to1s75d
	 cYggLTv+lFFSDogA9O/PLKxCTlkdOq7B4Xwo02ajJgLjpU3upxpMR3wBIQ0JYIK0Q4
	 WXyjpU6CdcMmlpPq/azQfR8soVq+nOGfSIeqJ12ksGqLeX7wWGBru6RF57YPQJlQA6
	 Xe5KoHMC2zR/NdD6B2+jNZz5cMqIyd8zAmH1DTkZzJzCKKppovCKy+rCMloN/QWSIA
	 d5krBVsh6KVLj7I+yoI9CYujnaavCVa0B3b24slx+A69nMVkJjuBtRBI3suDp2wjqd
	 s3XV3C56uQ+QA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id B1B08F4006C;
	Fri, 18 Dec 2026 10:35:34 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 10:35:34 -0500
X-ME-Sender: <xms:xlIla8bpG2fu3KRxEDnNe3tU_9ivvXLEeS9Tt4HPYqSYSJD0yiBxkg>
    <xme:xlIlayNBAQ1tRj78I0fJkFrqmexBy58O5JBqkkYHkHJ-VoJZUDp_IVzreS2hF7MHx
    in8kW8TM8HY5JIV366PdB1rrcxCIckgATmC4c7WgPZz314TpG7ED5K5>
X-ME-Proxy-Cause: dmFkZTEQVMuSlsPazkYn0htA97xZvZgPb2KwayudwvIcb1JeNh8zQdBL8FpunWPD0dNcu2
    rm+hlJt1T8B0y0achdjEkCG4h1Ud6Mz3NHTQhhLouTwZDBFO9DGs7HXIcpNUsuna2l0T3G
    TIfM9Nbut4/m2AdnLGgcYrFwWQgOsGaMzi7Sey8eMP+2HaFqFPobUcnetQD5xG95Pv5uEH
    9CUGj9OgVVzy86mov1KQ8QMgSRTaZx8fjbqFmAw/BiGd7VB6Rkrcwr0zVkP8scaptRVXsU
    TZmvYEikTPwjHWUNtY53LzfymaD9aqhcqDZutxElvo6KxrWxcb7S9o4b1pue5A17X5UtWr
    5TwQJ416e63ei5d3jbCLCotbLOS/NlLEfIn31WuUZegSsZLsFLRD3rG1ooQLetDZuSaxpk
    iB/Yqi24HI9uE+gNdBTnBs9LILMP4GOrSWJKBAOAB5U5yQSer2QVMt4acLxn/VOpLyqSet
    Kg4ueRVpU+DLLH1altqMeenPlC4tR+jp2j2WDckrqOiFJCfIHa7FHz/mmBa7SNIUA36kjA
    cukyFjGXRnOwXQrc1URsNLvRWWmJjIDkuE7u96HGueAlY09l9abEY1ZKKIbzaflPZTTn+M
    D/YL9a+7oPGj27oD38csHvdsRfICdVVbwv7f2t5QfMR+7nTeO2Yi9HOjiNow
X-ME-Proxy: <xmx:xlIla5H7x4GrDzzdrh2sHDCnaN1U7jGTf-wBOh6TUuFPCZOAtNZBZg>
    <xmx:xlIla0Xa2G5CSvtpyoG9-E11oKb5N-f3q2puHVNK9OMms_oid2XQ9w>
    <xmx:xlIla19Wy6fIGRFRndM9QFes-F3jZppViRfnBT5sLuRsVLviB6GFPw>
    <xmx:xlIlax4xM-XMnOdvjLtt-dyTDKlqfE4pM2ZPtHwiJTwblbf6Ezf43w>
    <xmx:xlIla-mfD2oMlQ8halCWkDjVEdw6VlOuPrcK819HWH6DjtC4WmxfYjou>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 80DE5780075; Fri, 18 Dec 2026 10:35:34 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AcO1TXBsOcus
Date: Fri, 18 Dec 2026 10:35:14 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Shawn Shao" <shawnq1@163.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org
Message-Id: <5d2bbda1-94d8-4403-8794-535c31eb69d3@app.fastmail.com>
In-Reply-To: <20261218074234.141022-1-shawnq1@163.com>
References: <20261218074234.141022-1-shawnq1@163.com>
Subject: Re: [PATCH] svcrdma: bound Read chunk allocations
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 18, 2026, at 2:42 AM, Shawn Shao wrote:
> The RPC/RDMA Read-list decoder allocates each distinct-position chunk with
> capacity for every segment in the list. A peer can therefore trigger
> quadratic retained memory and repeated position-list scans with a small
> transport header, before the generic RPC layer validates credentials.
>
> Sort decoded Read segments by position and original wire order, then allocate
> each chunk for only its own segments. This preserves the existing chunk and
> segment ordering while bounding retained chunk memory to linear in the Read
> list size.
>
> Fixes: 78147ca8b4a9 ("svcrdma: Add a \"parsed chunk list\" data structure")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
>
> ---
> Tested: current-HEAD baseline and patched QEMU Soft-RoCE request at the
>         default 4 KiB limit; both kernels returned the same RPC 
> authentication
>         error, with test-only instrumentation measuring 684,032 versus 
> 10,688
>         retained bytes for the parsed chunks. The patched run also used 
> 4,032
>         bytes of temporary descriptor storage. The 64 KiB patched 
> transport
>         case did not return a reply and is not claimed as passing. 
> Earlier
>         exact-HEAD KUnit allocator tests passed 3/3 on baseline and 
> patched
>         kernels; W=1 object build, full patched-kernel build,
>         git apply --check, and strict checkpatch passed.
> Reproduction material: 
> https://gist.github.com/shaos26/d5ec75794c8db61f05b9e3afa78b489b
>
>  net/sunrpc/xprtrdma/svc_rdma_pcl.c | 83 +++++++++++++++++++++++++++-----------
>  1 file changed, 59 insertions(+), 24 deletions(-)
>
> diff --git a/net/sunrpc/xprtrdma/svc_rdma_pcl.c 
> b/net/sunrpc/xprtrdma/svc_rdma_pcl.c
> index 8623722790f21..5d99b12e28c2e 100644
> --- a/net/sunrpc/xprtrdma/svc_rdma_pcl.c
> +++ b/net/sunrpc/xprtrdma/svc_rdma_pcl.c
> @@ -5,6 +5,7 @@
> 
>  #include <linux/sunrpc/svc_rdma.h>
>  #include <linux/sunrpc/rpc_rdma.h>
> +#include <linux/sort.h>
> 
>  #include "xprt_rdma.h"
>  #include <trace/events/rpcrdma.h>
> @@ -40,16 +41,24 @@ static struct svc_rdma_chunk *pcl_alloc_chunk(u32 
> segcount, u32 position)
>  	return chunk;
>  }
> 
> -static struct svc_rdma_chunk *
> -pcl_lookup_position(struct svc_rdma_pcl *pcl, u32 position)
> +struct svc_rdma_read_segment {
> +	u32	position;
> +	u32	handle;
> +	u32	length;
> +	u32	order;
> +	u64	offset;
> +};
> +
> +static int pcl_read_segment_cmp(const void *a, const void *b)
>  {
> -	struct svc_rdma_chunk *pos;
> +	const struct svc_rdma_read_segment *seg_a = a;
> +	const struct svc_rdma_read_segment *seg_b = b;
> 
> -	pcl_for_each_chunk(pos, pcl) {
> -		if (pos->ch_position == position)
> -			return pos;
> -	}
> -	return NULL;
> +	if (seg_a->position != seg_b->position)
> +		return seg_a->position < seg_b->position ? -1 : 1;
> +	if (seg_a->order != seg_b->order)
> +		return seg_a->order < seg_b->order ? -1 : 1;
> +	return 0;
>  }
> 
>  static void pcl_insert_position(struct svc_rdma_pcl *pcl,
> @@ -153,32 +162,58 @@ bool pcl_alloc_call(struct svc_rdma_recv_ctxt 
> *rctxt, __be32 *p)
>  bool pcl_alloc_read(struct svc_rdma_recv_ctxt *rctxt, __be32 *p)
>  {
>  	struct svc_rdma_pcl *pcl = &rctxt->rc_read_pcl;
> -	unsigned int i, segcount = pcl->cl_count;
> +	struct svc_rdma_read_segment *segments;
> +	unsigned int i, j, nsegments = 0, segcount = pcl->cl_count;
> 
>  	pcl->cl_count = 0;
> +	if (!segcount)
> +		return true;
> +
> +	segments = kvmalloc_array(segcount, sizeof(*segments), GFP_KERNEL);
> +	if (!segments)
> +		return false;
> +
>  	for (i = 0; i < segcount; i++) {
> -		struct svc_rdma_chunk *chunk;
> -		u32 position, handle, length;
> -		u64 offset;
> +		struct svc_rdma_read_segment *segment = &segments[nsegments];
> 
>  		p++;	/* skip the list discriminator */
> -		p = xdr_decode_read_segment(p, &position, &handle,
> -					    &length, &offset);
> -		if (position == 0)
> +		p = xdr_decode_read_segment(p, &segment->position,
> +					    &segment->handle, &segment->length,
> +					    &segment->offset);
> +		if (!segment->position)
>  			continue;
> 
> -		chunk = pcl_lookup_position(pcl, position);
> -		if (!chunk) {
> -			chunk = pcl_alloc_chunk(segcount, position);
> -			if (!chunk)
> -				return false;
> -			pcl_insert_position(pcl, chunk);
> -		}
> -
> -		pcl_set_read_segment(rctxt, chunk, handle, length, offset);
> +		segment->order = i;
> +		nsegments++;
>  	}
> 
> +	sort(segments, nsegments, sizeof(*segments), pcl_read_segment_cmp, NULL);
> +	for (i = 0; i < nsegments; i = j) {
> +		struct svc_rdma_read_segment *segment = &segments[i];
> +		struct svc_rdma_chunk *chunk;
> +
> +		for (j = i + 1; j < nsegments; j++)
> +			if (segments[j].position != segment->position)
> +				break;
> +
> +		chunk = pcl_alloc_chunk(j - i, segment->position);
> +		if (!chunk)
> +			goto out_free_segments;
> +
> +		list_add_tail(&chunk->ch_list, &pcl->cl_chunks);
> +		pcl->cl_count++;
> +		for (; i < j; i++) {
> +			segment = &segments[i];
> +			pcl_set_read_segment(rctxt, chunk, segment->handle,
> +					     segment->length, segment->offset);
> +		}
> +	}
> +	kvfree(segments);
>  	return true;
> +
> +out_free_segments:
> +	kvfree(segments);
> +	return false;
>  }
> 
>  /**

Thanks for the report.

I have unposted work in progress that changes pcl_alloc_read(), and this
patch conflicts with it.

At the default inline size a peer can already pin more memory than this
with a single Read segment, so I don't believe this is urgent or that it
will be necessary to backport a fix to LTS.

I'll look at folding a similar fix into my WIP series.


-- 
Chuck Lever
