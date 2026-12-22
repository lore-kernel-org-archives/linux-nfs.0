Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925203;
	b=l+A0zj2k890J1MoRBnEVUKTfY2i4tb5FxTFCL3asyzdjDsigcZqQ5oHdgNpr3kqegQfA
	 Z2p4JZjFp6fVKJjUmY0APrCMG+IYC/kRtKM4mjNhv6Ix5Nrl2D+AUVQ4OXe3cKV4t/y/L
	 Lkx4qGHEJ1pAWfQwk7Hn8NnB42TblE/yXG3urIXwZfwA3pwawVpBAgIPSXpQLxDro0rqn
	 6kTXRAm8zABrde+YWq7TXZmw3VQAWKcEzXIGrCsmHEdjTGwkzO715UpyDWACgrq7So7Xt
	 FPLFMRC8lKQ6E1DfN8xLm5Ystm+/NTWbJHnjeeXba/mQEnALvS/8wev7YRKDyBkNsXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925203;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=nbs19871ZrJVlXWaVN87l0leG1oNJpPeSKJiANiwL9GalU6iTXRvkUJvTULU6VAuYQY9
	 najYZUsglv+S+2zCAHEm0H6v7W9+IaEvl98fsUJcD0t73CCD11/KQsY+rnlGKAquDmH8+
	 sa6D+fXRc0Q3/wsjjYB0zk7aO0utBxDbc+2D0RLdWJ1wtgA1RhDPDt9w9Ufhjkv1eMH1H
	 b2P1fWnxvV1+q6UJnzb+pyP/ZI+v7GxlK8SQmVihU7sF/jBrgcyTM7obqfqgsaKUlxrOg
	 U7TNQZJLHqLVOOS71AHc09+zTFkr6NmGejczaBYYLG6w2LUhJiZY2aJ8wgLA89muiRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41A1606A31A;
	Tue, 22 Dec 2026 07:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4661868D1C; Tue, 22 Dec 2026 08:39:58 +0100 (CET)
Date: Tue, 22 Dec 2026 08:39:57 +0100
From: Christoph Hellwig <hch@lst.de>
To: VeroFess <coderzeng@gmail.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>, linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] pnfs/blocklayout: Validate decoded volume count in
 bl_alloc_deviceid_node()
Message-ID: <20261222073957.GA9653@lst.de>
References: <20261214104059.215469-1-coderzeng@gmail.com> <20261214104059.215469-2-coderzeng@gmail.com>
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
In-Reply-To: <20261214104059.215469-2-coderzeng@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

