Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039545;
	b=NhWE4bjPGIhLstJDgWvU7hFSbefdSueKnIZHnrVXszOMTTWOzPCI9mDlR8VOd4INZ32m
	 2kDTLyCfOVRWwqZs6LhB6xIvsu9TdjIRTRpY1tNCsljQF4zLAtj/oP/llC7EranUfOwZS
	 NO8OyFjvyuKHy2BQnHwUngnCuYOjWzvzItMcDrGeQNtWETxtMVZebfQo1VgCeOqc/1kkM
	 eLO/2HcUeSPW/cz5sj8mDgZEvaIkKmHZHQnM2zUPQ2eC8OQOAgWl5t/21+h38Ku2Xtr/T
	 xeV7SOEBto6bfoetQBXQeHIfKHeCFmsbfvP1TzjXbRKTl6Tar6MoXwVuZc2nP+CO3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039545;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=1sCVhrGNnkoYcoAXMaJiF9rXwWVAzu+ZZhKoDMHJjKY=;
	b=bYzeZDzj+jHFKg3HgOuXb+UtXx3UdH6ruKxmvpiz223E/iELfZnBlnfCVTvmOP0mBZh6
	 I2MvmWVvkvXQNjP50M1Ce5zIqIWIegQa1DudGlIclyLSjkZSNVLxyh6bz1zZN8WEBcCW4
	 vG73NZt24D0qnwWLDHEs/MSQXl4GtF5z9ltL3oTNCkxcHZVNzx2mYwwWBzNsVrcUqsSBL
	 uBHhifwrR+gUMyvMRhhojunXIG9ZprI2cggH31htcHSs+CQWUdvJTxQ+k4+9En324o37h
	 ts6fWzBm7phOiBSqeBaK12jmaNm8R4L/1cXJDu10L1DzMikgQbTkC52hQGrozcbtYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=sR7l5AE+;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD4D6606A337;
	Wed, 23 Dec 2026 15:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4D6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=sR7l5AE+
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 02201C9358; Thu, 24 Dec 2026 00:25:42 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798039543;
	bh=2qeMELX6GBDHH+MEB2nFuIcaPu3WXLLGbb4CAeKemog=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=sR7l5AE+aQbk322dybrjU5Zvt+Ym6AyC1lHaoLlnFAzRTNTGuUnireThyx/CqJ0nb
	 j5Gjx14Ix9aEaRxq3tBKuLo5VAA2ZjixCXz/vIfw/HQKZaScZ5Op6MwKxb5cRrZTXI
	 uEeNRtPZ/6E+AsFxQZEGupul1vwJzKjBJ0VS27TmwiKYr39vu5sJTjS93R7qlu9ubl
	 32TgpSV8cmpw6WPtVwlGw/XTNgZrQemULb+iJytXlOqFNYre6a18/1M0n0QYJNfVZp
	 OrH9k15kjVaT0WKlaDzkgbQrBS7nTcscetxVXrX/0ArXXLmIYJRN8/YrP/pRIpeok5
	 XZ1wWvroq8XVA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chuck Lever <cel@kernel.org>, Christoph Hellwig <hch@infradead.org>,
 Christian Brauner <brauner@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>,
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Andreas Gruenbacher <agruenba@redhat.com>,
 "J. Bruce Fields" <bfields@fieldses.org>, Christoph Hellwig <hch@lst.de>,
 Mike Snitzer <snitzer@kernel.org>,
 Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [RFC PATCH v2 0/3] NFSv4 ACLs between filesystems and nfsd
Message-ID: <20261224-acl-reply-chuck-1@snowrabbit.org>
In-Reply-To: <0f7d4e48-6c6b-4c71-9436-09410421d935@app.fastmail.com>
References: <20261221112732.23296-1-zakinko@snowrabbit.org>
 <d3ad0ac5-5666-4475-9a4c-c5a04ef0e6f9@app.fastmail.com>
 <ayk0JP-aCenlzl6h@infradead.org>
 <20261223-acl-reply-hch-1@snowrabbit.org>
 <0f7d4e48-6c6b-4c71-9436-09410421d935@app.fastmail.com>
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
Content-Transfer-Encoding: 7bit
Date: Thu, 24 Dec 2026 00:25:42 +0900 (JST)

Hi Chuck,

Thank you. It helps to know that the re-export case is what is needed,
and that others already carry patches for it.

I will hold the reworked series back and start from the concerns, as you
suggest. These are the ones I have found, in this thread and in the
richacl threads from March 2016:

  - There has to be a really good reason to have NFSv4 ACLs in the VFS.
  - They have to be integrated with the existing ACL code, and share a
    common base with POSIX ACLs where they can.
  - Mixing allow and deny entries breaks assumptions about how
    permissions work on Linux.
  - An interface must not be there for the sake of code outside the
    kernel.

For the re-export, the NFS client would provide the ACL and nfsd would
use it, so both sides are in the tree. The server underneath checks the
permissions, and the kernel in between only carries the ACL. No local
filesystem would get a new permission model.

What I do not know is what the second point means for an ACL that the
kernel never evaluates. Christoph, Christian, would an API that only
carries the ACL be something to discuss, or would the evaluation have to
be part of it from the start? And is there a concern that I have missed?

I agree about Windows ACLs, and will leave them out of this.

Regards,
Showta
