Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759046;
	b=PT0FDV+WAEwBj23D32Ch5PpKJLJJfNGyY2tAJojmQ8ZEmJ7dPCjLwpsfDFyno4pXY08P
	 EOOx/YGySMtHdjMpJEgQgzbTf/ZcuLIDggmg8ZLQVwnCm9pNhgmGNnMzAqyOMV4wNPxmc
	 kbLgxMedefVjQqRaNajMTQDSnrH801Ry6tmxVqN7tMdliwGTB6ANRD4L0u7lHAKbTD5J+
	 2c+C/jmDE15wUBFLUrlsrp7PfXnssqbK+hhhFTNP7Kf/dY+2l8cFwrC0963D8m19LNENR
	 xk2AFeejetnep1vmK6vNEuGtFHGYOrqgChPHrZqSoQkvnH8qTJkqb0KuHeD+bVN/+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759046;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/RgxEWTz6bZ8YKKlVWkTfom39FRLLeZZUTUMIyhk2Jc=;
	b=GnAc5izhvgBXqlrkw6v63imX+/HLMtRJ3aaatzsq2SGQFV5WiML2RAbbMFn0+HjdJ8Y9
	 UwN09o6YFtSw+vFBhWfCN9I+ilC043x7IqhIDHzmW2h+J6d+Z1JkCt8A40DQAUbEgioxh
	 5Ugx/dROwQSuRtX/lMaOpyD6OQuVNmbss3advgrByyJOxSpll9cJORyctbu5P5oiEXTav
	 uNKCB/F6qLcpTw2ze2Yhca3KmWgIfRgM/2ZFm7vRklIZZpX3S6MQQJQ4fSofwPEK2nX6V
	 BEAETWQBWw+RZx6g31xCFlfdKHuR1uus7PVWY31uwBbkEax0ukx8fMx3emwcw57j/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUBARQZz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119B8606A31D;
	Tue,  8 Dec 2026 19:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUBARQZz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02391F0092B;
	Tue,  8 Dec 2026 19:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759045;
	bh=/RgxEWTz6bZ8YKKlVWkTfom39FRLLeZZUTUMIyhk2Jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QUBARQZzm6nLkf6vXAy+TRt7Ow45tB3HtQL7qWJbPOf5nqEAp+KqqlBNdMbgg0ppC
	 G2+74UphAuCIqco31NJaj/LskRsF9Ox6Yt5O0Fced/1nN7hhsyxHUpXfeCJU3o6Het
	 YCU350iEZmCPWBbNQg6snj08903YteWafkQYvKUQ8gtqHTfRKzCyTFRGMaQlgStML8
	 qUvWSC1bTWZTPphDRE3qwcJ9Q6NAkhq7dFEFtZ7oUQoGKE4fofDi5HIm8T7ux/4768
	 uiOkKXFxbaw6RY/uQQoOJsqz8oCXu5y2v9O6U69l7y8Ju5t/FYLPvJMkuMGysDuVlB
	 yv6j4PG6g89NA==
Date: Tue, 8 Dec 2026 14:44:04 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Jeff Layton <jlayton@kernel.org>
Cc: Chuck Lever <cel@kernel.org>, Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE
 that NFSD syncs
Message-ID: <axheBE9C0ICYtK8S@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <20261208040551.94273-6-snitzer@kernel.org>
 <4fb19a99-fd82-498b-adf1-233bf4c6462d@slotpi15m67>
 <5641a979693372eec34a0c810fb6997812143ec0.camel@kernel.org>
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
In-Reply-To: <5641a979693372eec34a0c810fb6997812143ec0.camel@kernel.org>

On Tue, Dec 08, 2026 at 10:59:40AM -0500, Jeff Layton wrote:
> On Tue, 2026-12-08 at 10:39 -0500, Chuck Lever wrote:
> > Mike Snitzer wrote:
> > > @@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
> > >  	*cnt = 0;
> > >  	for (i = 0; i < nsegs; i++) {
> > >  		kiocb->ki_flags = segments[i].flags & ~sync_flags;
> > > +		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
> > > +			kiocb->ki_flags |= IOCB_DONTCACHE_NOKICK;
> > 
> > NOKICK depends on the vfs_fsync_range() after the loop, but an error
> > from a later segment returns before that sync runs:
> > 
> > 		host_err = vfs_iocb_iter_write(file, kiocb, &segments[i].iter);
> > 		if (host_err < 0)
> > 			return host_err;
> > 
> > Suppose a FILE_SYNC WRITE splits into a buffered prefix, a direct
> > middle, and a buffered suffix. The prefix completes with NOKICK set,
> > then the direct middle fails with -EIO or -ENOSPC. The prefix folios
> > stay dirty and counted in WB_DONTCACHE_DIRTY, and nothing schedules
> > their writeback until periodic background writeback finds them.
> > Before this patch, generic_write_sync() kicked writeback for that
> > prefix.
> > 
> > The client sees the error either way, so data integrity is not at
> > stake. But those DONTCACHE folios linger in the page cache. Should
> > we care?
> > 
> 
> I wouldn't worry too much. They shouldn't linger long, and they'll
> still get dropped once writeback does occur.
> 
> IMO, the immediate flush of an IOCB_DONTCACHE write is a best-effort
> optimization. If writeback doesn't get immediately scheduled for some
> reason, it's unfortunate, but I don't think that breaks any sort of
> contract.

I agree.  Next periodic writeback's DONTCACHE kick will occur quick
enough (I'm seeing within 5s, but I suppose others could configure it to
be longer).

And unless I'm missing something, if the SYNC IO (which NFSD may have
split) ended with an error then associated DONTCACHE kick is not so
critical anyway.

Mike
