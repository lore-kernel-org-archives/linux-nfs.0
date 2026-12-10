Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916118;
	b=cjMrA8ky8lxV86PqjHJnVFr9gDAzvMjLn2cigYm6mN3AK9XqBnl4UkO7c0NpFCFoj4V4
	 wdRZwF3pvZQSAOM+saBpouyTljbWXHkVV3MzfzXOs+mgwadYnXQCQFoxIxH2t/WpGnR5B
	 4JeG/LX3L6R2lkciU3nA8dawjyfKudK7hmLCVN4uPzQXwGfyo8V5XyRZv69C/qMlU7iuT
	 DvitkFokzV2rPvOQ2UHt8ehM+JAazTGOCAY6tGpY+BAtxC/00wFzx35TqI9cykjJMcmcC
	 ofESWkDluf/J5MJq7d75xxRJXVu9pSsvEVAHTKxdZC/lkIYgBoG5Z3D/DtQxs6tacmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916118;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=E6HPygV6UApP7TnYc0Be6+RELL60STdCrve/EuDXmiMlwRnq4N9+ycQq4e29qj6RE+LT
	 fvP4eIqMQG7xrsjcGsplwdG6vNtmTYRflArAvBEr7ELfeiBZKeoRnLrhBKtgNdZGYV2GK
	 Gj13GSg8JO0Hrk1cOm1RF4raBL3Ct7yxaDo0LPXRmnf4Et/j6S+boSyPvdP+uQdQwIzAi
	 EoSOkKfhRlJOoQN5aehT7QDmEOYF/Bq4QVaOKA834aC0zf6mKQ1vc0QopxbaNrrLhrTC5
	 a8l1egwJm6wV6mn5OSV374iY9sES2Mrlt1mlkpirHwEr7TPbOUA6+4GJDoXZzUrtxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3A9606A32D
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 15:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8F03168D0D; Thu, 10 Dec 2026 16:21:53 +0100 (CET)
Date: Thu, 10 Dec 2026 16:21:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: Jiwoong Wi <dwdnlzj@gmail.com>
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org, bobtobabz@gmail.com
Subject: Re: [PATCH] nfsd: truncate partial GETDEVICEINFO replies on
 encoding errors
Message-ID: <20261210152153.GA9050@lst.de>
References: <20261208081715.61050-1-dwdnlzj@gmail.com>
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
In-Reply-To: <20261208081715.61050-1-dwdnlzj@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

