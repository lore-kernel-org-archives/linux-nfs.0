Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862439;
	b=1udFjSwuudwUZLt2+nDvnypPjomD9Gm8Mng3DlMS5N80TaojCWuwMcBiyaSi7BtP6RZo
	 /6R72BxAsEKEtIhqQ4aKa7nxE56jzGL/oRvD4hP4tzFqyvB8eTojB9cLiTTM02nYUM7g/
	 LeDhbRT2maeo0rMZNmbMuDztSxgeUUW6HZRyBEUlaset2zOC2fZFdi4wuDiX5/N16K48q
	 W8HqdPHZBTh4J0DrcYeJNRWugT33jXBpxsCzhB+4Ba1QQdsEEe4QlwOAQpOYZszqVkEDt
	 FV0KzXGLIBFiDluhG7cTEWkh8iY3ifnk4dw0cJ1oNk0Li8WGR2tsavvEkHPdGdM3sLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862439;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=2mlbl80tlFHI4ugu4+xrTvzA+U4OEDKkoVm/Sq7v1x8=;
	b=tgDik0WZgp2zhTHKdObup5yGFPrZec4o1bSyFyKRYU7HZ7KbxGky7409c320muYGk/RS
	 r+abw997V1lNceOnGDCTB2t/NS6yheIg7rf9jP4DoWzY/GpcrjhgPzjnRkoAFvCMhT3uR
	 FRGDHCYMP4GAC9m4MbdnBF3V6jWJiBEgz2169jWO812I6+vAGHK6dcvcuaexiI9q9V7QJ
	 cLgD1xYd9TcEnkebNXS8dwL9dAL9kBKA6GKdpG92ZYMetzAag1rsnoKA/Voo58GurAVNV
	 g3iUmDvrEbOVv7ZiikeQVRWFd2azGUV6Ig2/I7DlYItLPuMFbqCdvQYYZUYsg6GgJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vHhONlcO;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC43606A31A;
	Mon, 21 Dec 2026 14:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vHhONlcO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=2mlbl80tlFHI4ugu4+xrTvzA+U4OEDKkoVm/Sq7v1x8=; b=vHhONlcOFCuSsBUDfJtsxE9UbQ
	9kZm2LuLRl32Vla698cOt/ZfZlMAkubocYeAGU+Qt+f5vlJb+uQIXZ5zwE8xmW+znfT1ED/Euu3ZJ
	YHVcU+n/BGb7Qz7+rzKbXbSxaHUUoRa+P7kFc0iw4hfj5i1YLnC6uo84DN5KSmYueAXMneHtE9g1U
	f0AuaL173r+U9ysyOmEHtJzQCHX45LMQyjwjCvSN2sJoprUB3lVMVnv2m6+ctwnXNhbgx/MSZCgbP
	aEk5RReamEJLpjCyXf+j3Gpp3GvizjSROnwi4xePfSYCUR/MRo086vrS5F0n+CQWQQYyXTS1de9Q8
	+rSP8DEQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfe9E-00000008G6t-0dhA;
	Mon, 21 Dec 2026 14:13:56 +0000
Date: Mon, 21 Dec 2026 06:13:56 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Chuck Lever <cel@kernel.org>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>, linux-nfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	"J. Bruce Fields" <bfields@fieldses.org>,
	Christoph Hellwig <hch@lst.de>, Mike Snitzer <snitzer@kernel.org>
Subject: Re: [RFC PATCH v2 0/3] NFSv4 ACLs between filesystems and nfsd
Message-ID: <ayk0JP-aCenlzl6h@infradead.org>
References: <20261221112732.23296-1-zakinko@snowrabbit.org>
 <d3ad0ac5-5666-4475-9a4c-c5a04ef0e6f9@app.fastmail.com>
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
In-Reply-To: <d3ad0ac5-5666-4475-9a4c-c5a04ef0e6f9@app.fastmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 21, 2026 at 08:55:31AM -0500, Chuck Lever wrote:
> IIUC Christoph's objection was not about the code. It was that the
> kernel shouldn't be in the business of handling NFSv4 ACLs at all.
> 
> So that needs to be resolved before we can consider any kind of
> NFSv4 ACL support outside of the in-kernel NFS client and server.
> Nothing in this series addresses that issue, AFAICT.

Yes.  IFF we agree we want NFSv4 ACLs (or rather a NFSv4-like version
that is reasonably compatible to out preferred of the various
incompatible versions), they must be in the core VFS, integrated
with the existing ACL code, etc.  And we'd rather have a really good
reason now that the WG is making some slight progress on a non-stupid
ACL model for NFS.

Something that is just a thinly disguised attempted to create an
illegal derivate work by combining with license-incompatible code bases
is a complete no-go.

For the NFS re-export use can I can only recommend everyone to a
userspace protocol implementation, as translating to and back from the
Linux VFS semantics will always be a losing proposition.
