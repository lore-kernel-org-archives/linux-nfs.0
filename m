Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045871;
	b=gmbcNqrUEQKvPNmGERpkROSwVO4saWmFIqXxswYqjnLtuJs87hHP1ODwHQtmqIhtpJUy
	 iWQNDiV53GuebdovGiudIcmhiM6R6fsjO95i94M4S+VdyysS824eIXhL3W1TLXCowIjii
	 lGToTZJeiaCGNFuzzm2TGDLjFda+aaSxqXexti/x/Rkmb5VZN8ST6l82NMUG2CegQNAcH
	 IVauIWKsdBxs6QYo2S//DmtGbQnpjaesqILRCvnNs6oyThZQf000yRCsRtc+NqKqiU6fz
	 LVNoH40KtMRnjUXQHgDxmqNppnYn9V7xBTWno2W0PCOIxUA3CPpPr/xI0Dv6MdEvoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045871;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ee9qkb0j2wlzAW9VqCB39eXd4d2jIC4hgNaeR3eiMBs=;
	b=JnBafY9VPxvvRifc3BdISnnpAtHCNKoZuI+od7qcx8THAgrLz1W9+iSHeb9TCIpe1e94
	 s7OAKhw8MfXw3jocxEQ4H7G3RQ6h/g2dT1aFVGOI9U6Dm4skH4Mq6tR5xHQhDU/wG3Mm9
	 jr+GAwFOgiGSlFrB+xrszgGT0rrXdf3jZArf2LwsRzLCcv2NMCh9/o+ZBPlX66h4u9A4G
	 dVXm5Mvt6M7tKg9O/ksEkd/ZGj8ZS5NkXmggBpMP3/qPawrptTj4bCgoHy2jlZYxcQj+Y
	 og5D/MTYEAAAuZ8N32qEeqYqkrRKnU4fT6SELXuiq8hBVhO1vQbm2wbykPZqKiEQLIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTNJ2JQS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13B1606A31A;
	Wed, 23 Dec 2026 17:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTNJ2JQS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF001F000D9;
	Wed, 23 Dec 2026 17:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045871;
	bh=Ee9qkb0j2wlzAW9VqCB39eXd4d2jIC4hgNaeR3eiMBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lTNJ2JQSTmdvTinLgqxT0FzUB0MLsG7Y/NgEMuRgytSvsm3W2zVhAEka/TCM53a3t
	 2N/ONAZNzXcL25mHmv8AA1nHZSSSzjzIhsNZGfaHLAcaQNW2NJh8vgbnPBj343zPga
	 UAxP/0cPzr+rIYewWlJfvnyg8M6CiVNEwmTCRC17e6IzIEzW9y458M0QHSHFsxuUrC
	 Z6jpfr/gBTziwYgnkilLo2q+Z/kJnX/v0N5P3rb5adEQRURnO2R8VFCzy6pPtACvbL
	 lVxwZ4eNGkIHqsKsAzN/9qPhah7VaLLeMJ7ouPGOg/LsuNfL/axVQQhWywlI3DXrbH
	 fv0YTYRzgPwUQ==
Date: Wed, 23 Dec 2026 12:11:10 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: Benjamin Coddington <ben.coddington@hammerspace.com>,
	Christoph Hellwig <hch@lst.de>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <aywArsAxbVYqAJaf@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org>
 <20261222070233.GA7845@lst.de>
 <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
 <b3f82396-2c2c-4e21-ae13-8d9b06692b6b@app.fastmail.com>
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
In-Reply-To: <b3f82396-2c2c-4e21-ae13-8d9b06692b6b@app.fastmail.com>

On Wed, Dec 23, 2026 at 09:42:31AM -0500, Chuck Lever wrote:
> Hi Ben!
> 
> On Wed, Dec 23, 2026, at 7:55 AM, Benjamin Coddington wrote:
> > On 22 Dec 2026, at 2:02, Christoph Hellwig wrote:
> >
> >> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
> >>> Can a maintainer please pick these fixes up for the 7.5 merge?
> >>
> >> Only 1 and 2 qualify as fixes, the rest is still as controversial
> >> as ever.
> 
> Breaking up the series and moving 1/5 and 2/5 first makes sense to me.

There is no validity to these changes being "controversial" yet you just
gave it more than it has any business having.

For the record: I disagree and respectfully request that you look closer, 
because we need patches 3 and 4+5 and there is no reason to kiss
Christoph's ring, especially not in this instance.

> > 3/5 reports the counter that 2/5 repairs, in debugfs. Jan and Jeff have
> > reviewed it. What is the objection to that one?
> 
> This isn't an objection, but pedantically speaking that isn't a fix.

In previous versions posted I did actually have:
Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")

I took it off to appease our equally pedantic Sashiko task master.
But without visibility into that counter we're more blind to bugs like
was fixed in patch 2.

> Neither are the other two: you even used the words "clean up".

Awfully quick reduction of importance based on a reviewer's choice of
"clean up" vs "fix".

Patches 4+5 eliminate a flood of needless work that will otherwise occur
thanks to e1bf79628453e ("mm: kick writeback flusher for IOCB_DONTCACHE
with targeted dirty tracking").

On my test kernel (your nfsd-7.5 + my 5 patches in this patchset),
issuing 51,200 O_DIRECT misaligned records to NFSD makes zero DONTCACHE
kicks for split FILE_SYNC WRITEs (and the flusher never started like
expected).

With patch 5 reverted, it makes 101,600 kicks for the same workload: one
for every DONTCACHE segment (about 2 per WRITE); the flusher ran about
51,000 times.

> But I agree that these need MM maintainer attention. <nudge nudge>

Thanks,
Mike
