Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922965;
	b=4RlotX2sFmw1v9htBAz/Bm8n6bizkPgHOAc5ONy8eRgo0+DaNa+84xqAXm6MNvFqsDxg
	 UZzhlXO9UpU8H4PQ3IeQtizKq2BfEp5BfrFuKPWDMaF51tpOVLXozjhlD02hEXIzEbx10
	 JFD82LV+18EqLn6J6LBBYliyTtdXrT3ZblVv3b5ow2J3zqenMN3a/E6/+YPlj6EQ9mZg6
	 hveQj6KQ9yNivihUCwz51UnKep6YfiGD/Gj6SztUQl6F04pgghUBez6hKuQuuj6Y5aiNj
	 MWUYRJDPas7f/P9jqjm1O41aTxei+lDJYJaKY4oITDTUBwNPr1wxUsm1JcErMz98VGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922965;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=tBNqaD6VtkU/ALGC6XcDQ1aR+vif7h6cc2yhdj0Wvqk=;
	b=HtTZJXeRopU3U+A77HFOmPi3ksxju+F2KF2YnH9t234NEm8pF6TpyK7n/LedGvAAK0ml
	 ocT2zOPvVKiF0NHsf1gdKLGaS0GGHT+dDxK5cwoR6MV9Xtlc9tdQWURJ/e777YUeY3VtB
	 aOYfXEQ3nJHe8+NwCozgiD2ExFSnitFxC3FQgaBXyVgW9oBfA/RXyfhBchI/yDV++ApTZ
	 EvKLNyscyJAjFOw6OqEJcW6CUiE0JWZv/dpMzKYVWFs2fYamdX2pCrZJzqTAh4k5LT7cn
	 ZSJ5z1wZxBS8Y2OLLw56E6mJjQU8BFTeQ20SpkV0VU1asNX5Rji3YhQcBegNfwFW3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F131606A334;
	Tue, 22 Dec 2026 07:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F131606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1EACF68D7F; Tue, 22 Dec 2026 08:02:34 +0100 (CET)
Date: Tue, 22 Dec 2026 08:02:33 +0100
From: Christoph Hellwig <hch@lst.de>
To: Mike Snitzer <snitzer@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <20261222070233.GA7845@lst.de>
References: <20261208040551.94273-1-snitzer@kernel.org> <aybV-VcjXdxKfNNf@kernel.org>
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
In-Reply-To: <aybV-VcjXdxKfNNf@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
> Can a maintainer please pick these fixes up for the 7.5 merge?

Only 1 and 2 qualify as fixes, the rest is still as controversial
as ever.

