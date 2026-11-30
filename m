Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043772;
	b=a8CAlXxYDCLQy9URtjz800XbM3m46lBQFwCMy8AW9Zxz2RVPu9iAIfzmX08tjGowFQwr
	 bUccOytwdvIVnoqn06eET4oRQAJWw9KwkgDLeMQnfE4KC/T5ztahorTQR1edMYu6c+XYg
	 roIupHiQ195Lk7sHYc0WWQdT64ieTzmVkM8fJu9Unv+0Fh1SzlPrzus84CzH0+06zMOxE
	 C75alMx99M+Mjk8FOPKMZeWwU1GpbHjE0VUJ6F/FU+jObH+q9fuAcSqswNvnzbovHcHp+
	 xOSchivQdrIRgKCFHGTdiq3doFQh/g2sVSwQP+BvHqyIdrN2Yzt9shfHJ0/4X4XgAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043772;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=tKR6IcMSFb9InlO3ObtR+iLZU7wsEYC/03B0a1QGVaRz2B+lOQtTynVQO50W0CqklSXO
	 Md8Sd7j5tlTrps86HknctK0b9mu+vYHE97PKuh1hH3A65LeNl2xOVAL3VnfE2ohw9XjJk
	 aon4eLtellaqVbfRgqNpmdM7QJo/nWz6RemjreXJBtcIRBWU6X0w2XVWay99rFG42+C1g
	 xrEYoXqJTUlHA9cJ/APzaadFhopaNqS0qJ8BcPTVRLeUVOWLotqmfozBZ4eWKfKx9SORN
	 v21kkcBzqDQWNLxStgC3z5i2n77NvoIfgbbptMV1UuhXq8XZCdtvWiW0Q+869EdBAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06649606A332
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 13:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06649606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 030B768AFE; Mon, 30 Nov 2026 14:02:48 +0100 (CET)
Date: Mon, 30 Nov 2026 14:02:47 +0100
From: Christoph Hellwig <hch@lst.de>
To: daejun7.park@samsung.com
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfsd: stop a block layout at the maximum file size
Message-ID: <20261130130247.GA28718@lst.de>
References: <20261126-nfsd-block-maxbytes-v1-1-1869942523f9@samsung.com>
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
In-Reply-To: <20261126-nfsd-block-maxbytes-v1-1-1869942523f9@samsung.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
