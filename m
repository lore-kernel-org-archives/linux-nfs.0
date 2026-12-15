Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322266;
	b=DxpRUMQFyYBCX6D2eh6O+J9dHR+QJ41tfMUi/NleBX6kNPHoHIQe26W+w2jLZ28nVypO
	 WkIGFTAmXLzLNnwkm58y/O/qaMNVgIrBl1GalYu/fs9vfEs7Dq8m0yaOT7R2ZeJYlunIr
	 uHUSxN7St2VfCIlShNDwwvJnBFUNnBO0LLAYiyHk80jpSAPzPvmwap+7GZYO/NjnEnfAG
	 h3ok1hCCcsJy7oMChmXXky4i/H/RdkuINtlJDgbFZCBlQvd+KhlnnxbrKwNeWY8wFjzQm
	 bQZGqqhZZEqiFHlCEFE+Eu0NjBzORqB1xHBoxHmGQxTdh+BvOQ3V9UxDN9FuSUeCslA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322266;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=4u44UnTKKETbwIj5jyU6jO8QUSnGUQR3UqMZzJoKT14=;
	b=iLOVyxS1pBOOXWI1XG3uqLRF3vQ1hEj+ZYTFFIOo31T5EvYYOgTfF87pw8rEHWqTrBcA
	 fZZKr5XauN5PL20Cnk5kYn67TpP+pTxcFg9K5FOwd/+4UHeH+cG0ofUmKcInB/4f3nZt5
	 jjTOOFm0b+IHpz7X7lpXOHzP85cqZXjPsAeuG99x6p9lsC0eNFUOWHrEw39HOiNh/i9vj
	 27PSOEOtqlti0Pm4x4SHdot3Ql4cHRObF5SI3yy2VAUg64nOEM6/jArmWRr9KgsaamJJX
	 O9paXwpOvOxYqjzfMn5/d+akwtUws86NtPH6Gr5VzVMVXXlVNWj2S3RV1RrhS7eCwcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EE7606A31D;
	Tue, 15 Dec 2026 08:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46EE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F313F68D13; Tue, 15 Dec 2026 09:11:02 +0100 (CET)
Date: Tue, 15 Dec 2026 09:11:02 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
Message-ID: <20261215081102.GD27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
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
In-Reply-To: <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 11:56:10PM +0100, Christian Brauner wrote:
> FMODE_RANDOM and FMODE_NOREUSE are raised by fadvise(), f2fs and ksmbd
> and only readahead, ceph and vma_has_recency() look at them.

I can't follow the sentence structure here.  Is the above just supposed
to be a list with a few too many ands?  Or is there supposed to be some
sub-grouping?

