Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584037;
	b=3tCjM4fFF3ua7lwkyTmXvn/CGcwUSmAC52BwAymNdtsLscaP2h9CtbMLBfzFbvhnbv8p
	 dUmbkH93leYOsDLlelW8Qyvsi6jCATayZCrRb9mwCPYEWZhuRDNyzWVRMXrHcnsQvF23l
	 BxF4FkVim+qCARPjXQXxK0lncxVdn9OKLidsRoKHSgLHi/tNJeUNNlJ+A5zOasjhwW+XG
	 FVa//xSeIH7t/WGswqMoIkuxINT4HyTq/J6lM0iy7hr9bCVOLyoJx/d/RgRtNRI0ICGhQ
	 QlmvIq++kLCX2CppL7ms/NPuWS4f9X5H4brz2asn7dqGOrYRHtEmkR6qMWCOvDQZjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584037;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=EbJbB9lXrEiZdL0q/KxOCt6OosuzuHixY611+qkq/JCp2j2cVMATT4fRe0cXdLkncjoK
	 U8arExMygrfzoAy1FbUDdoiVi4LVHuVinrUT+mLdAeEHbLJJ+GzfeOdTnZWBhRrat18cA
	 /kc/bxeLD7dCWHSpakKkLLhzefjF1ZpziKiwCFA4DxIPRwVEhJqQAbz2uLLHRlkvCEW4U
	 SAL20WxRw1hYetEuyzVGf9VkNPPYv7KLlNb9AHHedVYuNSYrbjYWifhnfRzqe1EVFt1oQ
	 TPQ3HYshI6wXDpm+DvG/RNsDLJb93ahMr9ktDZ2uqAvf3F616QTaGCpQNdy1qIO+TIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FC3606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 08:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9771068D7E; Fri, 18 Dec 2026 09:53:53 +0100 (CET)
Date: Fri, 18 Dec 2026 09:53:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: patches@lists.linux.dev, kernel test robot <lkp@intel.com>,
	Scott Mayhew <smayhew@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfs/blocklayout: pnfs_unregister_blocklayout should
 not be __exit
Message-ID: <20261218085353.GA13020@lst.de>
References: <20261217234806.1576515-1-rdunlap@infradead.org>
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
In-Reply-To: <20261217234806.1576515-1-rdunlap@infradead.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

