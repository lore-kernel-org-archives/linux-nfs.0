Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401825;
	b=xoPwZX9dIapxV9fGYXwlmRvb+vdxqnCGrtU31/Oor4f8Wo9XB1MdKV431jwQbc7ME7Dl
	 aZ78/FmjbR2xnIVivpSHQTAzLuhFI0uVr7jmEmM96rWJNarR+ZHMMadMGC02qTIBkSfB9
	 sP3+F6QBFrwfgMqau4FHItLhzc+2tR0mgzJPtW4Knbvi1hSok1oQZmWsXtLrjGPSLLzqC
	 mZtYrMnQLOLzpyA2KtXjxau405E6PjwT2sieeV/+yC8w4qx7ZJaBV3PJ7aasVMhvE3i7z
	 +428Bi3f9j+1ci+tPM24oVCAJ3vL9m4w4bu+jxaLyr3nVwXqfl5IhxuPKM3vpFTboTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401825;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=JSXZ4YgndEdFXkqMh5k1+IpGB38qfu6p7QSDNcddsow=;
	b=Bha74GyoZn7HlpTX+ArJuAgsQBRGRdD3uvfPmF7gk+q3pkeG94HhhLtB+gbmJ4a8kU9O
	 iXHYmDNCgunHD0GNyhrw/Ysw5H36PiCuKdc6hjwCy07Oocy4+9Jbi9xkQCiTdN/UxyK9X
	 DlTt5f3/3KOc5ChyU7hQrNzVpZzvqPrJUoeiwA38BlRZOZpZqp6ahzfJWNIHy6zcZMj9j
	 xgJ+gjeudvlP1mv8zh9CViTP3jaMI6/zc43nmWqxwo+b0QKP7nJjEXSSoumUJvKQJhXQM
	 pt7c+eI8aHgBAWPfxZ8Ioi1PBTYIIc7n2Adn6wSnYn6jPdYxTQsP3XzYr6VYlDp1efA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5FA606A31D;
	Wed, 16 Dec 2026 06:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 05F3568D1C; Wed, 16 Dec 2026 07:16:59 +0100 (CET)
Date: Wed, 16 Dec 2026 07:16:58 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 0/6] fs: free up FMODE_* bits
Message-ID: <20261216061657.GD19999@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261215080803.GA27604@lst.de> <20261215-unqualifiziert-willen-aufprallen-73eabe8318d4@brauner>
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
In-Reply-To: <20261215-unqualifiziert-willen-aufprallen-73eabe8318d4@brauner>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 15, 2026 at 11:45:08AM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 09:08:03AM +0100, Christoph Hellwig wrote:
> > Theres some other relatively low hanging fruit.
> >
> >  - FMODE_LSEEK should be able to go away now that the no_llseek
> >    madness is gone
> 
> You suggested that already in 2022 and we pointed out in [1] that ->open() can
> clear FMODE_LSEEK even though ->llseek is set. That hasn't changed:
> 
> * nonseekable_open() and stream_open() users that still have ->llseek:
>   - 19 file_operations, mostly noop_llseek or generic_file_llseek
>   - DEFINE_SIMPLE_ATTRIBUTE() with 72 users and the spufs variant
> * fuse and xillybus call nonseekable_open() only for some opens
> * proc_reg_open() clears FMODE_LSEEK for entries without ->proc_lseek
>   and proc_reg_llseek() relies on that

Ah, right we haven't kill noop_llseek yet, I grepped for no_lseek,
which wen't away.

> >  - FMODE_32BITHASH / FMODE_64BITHASH are a weird side-band to
> >    pretend nfsd is a compat process for ext4 and now the nfs
> >    client.  If nfs is switched to only look at them in readdir
> >    and store the plain offset in seek only like ext4 it could
> >    simply be passed in the readdir context.  If not we could
> >    either shoehorn this into task_struct similar to the actual
> >    compat tasks, or look into also passing flags into lseek,
> >    which would be a bit ugly.
> 
> ext4 doesn't just store the offset in ->llseek() though.
> ext4_dir_llseek() validates the offset against the width and nfsd
> seeks before it calls iterate_dir().
> 
> So for the readdir context to work ext4_dir_llseek() would have to
> accept offsets up to the 64 bit EOF unconditionally and
> nfs_llseek_dir() would have to leave the cookie vs index decision to
> nfs_readdir().
> 
> IOW, not cheap wins.

The slightly more ugly suggestion about to just use the task_struct
would still be pretty easy and fit how this is done for the compat
ABIs.
