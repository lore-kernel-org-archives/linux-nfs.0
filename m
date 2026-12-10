Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915991;
	b=Tp5cXMxUqBJQTEhvTdhpb1GzeqCJE04F35VLCRZ+rkZmbv4SdXocl1OnYkToj3N2is+u
	 JZ0w3Id7z2WHy4mmTVvKIVoTf3DWjSlRY34XfNu42NmMANgYbiKKEBPklem5CyDT5iHCG
	 hbsGDiMdQLF2DI0pd5HuB2jHyCYVYI1gkQPKZGjX5IEHXjaPxf0G2cs0J3Yx0w9mW2XLB
	 KmuDLzoMnmb3Df9Eg5hTcI8lEdTR1+IjxeTKPIsYFPYqaOZ2mnMUCwBPn5E+ONgPAyKdm
	 n8b3t5PK29Kzw50nDhrTDwHnlRHaezQGK5/TUm15v1o3jyN84Dtmpy7QNingcAY7GlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915991;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=HJTPOmPsk2x+NTTIbJss0mxRBrp9WJluedDEZJz0xic=;
	b=PIVBlaXEVr+jwUF6qi44GJiCfhvE4U21YmdIPlDpx/X4UTKiteqXHBZUVyRIfXk0OYyQ
	 8HGTIbolLmVqbE6Bk8wDKpyaa5iv02YpN/qH72Zj9PzGxEe15d1E0LbLeM4Y16hzqUNaR
	 iUh+dlZTARAh5T45YzOiMYuzQLzDV1wgrOIJns0vOVSRY/XT0GiyA0nALtGDIF5SDZhbi
	 cMHbmdPvoXUCqqakhvdIIV98iVoOsKQsoPPqMjKoI4jAI89BeV5+id+SNC1rKQGDlXRlr
	 DR6QqTEaZlG4nIkzkcde3vuMD3xbFtZzUi894uIDraYXYUf6uHxglwykYfNEIzPfqrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4B7606A325;
	Thu, 10 Dec 2026 15:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D952068D0D; Thu, 10 Dec 2026 16:19:46 +0100 (CET)
Date: Thu, 10 Dec 2026 16:19:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: Daejun Park <pdaejun@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, daejun7.park@samsung.com,
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	Carlos Maiolino <cem@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	Christian Brauner <brauner@kernel.org>, linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] exportfs, xfs, nfsd: map a whole pNFS block
 layout in one ->map_blocks call
Message-ID: <20261210151946.GB8698@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com> <20261126-xfs-nfsd-map-blocks-v2-2-6d85b1388739@samsung.com> <20261201082453.GD26856@lst.de> <20261208034122.19-1-pdaejun@gmail.com>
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
In-Reply-To: <20261208034122.19-1-pdaejun@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 12:41:22PM +0900, Daejun Park wrote:
> 
> No. They fail the same way without XFS_DEBUG and without this series.
> All three end with a Size error: fstat() returns a smaller size than
> fsx wrote. I traced generic/127, and the cause is in the Linux client.
> Its fsx run passes over NFSv4.1 and fails over NFSv4.2. I have not
> traced 075 and 112. Over NFSv4.2 two client issues show up in 127, one
> after the other:
> 
> - Size error: with delegated mtime, nfs_getattr() starts writeback
>   but does not wait for it. fstat() sends a LAYOUTCOMMIT for the block
>   write that has completed, and another block write completes while
>   that LAYOUTCOMMIT is in flight. On the reply,
>   nfs4_layoutcommit_release() calls
>   nfs_post_op_update_inode_force_wcc(), and i_size drops to the
>   server's size. With Lucheng Bao's "NFSv4/pNFS: prevent i_size
>   regression while layoutcommit is outstanding", the Size error goes
>   away.
> 
> - Zeros read back: fsx then reads zeros later on. It uses
>   RWF_DONTCACHE, so the read goes to the device, and a NONE_DATA
>   extent from a READ layout taken before the LAYOUTCOMMIT hides the
>   block the client just wrote. That is the case of my
>   "pnfs/blocklayout: don't let a READ layout hide written extents".
> 
> With both patches on nfsd-testing without this series, the fsx run of
> generic/127 passes twice over NFSv4.2.

Ah good.  Looks like some nfs changes regressed the block/scsilayout
handling recently.

