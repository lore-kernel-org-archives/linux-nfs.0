Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113279;
	b=kd0JRNtbbto7gN+LGoCqp6wqZ1hzdIDgOchqNmooieaSBwcNXvdCj/1TbVDS65ELxJCr
	 VHW4AgWHm52SO6xs3RHezVP3hTgGFaLtZJTpU6AQuOkRhLLmcnCWo5SvT7ddznzB4nV3v
	 iBxBZhR/UBqT+t7zryIBEmIXYGzLzEmFrxJwcO/nBpsP12qNpKXuwOkp54C6gYAuspu7A
	 tNv8gQnwyhfsttWwWWUcLfJ4jnkJH7e3WU4fp87G1dmJSBE8fpK0RUVfL72wkPYFGIuVl
	 0GfD0fgoSS0GqKLh3CYVWh146T9ott/qt6CE9sNtGxpSD5FJ+jK1CqKKFbPq99RJcBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113279;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8ofeWAA43rVmRcTclKCXGDMHwyJKLh9WogE2+dl8phI=;
	b=mKorqIOMmWhBhYVC18y6baXKbgUUuWpA2HmrPM4w2K0Rdy4LFBoG8ZU2BjkbxI31O8eK
	 ZDLkVR7AFQGTqR4lSfx1OPYdoKDA9LLwhlIRJKmeZ4O28j4GzS1XANfeiQzM126VqUO3/
	 Qk5wR+3t3Gg27703EXZiWTBQx8KyfmCcjXFfPos4Q6FIoIKhPaKEA3Nh7DOS+M34zgxr+
	 Ff+tWIwHGe98LDTYjtrr6A0g0xNr7vaoU2fgwrb4jm6kzTrlH7VbHfyZvP/jXs3ocykDN
	 I0rkdRDEfvhceGsR8FiE80C1bGlsjT0qZdOhiEUaqd3WEjD+gAiJcBT/SwSh5WoTHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CD2606A31A;
	Tue,  1 Dec 2026 08:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D237D68BFE; Tue,  1 Dec 2026 09:21:14 +0100 (CET)
Date: Tue, 1 Dec 2026 09:21:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: daejun7.park@samsung.com
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	Christian Brauner <brauner@kernel.org>, linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] exportfs, xfs, nfsd: map a whole pNFS block
 layout in one ->map_blocks call
Message-ID: <20261201082114.GC26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com>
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
In-Reply-To: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Nov 26, 2026 at 10:52:24AM +0900, Daejun Park via B4 Relay wrote:
> The series needs four fixes. The first two are posted separately, and
> the other two are in nfsd-testing:
> 
> - nfsd: stop a block layout at the maximum file size
> - xfs: punch delalloc blocks past EOF before mapping a pNFS layout
> - nfsd: do not return overlapping extents in a block layout
> - nfsd: do not allocate blocks for an RW layout with a minlength of zero
> 
> Once they are in mainline, I will rebase the series for the VFS tree,
> as Chuck suggested.

Can you supply a git tree with all the base patches applied?  Right now
I have a bit of a hard time getting everything together..

